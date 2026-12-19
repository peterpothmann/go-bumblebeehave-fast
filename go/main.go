package main

import (
	"errors"
	"fmt"
	"io"
	"log"
	"os"
	"path/filepath"
	"runtime/debug"
	"strconv"
	"time"

	"go-bumblebeehave-fast/obs"
	"go-bumblebeehave-fast/params"
	"go-bumblebeehave-fast/ui"
	"go-bumblebeehave-fast/ui/page"

	"github.com/alecthomas/kong"
	"github.com/mlange-42/ark-tools/app"
)

// cli holds the command-line flags.
type cli struct {
	Config      []string `short:"c" type:"path" sep:"none" placeholder:"PATH" help:"Run file (YAML, see package input). Its landscape files are relative to its folder. Repeat -c for several run files: their runs share the threads, each writes its own output. Default: the example farm, which is built in. tools/netlogo2go converts NetLogo input files into run files."`
	Seed        *int64   `short:"s" placeholder:"SEED" help:"Random seed of the first repetition, 1 or more. Default: run.seed of the run file."`
	Days        *int     `placeholder:"DAYS" help:"Number of days (ticks) to run. 0 means no limit: the run only ends with stopExtinct when the population is extinct. Default: run.days of the run file, else ${default_days}."`
	Output      string   `short:"o" type:"path" placeholder:"DIR" help:"Write the output into the folder DIR, created if missing: for each run file the folder DIR/NAME (NAME: the key name of the run file) with ${daily_output} (the daily output: the daily totals and further values, see obs.DailyOutputExtended, one row per day and run, tab separated, with the columns run (from 1 over all combinations), seed, the varied keys and t in front), ${provenance} (the provenance: a run file that repeats the run), with output.visits of the run file visits.csv (the visits per foodsource and day) and the copies of the landscape files. Default: no output."`
	Columns     []string `placeholder:"A,B,C" help:"Columns of the daily output, comma separated, in this order (needs -o). The column ticks is always first. Default: output.columns of the run file, else all columns. --list-columns shows the names."`
	ListColumns bool     `help:"Print the columns of the daily output with a description and exit."`
	Repetitions *int     `placeholder:"N" help:"Number of runs of each combination of the variations (of the run file without variations), 1 or more. Repetition i has the seed SEED + i - 1. Default: run.repetitions of the run file."`
	Threads     *int     `placeholder:"T" help:"Number of runs at the same time, 1 or more (on a cluster: the CPUs of the job). It does not change the output. Default: run.threads of the run files, which must then be equal."`
	Part        *string  `placeholder:"I/N" help:"Run only the part I of N of the runs, 1 <= I <= N (a job of an array on a cluster, e.g. --part $SLURM_ARRAY_TASK_ID/50): the runs of all combinations are split into N blocks of consecutive runs, each keeps its run number and seed. The output goes into DIR/NAME/part_I (I with leading zeros), the parts appended in order give the daily output of all runs. Default: run.part of the run file, else all runs."`
	UI          bool     `name:"ui" help:"Show the run as a page in the web browser while it runs: map, colonies, numbers of bees. The run, its output and provenance are the same as without the page. One run only (one run file, repetitions 1, no variations). The run ends on the day it has reached when you end it in the page, close the page or press Ctrl+C. The page comes from this program and is reachable only from this computer."`

	openPage func(url string) error // opens the page of --ui, nil: in the web browser
}

// listColumns writes the columns of the daily output with their description to w.
func listColumns(w io.Writer) {
	columns := obs.AllColumns()
	width := 0
	for _, name := range columns {
		width = max(width, len(name))
	}
	for _, name := range columns {
		fmt.Fprintf(w, "%-*s  %s\n", width, name, obs.ColumnDoc(name))
	}
}

// newParser returns the parser of the command-line flags into c.
func newParser(c *cli) (*kong.Kong, error) {
	defaults := params.Default()
	return kong.New(c,
		kong.Name("go-bumblebeehave-fast"),
		kong.Description("Go port of the NetLogo model BEE-STEWARD. Without flags, it runs the example farm."),
		kong.UsageOnError(),
		kong.Vars{
			"daily_output": dailyOutputFile,
			"provenance":   provenanceFile,
			"default_days": strconv.Itoa(defaults.Termination.MaxTicks),
		},
	)
}

// gcPercent is the heap growth at which the garbage collector runs, unless GOGC is set in the environment. Go's
// default is 100. A run of the example farm needs a few MB of heap, so 400 costs little memory. Together with the
// profile-guided optimisation (default.pgo) the example farm ran 3 to 6 % faster, with the same output.
const gcPercent = 400

func main() {
	if os.Getenv("GOGC") == "" {
		debug.SetGCPercent(gcPercent)
	}
	var c cli
	parser, err := newParser(&c)
	if err != nil {
		log.Fatal(err)
	}
	_, err = parser.Parse(os.Args[1:])
	parser.FatalIfErrorf(err)
	if err := c.run(os.Stdout); err != nil {
		log.Fatal(err)
	}
}

// run runs the model for the flags and writes a summary to w: every combination of the variations of every run file,
// repetitions times each. With an output folder, it writes the daily output of each run file and, before the runs, its
// provenance.
func (c *cli) run(w io.Writer) error {
	if c.ListColumns {
		listColumns(w)
		return nil
	}
	if len(c.Columns) > 0 && c.Output == "" {
		return errors.New("--columns needs an output: add -o DIR")
	}
	started := time.Now()
	configs := c.Config
	if len(configs) == 0 {
		configs = []string{""} // the example farm
	}
	var experiments []*experiment
	for _, config := range configs {
		e, err := c.newExperiment(config)
		if err != nil {
			return err
		}
		experiments = append(experiments, e)
	}
	threads, err := c.threadCount(experiments)
	if err != nil {
		return err
	}
	if err := outputDirs(c.Output, experiments); err != nil {
		return err
	}
	var watch watchFunc
	if c.UI {
		if err := checkWatch(experiments); err != nil {
			return err
		}
		open := c.openPage
		if open == nil {
			open = page.OpenBrowser
		}
		watch = watcher(experiments[0].name, w, open)
	}

	rs := runSet{threads: threads, watch: watch}
	writers := make([]*outputWriter, len(experiments))      // the daily output of each experiment
	visitWriters := make([]*outputWriter, len(experiments)) // the visits output of each experiment
	defer func() {
		for _, o := range append(writers, visitWriters...) {
			if o != nil {
				o.close()
			}
		}
	}()
	for i, e := range experiments {
		if e.output != "" {
			// before the runs, so that a run that fails can be repeated
			prov := newProvenance(e.files, e.config, &e.first, e.repetitions, threads, e.output, e.columns,
				started, e.sums, e.partText())
			if err := prov.write(e.dir); err != nil {
				return err
			}
			e.landscapes = prov.landscapeNames()
			if writers[i], err = newOutputWriter(e.output, e.header()); err != nil {
				return err
			}
			if e.visits != "" {
				if visitWriters[i], err = newOutputWriter(e.visits, e.visitsHeader()); err != nil {
					return err
				}
			}
		}
		// after the provenance: the jobs of the visits output need the names of the landscape copies
		rs.jobs = append(rs.jobs, e.jobs(i, len(experiments) > 1)...)
	}

	err = rs.run(func(i int, r runResult) error {
		j := rs.jobs[i]
		if o := writers[j.exp]; o != nil {
			if err := o.write(r.rows); err != nil {
				return err
			}
		}
		if o := visitWriters[j.exp]; o != nil {
			if err := o.write(r.visits); err != nil {
				return err
			}
		}
		r.rows, r.visits = nil, nil
		r.label = j.label
		experiments[j.exp].results = append(experiments[j.exp].results, r)
		return nil
	})
	for _, ws := range [][]*outputWriter{writers, visitWriters} {
		for i, o := range ws {
			if o != nil {
				if cerr := o.close(); err == nil {
					err = cerr
				}
				ws[i] = nil
			}
		}
	}
	if err != nil {
		return err
	}

	for _, e := range experiments {
		e.summary(w, len(experiments) > 1, min(threads, len(rs.jobs)))
	}
	return nil
}

// watcher returns the function that runs a job as a page in the web browser (--ui), titled with the run file. log
// gets the address of the page, open opens it.
func watcher(title string, log io.Writer, open func(url string) error) watchFunc {
	return func(a *app.App, counters *obs.Counters) error {
		return ui.Watch(a, counters, title, page.Config{Log: log, Open: open})
	}
}

// checkWatch reports an error unless the experiments are one run: the page (--ui) shows one run.
func checkWatch(experiments []*experiment) error {
	e := experiments[0]
	if len(experiments) > 1 || e.combinations() > 1 || e.repetitions > 1 {
		return fmt.Errorf("--ui shows one run: one run file (-c), repetitions 1 (--repetitions 1), no variations; "+
			"here %d run files, %d combinations, %d repetitions", len(experiments), e.combinations(),
			e.repetitions)
	}
	return nil
}

// summary writes the summary of the experiment to w. One run keeps the lines that the benchmark reads.
func (e *experiment) summary(w io.Writer, several bool, threads int) {
	if several {
		fmt.Fprintf(w, "%s:\n", e.name)
	}
	fmt.Fprintf(w, "species: %v\n", e.results[0].species)
	lo, hi := e.runRange()
	if e.part != nil {
		fmt.Fprintf(w, "part %s: runs %d to %d of %d\n", e.part, lo+1, hi, e.combinations()*e.repetitions)
	}
	seed := e.first.Seed
	if len(e.results) == 1 {
		r := e.results[0]
		fmt.Fprintf(w, "seed: %d\n", seed+int64(lo%e.repetitions))
		fmt.Fprintf(w, "colonies founded: %v, bees died: %v\n", r.founded, r.died)
		fmt.Fprintf(w, "finished after %d days\n", r.days)
	} else {
		fmt.Fprintf(w, "runs: %d, seeds: %d to %d, threads: %d", len(e.results), seed,
			seed+int64(e.repetitions)-1, threads)
		if e.combinations() > 1 {
			fmt.Fprintf(w, ", combinations: %d, repetitions: %d", e.combinations(), e.repetitions)
		}
		fmt.Fprintln(w)
		for _, r := range e.results {
			fmt.Fprintf(w, "%s: colonies founded: %v, bees died: %v, finished after %d days\n", r.label, r.founded,
				r.died, r.days)
		}
	}
	if e.output != "" {
		fmt.Fprintf(w, "daily output written to %s, provenance to %s\n", e.output,
			filepath.Join(e.dir, provenanceFile))
	}
	if e.visits != "" {
		fmt.Fprintf(w, "visits written to %s\n", e.visits)
	}
}
