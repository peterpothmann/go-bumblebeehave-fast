package page

// Run is the run that the page shows. A model program implements it. Show calls it from one goroutine at a time and
// not after it has returned.
type Run interface {
	Landscape() Landscape
	State() State
	// Step simulates up to days days, fewer if the run ends before.
	Step(days int)
}

// Landscape is what the page shows of a landscape. It stays the same until the next crop rotation.
type Landscape struct {
	Number      int       `json:"number"`  // State.Landscape
	Program     string    `json:"program"` // the name of the model program
	Title       string    `json:"title"`   // the run, e.g. the name of the run file
	Bounds      Bounds    `json:"bounds"`
	Patches     []Patch   `json:"patches"` // large ones first
	Habitats    []Habitat `json:"habitats"`
	Species     []Species `json:"species"`     // the species that found colonies, by name
	BadgerRange float64   `json:"badgerRange"` // [m]
}

// Bounds is the part of the landscape the map shows [m].
type Bounds struct {
	MinX float64 `json:"minX"`
	MaxX float64 `json:"maxX"`
	MinY float64 `json:"minY"`
	MaxY float64 `json:"maxY"`
}

// Patch is a flower patch on the map.
type Patch struct {
	X      float64 `json:"x"`      // centre [m]
	Y      float64 `json:"y"`      // [m]
	Radius float64 `json:"radius"` // [m]
	Colour string  `json:"colour"` // habitat colour, #rrggbb
	Layers int     `json:"layers"` // number of flower species
}

// Habitat is a habitat type in the legend.
type Habitat struct {
	Name    string `json:"name"`
	Colour  string `json:"colour"` // #rrggbb
	Patches int    `json:"patches"`
}

// Species is a bee species with the colour of its colonies.
type Species struct {
	Name   string `json:"name"`
	Colour string `json:"colour"` // #rrggbb
}

// State is what the page shows of the model at the end of a day.
type State struct {
	Tick      int64  `json:"tick"`
	Day       int64  `json:"day"`       // day of the year, 1 to 365, 0 before the first day
	Year      int64  `json:"year"`      // from 1, 0 before the first day
	Landscape int    `json:"landscape"` // Landscape.Number
	Finished  bool   `json:"finished"`
	Error     string `json:"error,omitempty"` // a failed day

	InFlower []int        `json:"inFlower"` // flower species in flower, by the index in Landscape.Patches
	Colonies []Colony     `json:"colonies"`
	Badgers  [][2]float64 `json:"badgers"` // [m]
	Bees     BeeCounts    `json:"bees"`
}

// Colony is a colony on the map.
type Colony struct {
	X           float64 `json:"x"`           // [m]
	Y           float64 `json:"y"`           // [m]
	Founded     float64 `json:"founded"`     // tick of the foundation
	Species     string  `json:"species"`     // Species.Name
	Size        float64 `json:"size"`        // bees in the colony, brood included
	CuckooQueen bool    `json:"cuckooQueen"` // an adult cuckoo bumblebee queen is in the nest
}

// BeeCounts are the numbers of bees in the landscape.
type BeeCounts struct {
	Hibernating     float64 `json:"hibernating"`
	Searching       float64 `json:"searching"`
	CuckooSearching float64 `json:"cuckooSearching"`
	Cuckoos         float64 `json:"cuckoos"`
	Eggs            float64 `json:"eggs"`
	Larvae          float64 `json:"larvae"`
	Pupae           float64 `json:"pupae"`
	Workers         float64 `json:"workers"`
	Males           float64 `json:"males"`
	Queens          float64 `json:"queens"`
}
