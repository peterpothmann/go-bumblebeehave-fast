package ui

import (
	"testing"

	"go-bumblebeehave-fast/input"
	"go-bumblebeehave-fast/obs"
	"go-bumblebeehave-fast/params"
	"go-bumblebeehave-fast/schedule"

	"github.com/mlange-42/ark-tools/app"
)

// exampleFarm returns the run of the example farm with seed and initial queens, set up like GO-BumbleBEEHAVE-fast does it: the
// model systems, then obs.Counters. queens nil keeps those of the run file.
func exampleFarm(t *testing.T, seed int64, queens []params.SpeciesQueens) (*app.App, *obs.Counters) {
	t.Helper()
	f := input.ExampleFarmFiles()
	c := f.Config
	run := *c.Run
	run.Seed = seed
	c.Run = &run
	if queens != nil {
		c.InitialQueens = queens
	}
	p, err := input.Build(c, f.Landscapes)
	if err != nil {
		t.Fatal(err)
	}
	a := schedule.Default(p, nil)
	counters := &obs.Counters{}
	a.AddSystem(counters)
	return a, counters
}
