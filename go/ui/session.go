package ui

import (
	"cmp"
	"fmt"
	"math"
	"slices"

	"go-bumblebeehave-fast/day"
	"go-bumblebeehave-fast/globals"
	"go-bumblebeehave-fast/obs"
	"go-bumblebeehave-fast/params"
	"go-bumblebeehave-fast/ui/page"

	"github.com/mlange-42/ark-tools/app"
	"github.com/mlange-42/ark/ecs"
)

// programName is the heading of the page.
const programName = "GO-BumbleBEEHAVE-fast"

// session is the run that the page shows (page.Run).
type session struct {
	title    string
	app      *app.App
	drv      *driver
	ticks    *globals.Ticks
	model    *modelState
	land     *landscape
	landNo   int // number of the landscape, from 1, one more after each crop rotation
	snap     snapshot
	finished bool
	err      error // a failed day: the run is over
}

// newSession initializes the run a and starts its model goroutine. a must be set up with all systems of the run but
// not initialized. counters must be a system of a. A panic of the setup is returned as error.
func newSession(a *app.App, counters *obs.Counters, title string) (s *session, err error) {
	defer func() {
		if r := recover(); r != nil {
			s, err = nil, fmt.Errorf("setup failed: %v", r)
		}
	}()
	s = &session{title: title, app: a, drv: newDriver(a)}
	a.Initialize()

	s.ticks = ecs.GetResource[globals.Ticks](a.World)
	s.land, s.landNo = newLandscape(a.World), 1
	s.model = newModel(a.World, counters)
	s.read()
	s.drv.start()
	return s, nil
}

// Step simulates one day.
func (s *session) Step() {
	if s.finished {
		return
	}
	stopped := s.drv.run(toDayEnd)
	if stopped.err != nil {
		s.err = fmt.Errorf("day %d: %w", s.ticks.Ticks, stopped.err)
		s.finished = true
		return // the state after a panic is not read
	}
	s.finished = stopped.finished
	s.read()
}

// read reads the model at the end of a day. It must run on every day, because modelState numbers the colonies in the
// order it first sees them.
func (s *session) read() {
	// The crop rotation replaces all foodsources: read the new patches.
	if len(s.land.Patches) > 0 && !s.app.World.Alive(s.land.Patches[0].Entity) {
		s.land = newLandscape(s.app.World)
		s.landNo++
	}
	s.snap = s.model.read(int(s.ticks.Ticks), s.land)
}

// close ends the run at the day it has reached and returns the error of a failed day. The session must not be used
// afterwards.
func (s *session) close() error {
	if !s.finished {
		s.app.Finalize()
		s.finished = true
	}
	s.drv.close()
	return s.err
}

// Info describes the run for the page.
func (s *session) Info() page.Info {
	w := s.app.World
	constants := ecs.GetResource[params.Constants](w)
	info := page.Info{
		Program:       programName,
		Title:         s.title,
		Days:          max(ecs.GetResource[params.Termination](w).MaxTicks, 0),
		Species:       []page.Species{}, // an empty list in JSON, not null
		ForagingRange: constants.Foraging.MaxForagingRange,
		BadgerRange:   constants.Badgers.Range,
	}
	for _, sp := range ecs.GetResource[params.Input](w).Species {
		info.Species = append(info.Species, page.Species{Name: prettyName(sp.Name), Cuckoo: sp.Parasitic,
			EmergeMean: sp.EmergenceDayMean, EmergeSD: sp.EmergenceDaySD, SeasonStop: int(sp.SeasonStop)})
	}
	slices.SortFunc(info.Species, func(a, b page.Species) int { return cmp.Compare(a.Name, b.Name) })
	return info
}

// Landscape describes the current landscape for the page.
func (s *session) Landscape() page.Landscape {
	l := page.Landscape{Number: s.landNo, Patches: []page.Patch{}, Habitats: []page.Habitat{}}
	habitats := map[string]int{}
	for i, h := range s.land.Habitats {
		habitats[h.Name] = i
		l.Habitats = append(l.Habitats, page.Habitat{Name: prettyName(h.Name), Colour: habitatColour(h.Name),
			Patches: h.Patches})
	}
	for i := range s.land.Patches {
		f := &s.land.Patches[i]
		p := page.Patch{X: f.X, Y: f.Y, Radius: f.Radius, Area: f.Area, Habitat: habitats[f.PatchType],
			Flowers: []page.Flower{}}
		for j := range f.Layers {
			ly := &f.Layers[j]
			p.Flowers = append(p.Flowers, page.Flower{Name: prettyName(ly.FlowerSpecies), Start: int(ly.StartDay),
				Stop: int(ly.StopDay) - 1, NectarMax: round(ly.NectarMax / 1000), PollenMax: round(ly.PollenMax)})
		}
		l.Patches = append(l.Patches, p)
	}
	return l
}

// Day describes the model at the end of the day the run has reached.
func (s *session) Day() page.Day {
	n := &s.snap
	d := page.Day{
		Tick:      n.Tick,
		Landscape: s.landNo,
		Finished:  s.finished,
		Totals: page.Totals{
			Nectar:          round(n.NectarLeft / 1e6),
			Pollen:          round(n.PollenLeft / 1000),
			Hibernating:     n.Bees.Hibernating,
			Searching:       n.Bees.Searching,
			CuckooSearching: n.Bees.CuckooSearching,
			Colonies:        float64(len(n.Colonies)),
			Bees:            n.Bees.Bees,
			Energy:          round(n.Energy),
			PollenStore:     round(n.Pollen),
			Trips:           n.ForagerTrips,
		},
		Food:     [][3]float64{},
		Colonies: []page.Colony{},
		Badgers:  append([][2]float64{}, n.Badgers...),
	}
	if s.err != nil {
		d.Error = s.err.Error()
	}
	for i, l := range n.Layers {
		if l.Nectar > 0 || l.Pollen > 0 { // in flower, as the colony update of the model sees it
			d.Food = append(d.Food, [3]float64{float64(i), round(l.Nectar / 1000), round(l.Pollen)})
		}
	}
	for i := range n.Colonies {
		d.Colonies = append(d.Colonies, s.colony(&n.Colonies[i]))
	}
	return d
}

// colony describes a colony for the page.
func (s *session) colony(c *colonyView) page.Colony {
	out := page.Colony{
		ID: c.ID, X: round(c.X), Y: round(c.Y), Species: prettyName(c.Species), CuckooQueen: c.CuckooQueen,
		Bees:   c.Counts.Bees,
		Energy: round(c.Stores.Energy), IdealEnergy: round(c.Stores.IdealEnergy),
		Pollen: round(c.Stores.Pollen), IdealPollen: round(c.Stores.IdealPollen),
		Founded:          c.Founded,
		FirstWorkers:     dateTick(c.Colony.EusocialPhaseDate),
		QueenProduction:  dateTick(c.Colony.QueenProductionDate),
		MaleEggs:         dateTick(c.Colony.SwitchPointDate),
		CompetitionPoint: dateTick(c.Colony.CompetitionPointDate),
		Known:            [][3]float64{},
	}
	for patch, known := range c.Known {
		if i, ok := s.land.index[patch]; ok {
			out.Known = append(out.Known, [3]float64{float64(i), known.Nectar, known.Pollen})
		}
	}
	slices.SortFunc(out.Known, func(a, b [3]float64) int { return cmp.Compare(a[0], b[0]) })
	return out
}

// dateTick is the tick of d, 0 if d is not set.
func dateTick(d day.Date) int {
	if !d.IsSet() {
		return 0
	}
	return int(d.Day())
}

// round keeps 3 decimals, enough for the page. It keeps the days small.
func round(v float64) float64 {
	return math.Round(v*1000) / 1000
}
