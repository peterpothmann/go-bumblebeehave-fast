package main

import (
	"bufio"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"runtime/debug"
	"strconv"
	"strings"
	"sync"
	"sync/atomic"

	"go-bumblebeehave-fast/globals"
	"go-bumblebeehave-fast/obs"
	"go-bumblebeehave-fast/params"
	"go-bumblebeehave-fast/schedule"

	"github.com/mlange-42/ark-tools/app"
	"github.com/mlange-42/ark-tools/observer"
	"github.com/mlange-42/ark/ecs"
)

// csvRows is a system that formats one row of the observer per tick, like reporter.CSV of ark-tools: the column t
// (the number of the tick, counted from 0), then the values, tab separated, each value as the shortest decimal that
// reads back to the same float64. The rows are kept in memory, each run has its own csvRows. prefix is written in
// front of every row.
type csvRows struct {
	observer observer.Row
	prefix   string
	rows     []byte
	step     int
}

func (s *csvRows) Initialize(w *ecs.World) { s.observer.Initialize(w) }

func (s *csvRows) Update(w *ecs.World) {
	s.observer.Update(w)
	s.rows = append(s.rows, s.prefix...)
	s.rows = strconv.AppendInt(s.rows, int64(s.step), 10)
	for _, v := range s.observer.Values(w) {
		s.rows = append(s.rows, '\t')
		s.rows = strconv.AppendFloat(s.rows, v, 'f', -1, 64)
	}
	s.rows = append(s.rows, '\n')
	s.step++
}

func (s *csvRows) Finalize(w *ecs.World) {}

// visitRows is a system that formats the visits of each day (obs.Visits) as rows of the visits output, one row per
// foodsource with visits: prefix, t (as csvRows), then the columns of obs.VisitColumns, tab separated. landscapes
// gives the name of each landscape file of the run file in the output folder. The rows are kept in memory.
type visitRows struct {
	visits     obs.Visits
	prefix     string
	landscapes map[string]string
	rows       []byte
	step       int
}

func (s *visitRows) Initialize(w *ecs.World) { s.visits.Initialize(w) }

func (s *visitRows) Update(w *ecs.World) {
	s.visits.Update(w)
	ticks := s.visits.Ticks()
	for _, v := range s.visits.Day {
		s.rows = append(s.rows, s.prefix...)
		s.rows = strconv.AppendInt(s.rows, int64(s.step), 10)
		s.rows = append(s.rows, '\t')
		s.rows = strconv.AppendInt(s.rows, ticks, 10)
		s.rows = append(s.rows, '\t')
		name, ok := s.landscapes[v.Landscape]
		if !ok {
			name = v.Landscape // not copied: the built-in example farm, or the landscape file of a site
		}
		s.rows = append(s.rows, name...)
		s.rows = append(s.rows, '\t')
		s.rows = strconv.AppendInt(s.rows, int64(v.ID), 10)
		s.rows = append(s.rows, '\t')
		s.rows = append(s.rows, s.visits.FlowerName(v)...)
		s.rows = append(s.rows, '\t')
		s.rows = strconv.AppendInt(s.rows, int64(v.Nectar), 10)
		s.rows = append(s.rows, '\t')
		s.rows = strconv.AppendInt(s.rows, int64(v.Pollen), 10)
		s.rows = append(s.rows, '\n')
	}
	s.step++
}

func (s *visitRows) Finalize(w *ecs.World) {}

// runResult is the result of one run.
type runResult struct {
	label   string  // the run in the summary (job.label)
	species string  // the species and their initial queens, for the summary
	founded float64 // colonies founded
	died    float64 // bees died
	days    int     // days run
	rows    []byte  // the rows of the daily output, nil without output
	visits  []byte  // the rows of the visits output, nil without it
	err     error
}

// job is one run of the model.
type job struct {
	input   *combinationInput // the parameters of its combination, shared with the other runs of the combination
	seed    int64             // the seed of the run
	columns []string          // the columns of the daily output, nil: no output
	// landscapes gives the name of each landscape file of the run file in the output folder, nil: no visits output
	landscapes map[string]string
	prefix     string // in front of each row: run, seed and the values of the variations, each with a tab after it
	label      string // the run in messages, e.g. "run 2 (seed 6, parameters.badgers=2)"
	exp        int    // the index of its experiment
}

// runSet is a list of runs, of one or more experiments.
type runSet struct {
	jobs    []job
	threads int
	watch   watchFunc // runs each job in the window (--ui), nil: without window
}

// watchFunc runs the app a (set up, not initialized) in the window instead of a.Run (ui.Watch). counters is a system
// of a.
type watchFunc func(a *app.App, counters *obs.Counters) error

// errSkipped is the result of a run that did not start because another run failed.
var errSkipped = errors.New("not run")

// one runs the job i and returns its result. A panic of the model is returned as an error with its stack.
func (rs runSet) one(i int) (res runResult) {
	j := rs.jobs[i]
	defer j.input.done() // also after a panic, so that the last run of the combination drops its parameters
	defer func() {
		if r := recover(); r != nil {
			res.err = fmt.Errorf("%s: panic: %v\n%s", j.label, r, debug.Stack())
		}
	}()
	p, err := j.input.get() // shared by the runs of the combination, the model does not change it
	if err != nil {
		res.err = fmt.Errorf("%s: %w", j.label, err)
		return res
	}
	p.Seed = j.seed

	a := schedule.Default(p, nil)
	// after all model systems: colonies founded and bees died for the summary (the benchmark reads it)
	counters := obs.Counters{}
	a.AddSystem(&counters)
	var rows *csvRows
	if j.columns != nil {
		// after all model systems, so that each row holds the state at the end of the day.
		// The comparisons with the reference commit (go/compare) read this output.
		rows = &csvRows{observer: &obs.DailyOutputExtended{Columns: j.columns}, prefix: j.prefix}
		a.AddSystem(rows)
	}
	var visits *visitRows
	if j.landscapes != nil {
		visits = &visitRows{prefix: j.prefix, landscapes: j.landscapes}
		a.AddSystem(visits)
	}
	if rs.watch == nil {
		a.Run()
	} else if err := rs.watch(a, &counters); err != nil {
		res.err = fmt.Errorf("%s: %w", j.label, err)
		return res
	}

	res.species = fmt.Sprint(ecs.GetResource[params.Derived](a.World).InitialQueens)
	res.founded = counters.TotalColoniesEverProduced
	res.died = counters.TotalBeesEverDied
	res.days = int(ecs.GetResource[globals.Ticks](a.World).Ticks)
	if rows != nil {
		res.rows = rows.rows
	}
	if visits != nil {
		res.visits = visits.rows
	}
	return res
}

// run runs all jobs with at most rs.threads at the same time, the jobs of all experiments in one pool. It calls done
// in the calling goroutine with the result of every job in the order of the jobs, so that the output does not depend
// on the number of threads. The first run that fails (or the first error of done) ends the call: runs that have not
// started are skipped, running ones finish.
func (rs runSet) run(done func(i int, r runResult) error) error {
	n := len(rs.jobs)
	if rs.watch != nil { // the window needs the main goroutine: the runs one after the other in this one
		for i := range n {
			r := rs.one(i)
			err := r.err
			if err == nil {
				err = done(i, r)
			}
			if err != nil {
				return err
			}
		}
		return nil
	}
	results := make([]chan runResult, n)
	for i := range results {
		results[i] = make(chan runResult, 1)
	}
	var next atomic.Int64
	var stop atomic.Bool
	var wg sync.WaitGroup
	for range min(rs.threads, n) {
		wg.Go(func() {
			for {
				i := int(next.Add(1)) - 1
				if i >= n {
					return
				}
				if stop.Load() {
					results[i] <- runResult{err: errSkipped}
					continue
				}
				results[i] <- rs.one(i)
			}
		})
	}
	defer wg.Wait()

	for i := range n {
		r := <-results[i]
		err := r.err
		if err == nil {
			err = done(i, r)
		}
		if err != nil {
			stop.Store(true)
			return err
		}
	}
	return nil
}

// outputWriter writes the daily output of all runs into one file.
type outputWriter struct {
	file   *os.File
	writer *bufio.Writer
}

// newOutputWriter creates the file path (and missing folders) and writes the header.
func newOutputWriter(path string, header []string) (*outputWriter, error) {
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		return nil, err
	}
	f, err := os.Create(path)
	if err != nil {
		return nil, err
	}
	o := &outputWriter{file: f, writer: bufio.NewWriter(f)}
	if _, err := o.writer.WriteString(strings.Join(header, "\t") + "\n"); err != nil {
		f.Close()
		return nil, err
	}
	return o, nil
}

// write appends rows.
func (o *outputWriter) write(rows []byte) error {
	_, err := o.writer.Write(rows)
	return err
}

// close flushes and closes the file.
func (o *outputWriter) close() error {
	err := o.writer.Flush()
	if cerr := o.file.Close(); err == nil {
		err = cerr
	}
	return err
}
