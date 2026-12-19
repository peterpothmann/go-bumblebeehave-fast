package ui

import (
	"fmt"
	"image/color"
	"maps"
	"slices"

	"go-bumblebeehave-fast/globals"
	"go-bumblebeehave-fast/obs"
	"go-bumblebeehave-fast/params"

	"github.com/mlange-42/ark-tools/app"
	"github.com/mlange-42/ark/ecs"
)

// session is the run that the page shows. It steps the model by days and describes it as pageLandscape and
// pageState, which the page gets as JSON. It knows nothing of the connection to the page. It is not safe for
// concurrent use.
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

// step simulates up to days days, fewer if the run ends before. It reads the model after each day, because
// modelState numbers the colonies in the order it first sees them.
func (s *session) step(days int) {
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

// pageLandscape is what the page shows of a landscape. It stays the same until the next crop rotation.
type pageLandscape struct {
	Number      int           `json:"number"` // pageState.Landscape
	Title       string        `json:"title"`  // the run, e.g. the name of the run file
	Bounds      pageBounds    `json:"bounds"`
	Patches     []pagePatch   `json:"patches"` // large ones first
	Habitats    []pageHabitat `json:"habitats"`
	Species     []pageSpecies `json:"species"`     // the species that found colonies, by name
	BadgerRange float64       `json:"badgerRange"` // [m]
}

// pageBounds is the part of the landscape the map shows [m].
type pageBounds struct {
	MinX float64 `json:"minX"`
	MaxX float64 `json:"maxX"`
	MinY float64 `json:"minY"`
	MaxY float64 `json:"maxY"`
}

// pagePatch is a flower patch on the map.
type pagePatch struct {
	X      float64 `json:"x"`      // centre [m]
	Y      float64 `json:"y"`      // [m]
	Radius float64 `json:"radius"` // [m]
	Colour string  `json:"colour"` // habitat colour, #rrggbb
	Layers int     `json:"layers"` // number of flower species
}

// pageHabitat is a habitat type in the legend.
type pageHabitat struct {
	Name    string `json:"name"`
	Colour  string `json:"colour"` // #rrggbb
	Patches int    `json:"patches"`
}

// pageSpecies is a bee species with the colour of its colonies.
type pageSpecies struct {
	Name   string `json:"name"`
	Colour string `json:"colour"` // #rrggbb
}

// pageState is what the page shows of the model at the end of a day.
type pageState struct {
	Tick      int64  `json:"tick"`
	Day       int64  `json:"day"`       // day of the year, 1 to 365, 0 before the first day
	Year      int64  `json:"year"`      // from 1, 0 before the first day
	Landscape int    `json:"landscape"` // pageLandscape.Number
	Finished  bool   `json:"finished"`
	Error     string `json:"error,omitempty"` // a failed day

	InFlower []int         `json:"inFlower"` // flower species in flower, by the index in pageLandscape.Patches
	Colonies []pageColony  `json:"colonies"`
	Badgers  [][2]float64  `json:"badgers"` // [m]
	Bees     pageBeeCounts `json:"bees"`
}

// pageColony is a colony on the map.
type pageColony struct {
	X           float64 `json:"x"`           // [m]
	Y           float64 `json:"y"`           // [m]
	Founded     float64 `json:"founded"`     // tick of the foundation
	Species     string  `json:"species"`     // pageSpecies.Name
	Size        float64 `json:"size"`        // bees in the colony, brood included
	CuckooQueen bool    `json:"cuckooQueen"` // an adult cuckoo bumblebee queen is in the nest
}

// pageBeeCounts are the numbers of bees in the landscape (beeCounts).
type pageBeeCounts struct {
	Hibernating     float64 `json:"hibernating"`
	Searching       float64 `json:"searching"`
	CuckooSearching float64 `json:"cuckooSearching"`
	Cuckoos         float64 `json:"cuckoos"`
	Eggs            float64 `json:"eggs"`
	Larvae          float64 `json:"larvae"`
	Pupae           float64 `json:"pupae"`
	Workers         float64 `json:"workers"`
	Males           float64 `json:"males"`
	Queens          float64 `json:"queens"`
}

// landscape describes the current landscape for the page.
func (s *session) landscape() pageLandscape {
	p := pageLandscape{
		Number:      s.landNo,
		Title:       s.title,
		Bounds:      pageBounds(s.bounds),
		Patches:     []pagePatch{}, // an empty list in JSON, not null
		Habitats:    []pageHabitat{},
		BadgerRange: s.land.BadgerRange,
	}
	for i := range s.land.Patches {
		f := &s.land.Patches[i]
		p.Patches = append(p.Patches, pagePatch{f.X, f.Y, f.Radius, hexColour(f.Colour), len(f.Layers)})
	}
	for _, h := range s.land.Habitats {
		p.Habitats = append(p.Habitats, pageHabitat{prettyName(h.Name), hexColour(h.Colour), h.Patches})
	}
	p.Species = []pageSpecies{}
	for _, name := range slices.Sorted(maps.Keys(s.speciesColour)) {
		p.Species = append(p.Species, pageSpecies{prettyName(name), hexColour(s.speciesColour[name])})
	}
	return p
}

// state describes the model at the end of the day the run has reached.
func (s *session) state() pageState {
	b := s.snap.Bees
	p := pageState{
		Tick:      s.snap.Tick,
		Day:       tickDay(s.snap.Tick),
		Year:      tickYear(s.snap.Tick),
		Landscape: s.landNo,
		Finished:  s.finished,
		InFlower:  []int{},
		Colonies:  []pageColony{},
		Badgers:   [][2]float64{},
		Bees: pageBeeCounts{b.Hibernating, b.Searching, b.CuckooSearching, b.Cuckoos, b.Eggs, b.Larvae, b.Pupae,
			b.Workers, b.Males, b.Queens},
	}
	if s.err != nil {
		p.Error = s.err.Error()
	}
	for i := range s.land.Patches {
		p.InFlower = append(p.InFlower, s.land.Patches[i].layersInFlower(&s.snap))
	}
	for i := range s.snap.Colonies {
		c := &s.snap.Colonies[i]
		p.Colonies = append(p.Colonies,
			pageColony{c.X, c.Y, c.Founded, prettyName(c.Species), c.Size(), c.CuckooQueen})
	}
	p.Badgers = append(p.Badgers, s.snap.Badgers...)
	return p
}

// hexColour writes c as #rrggbb.
func hexColour(c color.RGBA) string {
	return fmt.Sprintf("#%02x%02x%02x", c.R, c.G, c.B)
}
