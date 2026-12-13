package sys

import (
	"slices"
	"testing"

	"go-bumblebeehave-fast/globals"
	"go-bumblebeehave-fast/params"

	"github.com/mlange-42/ark/ecs"
)

func TestExpandNestHabitats(t *testing.T) {
	patches := []patchSite{
		{patchType: "Grassland"}, {patchType: "Grass_improved"}, {patchType: "Improved_Grassland"},
		{patchType: "Hedgerow"}, {patchType: "Grassland"},
	}
	got, err := expandNestHabitats([]string{"Grassland*", "Garden", "Hedgerow"}, patches)
	if err != nil {
		t.Fatal(err)
	}
	// "Grassland*" matches every habitat type that contains "Grassland", each habitat once, in the order of the
	// flower patches. Entries without "*" are copied, also if they do not exist on the map ("Garden").
	want := []string{"Grassland", "Improved_Grassland", "Garden", "Hedgerow"}
	if !slices.Equal(got, want) {
		t.Errorf("got %q, want %q", got, want)
	}
	// "*" not at the end gives an assertion
	if _, err := expandNestHabitats([]string{"Gr*ss"}, patches); err == nil {
		t.Error("expected an error for a '*' that is not at the end")
	}
}

func TestNestSites(t *testing.T) {
	w := ecs.NewWorld()
	e1, e2, e3 := w.NewEntity(), w.NewEntity(), w.NewEntity()
	patches := []patchSite{
		{e1, "Scrub", 100}, {e2, "Grassland", 200}, {e3, "Improved_Grassland", 400},
	}
	// exact match only: "Grassland" does not select "Improved_Grassland"
	sites, area := nestSites([]string{"Grassland", "Scrub"}, patches)
	if !slices.Equal(sites, []ecs.Entity{e1, e2}) || area != 300 {
		t.Errorf("sites %v, area %v; want [e1 e2], 300", sites, area)
	}
}

func TestNestSitesSetupExampleFarm(t *testing.T) {
	a := newExampleFarmSetup(t, 1)
	w := a.World

	// The example farm parameter file simulates "B_terrestris 500" only.
	species := ecs.GetResource[params.Input](w).Species
	if len(species) != 1 || species[0].Name != "B_terrestris" {
		t.Fatalf("species = %v, want only B_terrestris", species)
	}
	nestSites := ecs.GetResource[globals.NestSites](w).BySpecies
	if len(nestSites) != 1 {
		t.Fatalf("nest sites of %d species, want 1", len(nestSites))
	}
	ns := nestSites[0]

	// the example farm has the habitat types Crop_Cereals, Grass_improved, Grassland, Hedgerow, Scrub,
	// Woodland. "Grassland*" matches only "Grassland" ("Grass_improved" does not contain "Grassland").
	gotHabitats := slices.Clone(ns.Habitats)
	slices.Sort(gotHabitats)
	wantHabitats := []string{"Garden", "Grassland", "Hedgerow", "Nestboxes", "Scrub", "Woodland"}
	if !slices.Equal(gotHabitats, wantHabitats) {
		t.Errorf("nestHabitatsList = %q, want %q", gotHabitats, wantHabitats)
	}

	// nest sites: all flower patches with one of these habitat types, in NetLogo's who order, and their area
	wantSites := []ecs.Entity{}
	wantArea := 0.0
	for _, m := range collectPatches(w) {
		if slices.Contains(wantHabitats, m.patchType) {
			wantSites = append(wantSites, m.entity)
			wantArea += m.area
		}
	}
	if len(wantSites) == 0 || !slices.Equal(ns.Sites, wantSites) || ns.Area != wantArea {
		t.Errorf("nest sites: %d with %v m2, want %d with %v m2", len(ns.Sites), ns.Area, len(wantSites), wantArea)
	}
	// the species keep the list of the run file
	if slices.Equal(species[0].NestHabitats, ns.Habitats) {
		t.Errorf("params.Input.Species holds the expanded list %q", species[0].NestHabitats)
	}
}
