package page

// Run is the run that the page shows. A model program implements it. Show calls it from one goroutine at a time and
// not after it has returned.
type Run interface {
	Info() Info
	// Landscape is the landscape at the end of the latest day.
	Landscape() Landscape
	// Day is the model at the end of the latest day. The run starts with a day of tick 0, the state before the first
	// day.
	Day() Day
	// Step simulates one day. Show does not call it after a day with Day.Finished.
	Step()
}

// Info describes the run. It does not change.
type Info struct {
	Program       string    `json:"program"`       // the name of the model program
	Title         string    `json:"title"`         // the run, e.g. the name of the run file
	Days          int       `json:"days"`          // length of the run, 0 without a limit
	Species       []Species `json:"species"`       // by name
	ForagingRange float64   `json:"foragingRange"` // to the centre of a patch [m]
	BadgerRange   float64   `json:"badgerRange"`   // [m]
}

// Species is a bee species.
type Species struct {
	Name       string  `json:"name"`
	Cuckoo     bool    `json:"cuckoo"`     // a cuckoo bumblebee, founds no colonies
	EmergeMean float64 `json:"emergeMean"` // the queens emerge from hibernation, day of the year
	EmergeSD   float64 `json:"emergeSD"`   // its standard deviation [d]
	SeasonStop int     `json:"seasonStop"` // end of the season, day of the year
}

// Landscape holds the flower patches. It stays the same until the next crop rotation.
type Landscape struct {
	Number   int       `json:"number"`  // from 1, see Day.Landscape
	Patches  []Patch   `json:"patches"` // large ones first
	Habitats []Habitat `json:"habitats"`
}

// Patch is a flower patch on the map.
type Patch struct {
	X       float64  `json:"x"`       // centre [m]
	Y       float64  `json:"y"`       // [m]
	Radius  float64  `json:"radius"`  // [m]
	Area    float64  `json:"area"`    // [m2]
	Habitat int      `json:"habitat"` // index in Landscape.Habitats
	Flowers []Flower `json:"flowers"`
}

// Flower is a flower species on a flower patch.
type Flower struct {
	Name      string  `json:"name"`      // empty without a flower species
	Start     int     `json:"start"`     // first day in flower, day of the year
	Stop      int     `json:"stop"`      // last day in flower, day of the year
	NectarMax float64 `json:"nectarMax"` // in the morning of a day in flower [ml]
	PollenMax float64 `json:"pollenMax"` // [g]
}

// Habitat is a habitat type.
type Habitat struct {
	Name    string `json:"name"`
	Colour  string `json:"colour"` // #rrggbb
	Patches int    `json:"patches"`
}

// Day is the model at the end of a day.
type Day struct {
	Tick      int    `json:"tick"`
	Landscape int    `json:"landscape"`         // Landscape.Number
	Finished  bool   `json:"finished"`          // the last day of the run
	Error     string `json:"error,omitempty"`   // the day after this one failed
	Totals    Totals `json:"totals"`            // of the whole landscape
	Reduced   bool   `json:"reduced,omitempty"` // an old day of which only Totals is kept

	// Food is the nectar [ml] and pollen [g] left on the patches: one entry per flower that offers one of both, with
	// the number of the flower, the nectar and the pollen. The flowers are numbered from 0 through all
	// Landscape.Patches and their Patch.Flowers.
	Food     [][3]float64 `json:"food"`
	Colonies []Colony     `json:"colonies"`
	Badgers  [][2]float64 `json:"badgers"` // [m]
}

// Totals are the numbers of the whole landscape.
type Totals struct {
	Nectar          float64 `json:"nectar"` // left on the patches [l]
	Pollen          float64 `json:"pollen"` // left on the patches [kg]
	Hibernating     float64 `json:"hibernating"`
	Searching       float64 `json:"searching"`       // queens searching a nest site
	CuckooSearching float64 `json:"cuckooSearching"` // cuckoo bumblebee queens searching a host colony
	Colonies        float64 `json:"colonies"`
	Bees
	Energy      float64 `json:"energy"`      // stores of all colonies [kJ]
	PollenStore float64 `json:"pollenStore"` // [g]
	Trips       float64 `json:"trips"`       // foraging trips of the day
}

// Bees are the numbers of bees in colonies.
type Bees struct {
	Eggs    float64 `json:"eggs"`
	Larvae  float64 `json:"larvae"`
	Pupae   float64 `json:"pupae"`
	Workers float64 `json:"workers"`
	Males   float64 `json:"males"`
	Queens  float64 `json:"queens"`
	Cuckoos float64 `json:"cuckoos"` // cuckoo bumblebees, brood included, not in the other numbers
}

// Colony is a colony.
type Colony struct {
	ID          int     `json:"id"`
	X           float64 `json:"x"`           // [m]
	Y           float64 `json:"y"`           // [m]
	Species     string  `json:"species"`     // Species.Name
	CuckooQueen bool    `json:"cuckooQueen"` // an adult cuckoo bumblebee queen is in the nest
	Bees
	Energy      float64 `json:"energy"`      // store [kJ]
	IdealEnergy float64 `json:"idealEnergy"` // the store the colony aims at [kJ]
	Pollen      float64 `json:"pollen"`      // store [g]
	IdealPollen float64 `json:"idealPollen"` // [g]

	// the events in the life of the colony as ticks, 0 if not yet
	Founded          int `json:"founded"`
	FirstWorkers     int `json:"firstWorkers"`
	QueenProduction  int `json:"queenProduction"`  // the first eggs that become queens
	MaleEggs         int `json:"maleEggs"`         // the queen starts to lay male eggs
	CompetitionPoint int `json:"competitionPoint"` // the workers start to compete with the queen

	// Known holds the patches the bees of the colony know: index in Landscape.Patches, number of bees that know it for
	// nectar, number of bees that know it for pollen.
	Known [][3]float64 `json:"known"`
}
