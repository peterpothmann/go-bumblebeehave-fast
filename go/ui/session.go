package ui

import (
	"fmt"
	"image/color"
	"maps"
	"slices"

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
	title  string
	app    *app.App
	drv    *driver
	ticks  *globals.Ticks
	model  *modelState
	land   *landscape
	landNo int    // number of the landscape, from 1, one more after each crop rotation
	bounds bounds // the part of the landscape the map shows, from the landscape of the start
	snap   snapshot

	speciesColour map[string]color.RGBA
	finished      bool
	err           error // a failed day: the run is over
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
	s.bounds = s.land.bounds()
	s.model = newModel(a.World, counters)
	s.speciesColour = speciesColours(ecs.GetResource[params.Input](a.World).Species)
	s.snap = s.model.read(int64(s.ticks.Ticks), s.land)
	s.drv.start()
	return s, nil
}

// Step simulates up to days days, fewer if the run ends before. It reads the model after each day, because
// modelState numbers the colonies in the order it first sees them.
func (s *session) Step(days int) {
	for range days {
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
		// The crop rotation replaces all foodsources: read the new patches.
		if len(s.land.Patches) > 0 && !s.app.World.Alive(s.land.Patches[0].Entity) {
			s.land = newLandscape(s.app.World)
			s.landNo++
		}
		s.snap = s.model.read(int64(s.ticks.Ticks), s.land)
	}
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

// Landscape describes the current landscape for the page.
func (s *session) Landscape() page.Landscape {
	l := page.Landscape{
		Number:      s.landNo,
		Program:     programName,
		Title:       s.title,
		Bounds:      page.Bounds(s.bounds),
		Patches:     []page.Patch{}, // an empty list in JSON, not null
		Habitats:    []page.Habitat{},
		BadgerRange: s.land.BadgerRange,
	}
	for i := range s.land.Patches {
		f := &s.land.Patches[i]
		l.Patches = append(l.Patches, page.Patch{X: f.X, Y: f.Y, Radius: f.Radius, Colour: hexColour(f.Colour),
			Layers: len(f.Layers)})
	}
	for _, h := range s.land.Habitats {
		l.Habitats = append(l.Habitats, page.Habitat{Name: prettyName(h.Name), Colour: hexColour(h.Colour),
			Patches: h.Patches})
	}
	l.Species = []page.Species{}
	for _, name := range slices.Sorted(maps.Keys(s.speciesColour)) {
		l.Species = append(l.Species, page.Species{Name: prettyName(name),
			Colour: hexColour(s.speciesColour[name])})
	}
	return l
}

// State describes the model at the end of the day the run has reached.
func (s *session) State() page.State {
	b := s.snap.Bees
	st := page.State{
		Tick:      s.snap.Tick,
		Day:       tickDay(s.snap.Tick),
		Year:      tickYear(s.snap.Tick),
		Landscape: s.landNo,
		Finished:  s.finished,
		InFlower:  []int{},
		Colonies:  []page.Colony{},
		Badgers:   [][2]float64{},
		Bees:      page.BeeCounts(b),
	}
	if s.err != nil {
		st.Error = s.err.Error()
	}
	for i := range s.land.Patches {
		st.InFlower = append(st.InFlower, s.land.Patches[i].layersInFlower(&s.snap))
	}
	for i := range s.snap.Colonies {
		c := &s.snap.Colonies[i]
		st.Colonies = append(st.Colonies,
			page.Colony{X: c.X, Y: c.Y, Founded: c.Founded, Species: prettyName(c.Species),
				Size: c.Size(), CuckooQueen: c.CuckooQueen})
	}
	st.Badgers = append(st.Badgers, s.snap.Badgers...)
	return st
}

// hexColour writes c as #rrggbb.
func hexColour(c color.RGBA) string {
	return fmt.Sprintf("#%02x%02x%02x", c.R, c.G, c.B)
}
