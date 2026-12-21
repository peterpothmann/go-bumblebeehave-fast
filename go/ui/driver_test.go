package ui

import (
	"reflect"
	"testing"
)

// newTestSession returns the run of the example farm with seed as the page steps it.
func newTestSession(t *testing.T, seed int64) *session {
	t.Helper()
	a, counters := exampleFarm(t, seed, nil)
	s, err := newSession(a, counters, "example_farm")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() {
		if err := s.close(); err != nil {
			t.Error(err)
		}
	})
	return s
}

// TestStepParts: stepping by parts stops after each part of the day in schedule order, the part count goes from 1 to
// 19, and after the last part the day ends.
func TestStepParts(t *testing.T) {
	s := newTestSession(t, 1)
	s.step(100)
	var parts []string
	for range 30 {
		at := s.drv.run(toPart)
		if at.kind == stopDayEnd {
			break
		}
		if at.partIndex != len(parts)+1 {
			t.Fatalf("part %d reported as %d", len(parts)+1, at.partIndex)
		}
		parts = append(parts, at.system+"."+at.part)
	}
	if len(parts) != 19 || parts[0] != "Morning.tick" || parts[10] != "Day.activities" ||
		parts[18] != "Evening.extinction" {
		t.Fatalf("parts of a day: %v", parts)
	}
	if s.ticks.Ticks != 101 || len(s.drv.lastDay) != 19 || len(s.drv.order) != 19 {
		t.Errorf("tick %d, %d parts timed, %d in order, want 101, 19, 19", s.ticks.Ticks, len(s.drv.lastDay),
			len(s.drv.order))
	}
}

// TestStepTurns: stepping by turns stops after each bee turn of the activity loop, in the order of the personal times,
// and debugReader reads the bee, her task and the stimuli of her colony.
func TestStepTurns(t *testing.T) {
	s := newTestSession(t, 1)
	s.step(120) // spring: colonies with workers
	reader := newDebugReader(s.app.World)
	last := 0.0
	for i := 1; i <= 50; i++ {
		at := s.drv.run(toTurn)
		if at.kind != stopTurn {
			t.Fatalf("turn %d: no stop after a turn", i)
		}
		if at.turn != i || at.part != "activities" || at.bee.IsZero() {
			t.Fatalf("turn %d: stop %+v", i, at)
		}
		d := reader.read(at.bee, s.model.known)
		if len(d.archetypes) == 0 || len(d.resources) == 0 {
			t.Fatalf("turn %d: no entities or resources", i)
		}
		b := d.bee
		if b == nil {
			t.Fatalf("turn %d: no bee", i)
		}
		if b.start < last {
			t.Fatalf("turn %d at %v after a turn at %v", i, b.start, last)
		}
		last = b.start
		if b.alive && (b.task == "" || b.end < b.start) {
			t.Errorf("turn %d: task %q, time %v to %v", i, b.task, b.start, b.end)
		}
	}
	if at := s.drv.run(toDayEnd); at.kind != stopDayEnd || s.ticks.Ticks != 121 {
		t.Errorf("after the rest of the day: stop %+v, tick %d", at, s.ticks.Ticks)
	}
}

// TestSteppingSameRun: stepping by parts and turns gives the same run as stepping by days.
func TestSteppingSameRun(t *testing.T) {
	const days = 140
	record := func(s *session, h *history) {
		snap := s.model.read(int64(s.ticks.Ticks), s.land)
		h.record(&snap)
	}
	var byDay, stepped history
	s := newTestSession(t, 3)
	for range days {
		s.step(1)
		record(s, &byDay)
	}

	s = newTestSession(t, 3)
	for day := 1; day <= days; day++ {
		cmd, n := toDayEnd, 1
		switch day % 3 {
		case 2:
			cmd, n = toPart, 7
		case 0:
			cmd, n = toTurn, 25
		}
		// n steps, fewer if the day ends before (no bee turns in winter), then the rest of the day
		for range n {
			if s.drv.run(cmd); !s.drv.inDay {
				break
			}
		}
		if s.drv.inDay {
			s.drv.run(toDayEnd)
		}
		record(s, &stepped)
	}
	if s.ticks.Ticks != days || !reflect.DeepEqual(stepped, byDay) {
		t.Errorf("stepping by parts and turns differs from stepping by days (tick %d)", s.ticks.Ticks)
	}
}

// TestColonyNumbers: the UI numbers the colonies once, in the order it first sees them, and the day of foundation is
// that day.
func TestColonyNumbers(t *testing.T) {
	s := newTestSession(t, 1)
	histories := map[int64]*colonyHistory{}
	for range 150 {
		s.step(1)
		recordColonies(histories, &s.snap, s.snap.Tick)
	}
	if len(s.snap.Colonies) == 0 {
		t.Fatal("no colonies after 150 days")
	}
	seen := map[int64]bool{}
	for _, c := range s.snap.Colonies {
		if seen[c.Who] {
			t.Errorf("colony number %d twice", c.Who)
		}
		seen[c.Who] = true
		h := histories[c.Who]
		if h == nil || float64(h.Start) != c.Founded {
			t.Errorf("colony %d: founded %v, history from %v", c.Who, c.Founded, h)
		}
	}
}
