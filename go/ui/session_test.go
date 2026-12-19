package ui

import (
	"encoding/json"
	"strings"
	"testing"

	"go-bumblebeehave-fast/globals"
	"go-bumblebeehave-fast/obs"

	"github.com/mlange-42/ark/ecs"
)

// TestSessionSameRun: the run of the page, stepped by different numbers of days, is the run of a.Run, and it stops at
// its end.
func TestSessionSameRun(t *testing.T) {
	a, counters := exampleFarm(t, 3, nil)
	a.Run()

	b, stepped := exampleFarm(t, 3, nil)
	s, err := newSession(b, stepped, "example_farm")
	if err != nil {
		t.Fatal(err)
	}
	for _, days := range []int{1, 100, 7, 365} { // more days than the run has
		s.Step(days)
	}
	if err := s.close(); err != nil {
		t.Fatal(err)
	}
	totals := func(c *obs.Counters) [4]float64 {
		return [4]float64{c.TotalBeesEverDied, c.TotalColoniesEverProduced, c.TotalAdultsEverProduced,
			c.TotalForagersEverDiedForaging}
	}
	if got, want := totals(stepped), totals(counters); got != want {
		t.Errorf("bees died, colonies, adults, foragers died: %v, want %v", got, want)
	}
	want := int64(ecs.GetResource[globals.Ticks](a.World).Ticks)
	if p := s.State(); !p.Finished || p.Tick != want {
		t.Errorf("finished %v at tick %d, want true at tick %d", p.Finished, p.Tick, want)
	}
}

// TestSessionState: the state holds one number per flower patch and all colonies, and lists are never null in JSON.
func TestSessionState(t *testing.T) {
	a, counters := exampleFarm(t, 1, nil)
	s, err := newSession(a, counters, "example_farm")
	if err != nil {
		t.Fatal(err)
	}
	defer s.close()
	for _, v := range []any{s.Landscape(), s.State()} {
		data, err := json.Marshal(v)
		if err != nil {
			t.Fatal(err)
		}
		if strings.Contains(string(data), "null") {
			t.Errorf("null in %s", data)
		}
	}
	if p := s.State(); p.Tick != 0 || p.Day != 0 || p.Year != 0 || len(p.Colonies) != 0 {
		t.Errorf("state before the first day: %+v", p)
	}

	s.Step(150)
	p, l := s.State(), s.Landscape()
	if p.Tick != 150 || p.Day != 150 || p.Year != 1 || p.Landscape != l.Number {
		t.Errorf("tick %d, day %d, year %d, landscape %d, want 150, 150, 1, %d", p.Tick, p.Day, p.Year, p.Landscape,
			l.Number)
	}
	if len(p.InFlower) != len(l.Patches) || len(l.Patches) == 0 {
		t.Fatalf("%d patches in flower, %d patches", len(p.InFlower), len(l.Patches))
	}
	flowering := 0
	for i, n := range p.InFlower {
		if n < 0 || n > l.Patches[i].Layers {
			t.Errorf("patch %d: %d of %d flower species in flower", i, n, l.Patches[i].Layers)
		}
		flowering += n
	}
	if flowering == 0 || len(p.Colonies) == 0 || p.Bees.Workers == 0 {
		t.Errorf("day 150: %d flower species in flower, %d colonies, %v workers", flowering, len(p.Colonies),
			p.Bees.Workers)
	}
	for _, c := range p.Colonies {
		if c.Species != l.Species[0].Name || c.Founded < 1 || c.Founded > 150 {
			t.Errorf("colony %+v", c)
		}
	}
}
