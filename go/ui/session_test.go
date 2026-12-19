package ui

import (
	"encoding/json"
	"math"
	"strings"
	"testing"

	"go-bumblebeehave-fast/globals"
	"go-bumblebeehave-fast/obs"
	"go-bumblebeehave-fast/ui/page"

	"github.com/mlange-42/ark/ecs"
)

// TestSessionSameRun: the run of the page is the run of a.Run, and it stops at its end.
func TestSessionSameRun(t *testing.T) {
	a, counters := exampleFarm(t, 3, nil)
	a.Run()

	b, stepped := exampleFarm(t, 3, nil)
	s, err := newSession(b, stepped, "example_farm")
	if err != nil {
		t.Fatal(err)
	}
	stepDays(s, 400) // more days than the run has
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
	want := int(ecs.GetResource[globals.Ticks](a.World).Ticks)
	if p := s.Day(); !p.Finished || p.Tick != want {
		t.Errorf("finished %v at tick %d, want true at tick %d", p.Finished, p.Tick, want)
	}
}

// TestSessionDay: the day refers to the patches and flowers of the landscape and to the species of the run, and lists
// are never null in JSON.
func TestSessionDay(t *testing.T) {
	s := newTestSession(t, 1)
	for _, v := range []any{s.Info(), s.Landscape(), s.Day()} {
		data, err := json.Marshal(v)
		if err != nil {
			t.Fatal(err)
		}
		if strings.Contains(string(data), "null") {
			t.Errorf("null in %s", data)
		}
	}
	if d := s.Day(); d.Tick != 0 || len(d.Colonies) != 0 || d.Totals.Hibernating == 0 {
		t.Errorf("before the first day: %+v", d)
	}

	stepDays(s, 150)
	info, d, l := s.Info(), s.Day(), s.Landscape()
	if d.Tick != 150 || d.Landscape != l.Number || info.Days != 365 {
		t.Errorf("tick %d, landscape %d, %d days, want 150, %d, 365", d.Tick, d.Landscape, info.Days, l.Number)
	}
	if len(d.Food) == 0 || len(d.Colonies) == 0 || d.Totals.Workers == 0 || d.Totals.Trips == 0 {
		t.Fatalf("day 150: %d flowers, %d colonies, totals %+v", len(d.Food), len(d.Colonies), d.Totals)
	}

	var flowers []page.Flower
	for _, p := range l.Patches {
		flowers = append(flowers, p.Flowers...)
		if p.Habitat < 0 || p.Habitat >= len(l.Habitats) || p.Radius <= 0 || p.Area <= 0 {
			t.Errorf("patch %+v", p)
		}
	}
	for _, f := range d.Food {
		fl := flowers[int(f[0])]
		if fl.Start > 150 || fl.Stop < 150 {
			t.Errorf("%s is in flower from %d to %d, not on day 150", fl.Name, fl.Start, fl.Stop)
		}
		if f[1] > fl.NectarMax || f[2] > fl.PollenMax {
			t.Errorf("%s: %v ml nectar, %v g pollen left of %v, %v", fl.Name, f[1], f[2], fl.NectarMax, fl.PollenMax)
		}
	}

	var sum page.Bees
	known := 0
	for _, c := range d.Colonies {
		if c.Species != info.Species[0].Name || c.Founded < 1 || c.Founded > 150 {
			t.Errorf("colony %+v", c)
		}
		sum.Workers += c.Workers
		sum.Larvae += c.Larvae
		for _, k := range c.Known {
			known++
			p := l.Patches[int(k[0])]
			if dist := math.Hypot(p.X-c.X, p.Y-c.Y); dist > info.ForagingRange+0.01 || k[1]+k[2] == 0 {
				t.Errorf("colony %d knows a patch at %v m by %v and %v bees", c.ID, dist, k[1], k[2])
			}
		}
	}
	if sum.Workers != d.Totals.Workers || sum.Larvae != d.Totals.Larvae || known == 0 {
		t.Errorf("colonies: %v workers, %v larvae, %d known patches, totals %+v", sum.Workers, sum.Larvae, known,
			d.Totals)
	}
}
