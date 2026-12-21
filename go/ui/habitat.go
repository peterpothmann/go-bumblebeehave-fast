package ui

import "strings"

// habitatColours are the colours of the habitat types on the map, #rrggbb. The landscape files hold no colours. Yellow
// is left out, because the map shows flowers in yellow.
var habitatColours = map[string]string{
	"BirdBumble_mix":         "#6f86b5",
	"Crop_Cereals":           "#b59a6a",
	"Crop_Field_beans":       "#8a7a4f",
	"Crop_Maize":             "#9c8f45",
	"Crop_Oilseed_rape":      "#b07f3c",
	"Flower_margin":          "#b98ac0",
	"GameCover_Plot_57":      "#c08a5a",
	"Grass_improved":         "#8dbf8f",
	"Grass_margin":           "#a3b98a",
	"Grass_multispecies_ley": "#7fb59b",
	"Grassland":              "#a5c266",
	"Heath":                  "#a06a8a",
	"Hedgerow":               "#6f9a3c",
	"Improved":               "#8dbf8f",
	"Legume_3":               "#7f93c2",
	"Nectar_plot":            "#d08c6a",
	"Permanent_pasture":      "#98b56b",
	"Permanent_pasture_GS2":  "#86ab5c",
	"Rush_pasture":           "#7aa6a0",
	"Scrub":                  "#947aa5",
	"Traditional_orchard":    "#5f9a7a",
	"Wetland_mosaic":         "#5f93a8",
	"Wildflower":             "#c77f9e",
	"Woodland":               "#46805f",
	"Woodland_mixed":         "#3f7a6e",
}

// otherHabitatColour is the colour of a habitat type that is not in habitatColours.
const otherHabitatColour = "#9a9a94"

// habitatColour returns the colour of a habitat type.
func habitatColour(patchType string) string {
	if c, ok := habitatColours[patchType]; ok {
		return c
	}
	return otherHabitatColour
}

// prettyName turns an input file name like "Crop_Cereals" into "Crop Cereals".
func prettyName(s string) string {
	return strings.ReplaceAll(s, "_", " ")
}
