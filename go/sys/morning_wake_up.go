package sys

import (
	"math/rand/v2"
	"slices"

	"go-bumblebeehave-fast/comp"
	"go-bumblebeehave-fast/enum/activity"
	"go-bumblebeehave-fast/enum/caste"
	"go-bumblebeehave-fast/enum/stage"
	"go-bumblebeehave-fast/globals"
	"go-bumblebeehave-fast/params"

	"github.com/mlange-42/ark-tools/resource"
	"github.com/mlange-42/ark/ecs"
)

// wakeUp gives every active adult worker and queen her wake-up time and fills the daily activity queue.
//
// Part of the morning routine, after queenEmergence and before colonyUpdate.
// Initialize runs it also at ticks = 0 (all queens hibernate then, the queue stays empty).
//
// NetLogo: part of UpdateMorning_Proc.
type wakeUp struct {
	rng       *rand.Rand
	constants *params.Constants
	active    *globals.ActiveBees

	beeFilter *ecs.Filter1[comp.Bee]
	beeMap    *ecs.Map1[comp.Bee]

	bees []ecs.Entity // buffer of beesWhere
}

func (s *wakeUp) Initialize(w *ecs.World) {
	s.rng = rand.New(ecs.GetResource[resource.Rand](w))
	s.constants = ecs.GetResource[params.Constants](w)
	s.active = ecs.GetResource[globals.ActiveBees](w)

	s.beeFilter = ecs.NewFilter1[comp.Bee](w)
	s.beeMap = ecs.NewMap1[comp.Bee](w)
	s.Update(w) // run at ticks = 0
}

func (s *wakeUp) Update(w *ecs.World) {
	// ORDER: MATTERS for ties: the order of the active list decides which bee acts first at the same time, e.g. who
	// empties a foodsource. NetLogo puts the bees in the random order of ask into the list (fput, i.e. in reverse),
	// then sorts it with the stable sort-by. Here: shuffle, then a stable sort.
	randomTimeToGetUp := s.constants.Activities.GetUpSpread // [s]
	s.bees = beesWhere(s.bees, s.beeFilter, isActiveAdult)
	shuffle(s.rng, s.bees)
	list := make([]ecs.Entity, 0, len(s.bees))
	for _, e := range s.bees {
		b := s.beeMap.Get(e)
		b.PersonalTime = s.constants.Activities.GetUpTime + randomInt(s.rng, randomTimeToGetUp)
		list = append(list, e)
	}
	slices.Reverse(list) // fput
	slices.SortStableFunc(list, func(a, b ecs.Entity) int {
		ta, tb := s.beeMap.Get(a).PersonalTime, s.beeMap.Get(b).PersonalTime
		if ta < tb {
			return -1
		}
		if tb < ta {
			return 1
		}
		return 0
	})
	s.active.Set(list, func(e ecs.Entity) float64 { return s.beeMap.Get(e).PersonalTime })
}

func (s *wakeUp) Finalize(w *ecs.World) {}

// isActiveAdult is true for an active adult worker or queen.
func isActiveAdult(b *comp.Bee) bool {
	return (b.Caste == caste.Worker || b.Caste == caste.Queen) && b.Activity != activity.Hibernate && b.Stage == stage.Adult
}
