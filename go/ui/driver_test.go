package ui

import (
	"reflect"
	"testing"

	"go-bumblebeehave-fast/ui/page"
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

// stepDays steps s by days days.
func stepDays(s *session, days int) {
	for range days {
		s.Step()
	}
}

// TestStepParts: stepping by parts stops after each part of the day in schedule order, the part count goes from 1 to
// 19, and after the last part the day ends.
func TestStepParts(t *testing.T) {
	s := newTestSession(t, 1)
	stepDays(s, 100)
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
	stepDays(s, 120) // spring: colonies with workers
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
	var byDay, stepped []page.Day
	s := newTestSession(t, 3)
	for range days {
		s.Step()
		byDay = append(byDay, s.Day())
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
		s.read()
		stepped = append(stepped, s.Day())
	}
	if s.ticks.Ticks != days || !reflect.DeepEqual(stepped, byDay) {
		t.Errorf("stepping by parts and turns differs from stepping by days (tick %d)", s.ticks.Ticks)
	}
}

// TestColonyNumbers: the UI numbers the colonies once, in the order it first sees them, and the day of foundation is
// that day.
func TestColonyNumbers(t *testing.T) {
	s := newTestSession(t, 1)
	first := map[int]int{} // colony number -> the first day with the colony
	for day := 1; day <= 150; day++ {
		s.Step()
		seen := map[int]bool{}
		for _, c := range s.snap.Colonies {
			if seen[c.ID] {
				t.Errorf("day %d: colony number %d twice", day, c.ID)
			}
			seen[c.ID] = true
			if _, ok := first[c.ID]; !ok {
				first[c.ID] = day
			}
			if c.Founded != first[c.ID] {
				t.Errorf("colony %d: founded %d, first seen %d", c.ID, c.Founded, first[c.ID])
			}
		}
	}
	if len(first) == 0 {
		t.Fatal("no colonies after 150 days")
	}
}
