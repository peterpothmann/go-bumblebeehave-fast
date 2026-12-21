package ui

import (
	"cmp"
	"slices"

	"go-bumblebeehave-fast/comp"
	"go-bumblebeehave-fast/params"

	"github.com/mlange-42/ark/ecs"
)

// flowerPatch is one flower patch of the map with all its layers.
type flowerPatch struct {
	Entity    ecs.Entity // the flower patch
	X, Y      float64    // centre [m]
	Radius    float64    // [m]
	PatchType string
	Area      float64 // [m2]
	Layers    []flowerLayer
}

// flowerLayer is one layer: one flower species on one flower patch.
type flowerLayer struct {
	Source            comp.Source
	Index             int    // position in snapshot.Layers
	FlowerSpecies     string // name of the flower species, "" for a flower patch without flower species
	StartDay, StopDay float64
	NectarMax         float64 // [µl]
	PollenMax         float64 // [g]
}

// habitat is one entry of the map legend.
type habitat struct {
	Name    string
	Patches int
}

// landscape is a snapshot of the static model data, taken after setup and after each crop rotation.
type landscape struct {
	Patches  []flowerPatch
	index    map[ecs.Entity]int  // flower patch -> index in Patches
	layers   map[comp.Source]int // layer -> flowerLayer.Index
	Habitats []habitat
}

func newLandscape(w *ecs.World) *landscape {
	l := &landscape{}
	var flowerNames []string
	if f := ecs.GetResource[params.Input](w).Flowers; f != nil {
		flowerNames = f.Names
	}

	query := ecs.NewFilter2[comp.Position, comp.FlowerPatch](w).Query()
	for query.Next() {
		pos, fp := query.Get()
		p := flowerPatch{
			Entity:    query.Entity(),
			X:         pos.X,
			Y:         pos.Y,
			Radius:    fp.Radius,
			PatchType: fp.PatchType,
			Area:      fp.Area,
		}
		for i := range fp.Layers {
			ly := &fp.Layers[i]
			name := ""
			if ly.Flower >= 0 && ly.Flower < len(flowerNames) {
				name = flowerNames[ly.Flower]
			}
			p.Layers = append(p.Layers, flowerLayer{
				Source:        comp.Source{Patch: query.Entity(), Layer: i},
				FlowerSpecies: name,
				StartDay:      float64(ly.StartDay),
				StopDay:       float64(ly.StopDay),
				NectarMax:     ly.NectarMax,
				PollenMax:     ly.PollenMax,
			})
		}
		l.Patches = append(l.Patches, p)
	}
	counts := map[string]int{}
	for i := range l.Patches {
		p := &l.Patches[i]
		if counts[p.PatchType] == 0 {
			l.Habitats = append(l.Habitats, habitat{Name: p.PatchType})
		}
		counts[p.PatchType]++
	}
	for i := range l.Habitats {
		l.Habitats[i].Patches = counts[l.Habitats[i].Name]
	}
	slices.SortStableFunc(l.Habitats, func(a, b habitat) int { return cmp.Compare(b.Patches, a.Patches) })
	// Draw large patches first, so small ones stay visible and clickable on top.
	slices.SortFunc(l.Patches, func(a, b flowerPatch) int { return cmp.Compare(b.Radius, a.Radius) })
	l.index, l.layers = map[ecs.Entity]int{}, map[comp.Source]int{}
	for i := range l.Patches {
		l.index[l.Patches[i].Entity] = i
		slices.SortFunc(l.Patches[i].Layers, func(a, b flowerLayer) int {
			return cmp.Compare(a.FlowerSpecies, b.FlowerSpecies)
		})
		for j := range l.Patches[i].Layers {
			ly := &l.Patches[i].Layers[j]
			ly.Index = len(l.layers)
			l.layers[ly.Source] = ly.Index
		}
	}

	return l
}
