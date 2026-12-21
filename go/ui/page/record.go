package page

// keptDays is the number of days before the latest one that the page can show again. Of older days only the totals are
// kept, so that long runs need little memory.
const keptDays = 730

// record keeps what the run has shown so far, so that a page can go back in time and a reloaded page has all days.
type record struct {
	run        Run
	info       Info
	days       []Day // by tick
	landscapes map[int]Landscape
}

func newRecord(run Run) *record {
	r := &record{run: run, info: run.Info(), landscapes: map[int]Landscape{}}
	r.add(run.Day())
	return r
}

// step simulates up to days days, fewer if the run ends before, and returns them.
func (r *record) step(days int) []Day {
	out := []Day{}
	for range days {
		if r.days[len(r.days)-1].Finished {
			break
		}
		r.run.Step()
		d := r.run.Day()
		r.add(d)
		out = append(out, d)
	}
	return out
}

// add keeps the day d. A day with the tick of the latest one replaces it: the day after it failed.
func (r *record) add(d Day) {
	if n := len(r.days); n > 0 && r.days[n-1].Tick == d.Tick {
		r.days = r.days[:n-1]
	}
	r.days = append(r.days, d)
	if _, ok := r.landscapes[d.Landscape]; !ok {
		r.landscapes[d.Landscape] = r.run.Landscape()
	}
	if i := len(r.days) - 1 - keptDays - 1; i >= 0 {
		old := &r.days[i]
		old.Reduced, old.Food, old.Colonies, old.Badgers = true, [][3]float64{}, []Colony{}, [][2]float64{}
	}
}

// runAnswer is everything a page needs when it is opened.
type runAnswer struct {
	Info     Info  `json:"info"`
	KeptDays int   `json:"keptDays"`
	Days     []Day `json:"days"` // by tick
}

func (r *record) all() runAnswer {
	return runAnswer{Info: r.info, KeptDays: keptDays, Days: r.days}
}
