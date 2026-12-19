package ui

import (
	"fmt"
	"reflect"
	"slices"
	"strings"

	"go-bumblebeehave-fast/comp"
	"go-bumblebeehave-fast/globals"

	"github.com/mlange-42/ark/ecs"
)

// debugState describes the model where it stopped. It is read while the model waits for the
// next command (driver), never while it runs.
type debugState struct {
	archetypes []archetypeRow // non-empty archetypes, most entities first
	entities   int
	memory     int         // memory of the component storage [bytes]
	resources  [][2]string // name and value of the resources of package globals
	bee        *beeView    // the bee of the last turn, nil if the model did not stop after a turn
}

// archetypeRow is one archetype of the world: entities with the same components.
type archetypeRow struct {
	components string
	entities   int
}

// beeView is the bee whose turn it was, after her turn.
type beeView struct {
	alive                bool // false: she died in her turn (on a foraging trip)
	number               int
	caste, stage, task   string
	colony               int64   // the number the UI gives her colony, 0 without colony
	colonyX, colonyY     float64 // the nest
	start, end           float64 // personal time before and after the turn [s]
	thresholds, stimuli  comp.Thresholds
	hasStimuli           bool // the bee has a colony, so the stimuli are those of her colony
	energy, pollen       float64
	carriedN, carriedP   float64    // load of the bee or cohort: nectar [kJ], pollen [g]
	nectarSrc, pollenSrc ecs.Entity // flower patches of the next nectar and pollen trip, zero for none
}

// debugReader reads the world for debugState.
type debugReader struct {
	world    *ecs.World
	daytime  *globals.Daytime
	bees     *ecs.Map3[comp.Bee, comp.Thresholds, comp.Forager]
	colonies *ecs.Map3[comp.Position, comp.ColonyStimuli, comp.ColonyStores]
	globals  []any // pointers to the resources of package globals
}

func newDebugReader(w *ecs.World) *debugReader {
	return &debugReader{
		world:    w,
		daytime:  ecs.GetResource[globals.Daytime](w),
		bees:     ecs.NewMap3[comp.Bee, comp.Thresholds, comp.Forager](w),
		colonies: ecs.NewMap3[comp.Position, comp.ColonyStimuli, comp.ColonyStores](w),
		globals: []any{
			ecs.GetResource[globals.Ticks](w), ecs.GetResource[globals.Calendar](w),
			ecs.GetResource[globals.Daytime](w), ecs.GetResource[globals.ActiveBees](w),
			ecs.GetResource[globals.Flowering](w), ecs.GetResource[globals.BroodTotals](w),
			ecs.GetResource[globals.Landscape](w), ecs.GetResource[globals.NestSites](w),
		},
	}
}

// read collects the debug state. bee is the bee of the last turn, zero if the model did not stop after a turn.
// known gives the colony numbers of the UI.
func (r *debugReader) read(bee ecs.Entity, known map[ecs.Entity]colonyID) debugState {
	var d debugState
	st := r.world.Stats()
	d.entities, d.memory = st.Entities.Used, st.MemoryUsed
	for _, a := range st.Archetypes {
		n := 0
		for _, t := range a.Tables {
			n += t.Size
		}
		if n == 0 {
			continue
		}
		names := make([]string, len(a.ComponentTypeNames))
		for i, name := range a.ComponentTypeNames {
			names[i] = strings.TrimPrefix(name, "comp.")
		}
		d.archetypes = append(d.archetypes, archetypeRow{strings.Join(names, " "), n})
	}
	slices.SortStableFunc(d.archetypes, func(a, b archetypeRow) int { return b.entities - a.entities })
	for _, res := range r.globals {
		d.resources = append(d.resources, resourceRows(res)...)
	}
	if !bee.IsZero() {
		d.bee = r.readBee(bee, known)
	}
	return d
}

// resourceRows formats the fields of a resource: one row per field, slices and maps by their length.
func resourceRows(res any) [][2]string {
	v := reflect.ValueOf(res).Elem()
	t := v.Type()
	out := [][2]string{}
	for i := range t.NumField() {
		f := t.Field(i)
		if !f.IsExported() {
			continue
		}
		fv := v.Field(i)
		val := ""
		switch fv.Kind() {
		case reflect.Slice, reflect.Map:
			val = fmt.Sprintf("%d items", fv.Len())
		case reflect.Float64:
			val = formatFloat(fv.Float())
		default:
			val = fmt.Sprint(fv.Interface())
		}
		out = append(out, [2]string{t.Name() + "." + f.Name, val})
	}
	return out
}

func formatFloat(v float64) string {
	return fmt.Sprintf("%.6g", v)
}

func (r *debugReader) readBee(e ecs.Entity, known map[ecs.Entity]colonyID) *beeView {
	v := &beeView{start: r.daytime.Time}
	if !r.world.Alive(e) {
		return v
	}
	b, th, fo := r.bees.Get(e)
	v.alive, v.number, v.end = true, b.Number, b.PersonalTime
	v.caste, v.stage, v.task = b.Caste.String(), b.Stage.String(), b.Activity.String()
	v.thresholds = *th
	v.carriedN, v.carriedP = fo.CarriedNectar, fo.CarriedPollen
	if !fo.NectarSource.IsZero() && r.world.Alive(fo.NectarSource.Patch) {
		v.nectarSrc = fo.NectarSource.Patch
	}
	if !fo.PollenSource.IsZero() && r.world.Alive(fo.PollenSource.Patch) {
		v.pollenSrc = fo.PollenSource.Patch
	}
	if !b.Colony.IsZero() && r.world.Alive(b.Colony) {
		pos, stim, stores := r.colonies.Get(b.Colony)
		v.colony = known[b.Colony].Who
		v.colonyX, v.colonyY = pos.X, pos.Y
		v.stimuli = comp.Thresholds{Egglaying: stim.Egglaying, NectarForaging: stim.NectarForaging,
			PollenForaging: stim.PollenForaging, Nursing: stim.Nursing}
		v.hasStimuli = true
		v.energy, v.pollen = stores.Energy, stores.Pollen
	}
	return v
}
