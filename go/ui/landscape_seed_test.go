package ui

import (
	"reflect"
	"testing"

	"go-bumblebeehave-fast/input"
	"go-bumblebeehave-fast/params"

	"github.com/mlange-42/ark/ecs"
)

// patchLayout returns position and size of every flower patch of the example farm after setup.
func patchLayout(t *testing.T, seed int64, queens []params.SpeciesQueens) []flowerPatch {
	t.Helper()
	a, _ := exampleFarm(t, seed, queens)
	a.Initialize()
	out := newLandscape(a.World).Patches
	for i := range out { // entities differ between worlds
		out[i].Entity = ecs.Entity{}
		for j := range out[i].Layers {
			out[i].Layers[j].Source.Patch = ecs.Entity{}
		}
	}
	return out
}

// TestLandscapeSeed: what the map shows of the landscape depends neither on the seed nor on the initial queens.
// The landscape setup draws random numbers, but they change only the order of the layers.
func TestLandscapeSeed(t *testing.T) {
	terrestris := []params.SpeciesQueens{{Species: "B_terrestris", Queens: 500}}
	a := patchLayout(t, 7, terrestris)
	three := []params.SpeciesQueens{{Species: "B_terrestris", Queens: 500}, {Species: "B_pascuorum", Queens: 300},
		{Species: "Psithyrus", Queens: 100}}
	if b := patchLayout(t, 7, three); !reflect.DeepEqual(a, b) {
		t.Error("same seed, other queens: the landscape differs")
	}
	for seed := int64(8); seed < 12; seed++ {
		if b := patchLayout(t, seed, terrestris); !reflect.DeepEqual(a, b) {
			t.Errorf("seed %v: the landscape differs from seed 7", seed)
		}
	}
}

// TestLandscapeFlowers: every layer of the example farm names its flower species (comp.Layer.Flower), and the
// flowering period of the layer is the one of that species in the run file.
func TestLandscapeFlowers(t *testing.T) {
	rows := map[string]params.FlowerSpecies{}
	for _, r := range input.ExampleFarmFiles().Config.Flowers {
		if _, ok := rows[r.Name]; !ok { // the model takes the first row of a name
			rows[r.Name] = r
		}
	}
	layers := 0
	for _, p := range patchLayout(t, 1, nil) {
		for _, ly := range p.Layers {
			layers++
			r, ok := rows[ly.FlowerSpecies]
			if !ok {
				t.Fatalf("patch %s: layer with flower species %q, not in the run file", p.PatchType, ly.FlowerSpecies)
			}
			if ly.StartDay != float64(r.StartDay) || ly.StopDay != float64(r.StopDay) {
				t.Errorf("%s: flowering %v to %v, run file %v to %v", ly.FlowerSpecies, ly.StartDay, ly.StopDay,
					r.StartDay, r.StopDay)
			}
		}
	}
	if layers == 0 {
		t.Fatal("no layers")
	}
}
