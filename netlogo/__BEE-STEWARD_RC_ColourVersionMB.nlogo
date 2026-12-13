
extensions [ profiler csv ]

breed [ foodsources foodsource ]
breed [ colonies colony ]
breed [ bees bee ]
breed [ species oneSpecies ] ; to keep species specific parameters (such as life span, max eggs, handling times etc)
breed [ badgers badger ]
breed [ signs sign ]
breed [ storebars storebar ]
breed [ deadCols deadCol]    ; deadCols store the data of all dead colonies

; from BEESCOUT
breed [ patchStatistics patchStatistic ]

; new for BEESTEWARD:
breed [ buttons button ]
breed [ buttonLabels buttonLabel ]
breed [ brushSigns brushSign ]
breed [ habitats habitat ]

;..................................................................................

habitats-own
[
  flowerspecieslist
  habitatColourID
  colourRangeMin
  colourRangeMax
  habitatType
  habitatSwitchedOn?
]

;..................................................................................

bees-own
[
  activity ;"hibernate", "nestConstruction", "resting", "searching", "returningEmpty", "returningUnhappyN", "returningUnhappyP", "nectarForaging", "collectNectar", "bringingNectar", "expForagingN", "pollenForaging", "collectPollen", "bringingPollen", "expForagingP", "egglaying", "nursing"
  activityList
  adultAge
  allelesList    ; list with 1 (males) or 2 (females, dipl. males) alleles, if InbreedingEffects? true they refer to the sex alleles with diploid males dying as adults
  brood? ; true: brood, false: adult
  broodAge
  caste    ; "undefined", "queen", "worker", "male"
  colonyID
  cropvolume_myl
  cumulIncubationReceived_kJ
  cumulTimeEgg_d
  cumulTimeLarva_d
  cumulTimePupa_d
  currentFoodsource
  emergingDate  ; day of emergence from hibernation in ticks
  expectation_NectarTrip_s
  expectation_PollenTrip_s
  glossaLength_mm
  knownMasterpatchesNectarList ; lists the masterpatchID's of all nectar providing patches ('layergroups') sorted by the distance to the bee's colony
  knownMasterpatchesPollenList ; similar for pollen
  mated?
  mtDNA
  nectarLoadSquadron_kJ
  nectarsourceToGoTo
  number
  personalTime_s
  ploidy   ; 1: haploid male, 2: diploid female (or diploid male)
  pollenForager?
  pollenLoadSquadron_g
  pollenPellets_g
  pollensourceToGoTo
  speciesID
  speciesName
  spermathecaList
  stage    ; egg, larva, pupa, adult
  thEgglaying
  thForagingNectar
  thForagingPollen
  thNursing
  weight_mg
]

;..................................................................................


colonies-own ; colony and species specific variables  ; COPY ANY CHANGES TO DEADCOLS-OWN VARIABLES
[
  allAdultActiveQueens
  allAdultMales
  allAdultQueens
  allAdults
  allAdultWorkers
  allEggs
  allLarvae
  allPatchesInRangeList
  allPupae
  allSourcesInFlowerAndRangeList  ; all foodsources (including 'layers') within the foraging range that provide nectar a/o pollen, updated, whenever a foodsource has a start or a stop day
  broodDeathBadger
  broodDeathEndSeason
  broodDeathsCP
  broodDeathsEnergyStores
  broodDeathsNoAdults
  cohortBased?
  colonyAge
  colonyFoundationDay
  colonysize
  colonyWeight_mg
  competitionPointDate
  eggDeathsIncubation
  energyNeedToday_kJ
  energyStore_kJ
  eusocialPhaseDate   ; emergence of the the first worker (Duchateau & Velthuis 1988)
  idealEnergyStore_kJ
  idealPollenStore_g
  larvaDeathsIncubation
  larvaDeathsWeight
  larvaWorkerRatio
  masterpatchesInRangeList ; all masterpatches within foraging range, determined only once, when colony is created
  masterpatchesWithNectarlayersInFlowerAndRangeList ; all masterpatches within the foraging range where at least one layer provides nectar today (in principle, i.e. it might become depleted during a day); updated, whenever a foodsource has a start or a stop day
  masterpatchesWithPollenlayersInFlowerAndRangeList ; ditto for pollen
  nectarInFlowerAndRangeList
  pollenInFlowerAndRangeList
  pollenNeedLarvaeToday_g
  pollenStore_g
  pupaDeathsIncubation
  queenProduction?
  queenProductionDate  ; the first date when diploid larvae eggs were laid that can develop into queens
  queenright?
  speciesIDcolony
  speciesNameColony
  stimEgglaying
  stimNectarForaging
  stimNursing
  stimPollenForaging
  summedIncubationToday_kJ
  switchPointDate
  totalAdultsProduced
  totalEggsProduced
  totalLarvaeProduced
  totalMalesProduced
  totalPupaeProduced
  totalQueensProduced
  totalWorkersProduced
]


deadCols-own ; stores the data of all dead colonies - this should be an exact copy of "colonies-own" variables - except for the additional variable "colonyDeathDay"!
[
  colonyDeathDay ; this is the only deadCols-own variable that is not defined for colonies

  allAdultActiveQueens
  allAdultMales
  allAdultQueens
  allAdults
  allAdultWorkers
  allEggs
  allLarvae
  allPatchesInRangeList
  allPupae
  allSourcesInFlowerAndRangeList  ; all foodsources (including 'layers') within the foraging range that provide nectar a/o pollen, updated, whenever a foodsource has a start or a stop day
  broodDeathBadger
  broodDeathEndSeason
  broodDeathsCP
  broodDeathsEnergyStores
  broodDeathsNoAdults
  cohortBased?
  colonyAge
  colonyFoundationDay
  colonysize
  colonyWeight_mg
  competitionPointDate
  eggDeathsIncubation
  energyNeedToday_kJ
  energyStore_kJ
  eusocialPhaseDate   ; emergence of the the first worker (Duchateau & Velthuis 1988)
  idealEnergyStore_kJ
  idealPollenStore_g
  larvaDeathsIncubation
  larvaDeathsWeight
  larvaWorkerRatio
  masterpatchesInRangeList ; all masterpatches within foraging range, determined only once, when colony is created
  masterpatchesWithNectarlayersInFlowerAndRangeList ; all masterpatches within the foraging range where at least one layer provides nectar today (in principle, i.e. it might become depleted during a day); updated, whenever a foodsource has a start or a stop day
  masterpatchesWithPollenlayersInFlowerAndRangeList ; ditto for pollen
  nectarInFlowerAndRangeList
  pollenInFlowerAndRangeList
  pollenNeedLarvaeToday_g
  pollenStore_g
  pupaDeathsIncubation
  queenProduction?
  queenProductionDate  ; the first date when diploid larvae eggs were laid that can develop into queens
  queenright?
  speciesIDcolony
  stimEgglaying
  stimNectarForaging
  stimNursing
  stimPollenForaging
  summedIncubationToday_kJ
  switchPointDate
  totalAdultsProduced
  totalEggsProduced
  totalLarvaeProduced
  totalMalesProduced   ; renamed from allMalesProduced
  totalPupaeProduced
  totalQueensProduced  ; renamed from allQueensProduced
  totalWorkersProduced
]

;..................................................................................

species-own
[
  batchsize
  chanceFindNest       ;chance of queen finding a nest site per day
  dev_larvalAge_QueenDetermination_d  ; day of larval development when female bee either develops into worker or queen (i.e. now independent of age of hatching from the egg!)
  dev_Q_DeterminationWeight_mg
  devAge_Q_EmergingMax_d
  devAge_Q_EmergingMin_d
  devAge_Q_PupationMax_d
  devAge_Q_PupationMin_d
  devAgeEmergingMax_d
  devAgeEmergingMin_d
  devAgeHatchingMax_d
  devAgeHatchingMin_d
  devAgePupationMax_d
  devAgePupationMin_d
  devIncubation_Q_EmergingTH_kJ
  devIncubation_Q_PupationTH_kJ
  devIncubationEmergingTH_kJ
  devIncubationHatchingTH_kJ
  devIncubationPupationTH_kJ
  devQuotaIncubationToday_kJ
  devWeight_Q_PupationMax_mg
  devWeight_Q_PupationMin_mg
  devWeightEgg_mg
  devWeightPupationMax_mg
  devWeightPupationMin_mg
  emergingDay_mean
  emergingDay_sd
  flightCosts_kJ/m/mg
  flightVelocity_m/s
  growthFactor
  maxLifespanWorkers
  minPollenStore_g
  minToMaxFactor
  name
  nestHabitatsList
  nestSiteArea
  nestsiteFoodsourceList       ; list of foodSources suitable for species nest sites
  pollenToBodymassFactor
  proboscis_max_mm
  proboscis_min_mm
  searchLength_m
  seasonStop
  specMax_cropVolume_myl   ; species maximum size of crop (regardless of weight)
  specMax_pollenPellets_g  ; species maximum size of pellets (regardless of weight)
  timeUnloading
]

;..................................................................................


foodsources-own
[
  area_sqm
  colorMemo
  corollaDepth_mm ; (average) length of the corolla tubes
  cumulNectarVisits
  cumulPollenVisits
  flowerSpecies_relativeAbundanceList
  flowerSpeciesList
  id_Beescout
  interFlowerTime_s
  layersInPatchList ; lists who of all foodsources what belong to the same flower patch ('layergroup'), saved for masterpatches only
  masterpatch?   ; boolean, true for first layer in a 'layergroup'
  masterpatchID  ; the ID of the masterpatch of this layers' 'layergroup'
  nectar_myl
  nectarConcentration_mol/l
  nectarFlowerVolume_myl
  nectarMax_myl
  patchInfo ; short string with additional information for the user
  patchType
  pollen_g
  pollenMax_g
  proteinPollenProp
  radius_m
  startDay  ; first day of flowering period
  stopDay   ; first day AFTER the flowering period
  farmland?
  stewardshipSpeciesList
  perimeter_m ; no longer used as lenght of margin is now defined manually
  occurrence ; e.g. "Patch" "Margin" etc. (as defined in global variable CSS_OptionsList, see Parameters.csv
  cso_area_m2
]


;..................................................................................

patches-own
[
  nColonies
  nMalesProduced
  nQueensProduced
  pcolorSave

  ; former BEESCOUT variables:
  flowerPatchID
  firstPatchOfFlowerpatch
  mapDisplay
  originalColor
  patchColor
  habitatTypePatch
  satelliteColor
  visits

]

;..................................................................................

storebars-own
[
  maxSize
  store
  storeColonyID
]

;..................................................................................

patchStatistics-own   ; former BEESCOUT variables
[
  areaPx
  areaSqm
  patchType
  flowerSpeciesList
  patchInfo
  perimeter_m
]

;..................................................................................

buttons-own
[
  myLabel
  myCommand
  on?
  exitButton?
  headerButton?
]

;..................................................................................

globals
[
   ;; GLOBAL PARAMETERS DEFINED ON INTERFACE
     ;;;    GenericPlot1  "Number  of  colonies  for  different  species"
     ;;;    Panel  "Maps  and  Settings"
     ;;;    Period  "till  31st  December"

   ;;   HIDDEN BEHIND "Output" WINDOW:
     ;;;    BrushSize
     ;;;    BS_Scaling_m/NLpatches
     ;;;    CircularBrush?
     ;;;    GIS_ncols
     ;;;    GIS_NoDataValue
     ;;;    GIS_nrows
     ;;;    GIS_xllcorner
     ;;;    GIS_yllcorner
     ;;;    MyFarmlandPatches
     ;;;    MyMap
     ;;;    MyParametersFile
     ;;;    MySavedMap1
     ;;;    MySavedMap2
     ;;;    MySavedMap3
     ;;;    MySavedMap4
     ;;;    MySavedMap5
     ;;;    MySavedMap6
     ;;;    ProjectsOwnParameterFile?
     ;;;    RAND_SEED
     ;;;    Scaling_NLpatches/m
     ;;;    StewardshipOption

   AbundanceBoost
   ActiveBee
   ActiveBeesSortedList
   AllParametersList
   AssertionMessage   ; allow message to be recorded out by RNetLogo
   AssertionViolated
   BackgroundColor
   Backgroundcolour
   BackgroundImage

   BehaviourSpaceParameters  ; only defined in BehaviorSpace!
   BehavSpaceParameterValuesList
   BehavSpaceCurrentValue
   Black_TH
   BorderColor
   BottomBorder
   BrushArea_ha
   BS_ScaleDistance_m
   Button1Monitor
   Button2Monitor
   Button3Monitor
   Button4Monitor
   Button5Monitor
   Button6Monitor
   Button7Monitor
   CallItaDay_s
   ChosenPatchtypeVariable
   CohortSymbolSize
   COLONIES_IBM
   ColonyDeathsEndSeason     ; count of colonies removed due to the season ending
   ColonyDeathsNoBees        ; count of colonies removed due to no adult bees
   ColonyDensity_km2
   ColonySymbolSize
   ColorIBM
   ColourCodeList
   CropRotationList
   CropRotationListAsString ; to save CropRotationList in Parameter file - which is not straightforward, as quotation marks are lost!
   CSS_OptionsList
   CSS_TotalAreaAll_ha
   CSS_TotalAreaMargin_ha
   CSS_TotalAreaPlot_ha
   CSS_TotalAreaLegume_ha
   CumulVisitsOnlyLastYear?
   DailyForagingPeriod_s
   DailySwitchProbability
   Date
   Day
   Daytime_s
   EnergyFactorOnFlower
   EnergyHoney_kJ/ml
   EnergyRequiredForPollenAssimilation_kJ_per_g
   EnergySucrose_kJ/mymol
   FlowerspeciesFile
   FlowerSpeciesList_AllCSOsList ; *MB RC* (replaces FlowerSpeciesList_Legume etc.)
   FoodSourceLimit
   FoodsourcesInFlowerUpdate?  ; true on days when at least 1 foodsource starts or stops flowering
   FoodsourceSymbolSizeFactor
   ForagingFileList
   ForagingMortalityFactor
   ForagingMortalityModel
   ForagingRangeMax_m
   Gap_s
   GenericInputNumber

   ;GenericPlot2
   ;GenericPlot3
   ;GenericPlot4
   ;GenericPlot5

   GenericRunCommandValue
   GetUpTime_s ; beginning of the working day
   Gridsize
   HabitatDataCSV
   HabitatsFile  ;  HabitatsInput RENAMED
   FoodsourcesFile  ; INPUT_FILE RENAMED
   InspectTurtle
   KeepDeadColonies?
   Lambda_detectProb
   LarvaWorkerRatioTH
   ;MapAreaIncluded ; out command 021122 to test out a way to run this in BehaviorSpace
   MasterSizeFactor
   MaxForagingRange_m
   MaxHibernatingQueens
   MaxLifespanMales
   MaxPatchRadius_m
   MeanAdultWeight_mg
   MeanQueenWeight_mg
   MeanWorkerWeight_mg
   MergeHedges?
   MetabolicRateFlight_W/kg
   MinFoodSourceSymbolSize
   MinSizeFoodSources?
   MortalityAdultsBackground_daily
   MortalityForager_per_s
   MyValue
   N_Badgers
   N_ForeignAlleles
   N_Psithyrus
   NectarAvailableTotalToday_l
   NestSearchTime_h
   NotSetHigh   ; auxiliary variable with extremely high value
   NotSetLow    ; auxiliary variable with extremely low (i.e. negative) value
   Npatches
   OutputWordResult
   PatchColoursList

   Patchtype_CSOsList

   PollenAvailableTotalToday_kg
   QueenDestinedEggsBeforeSP_d
   QueensProducingColoniesList
   QueenSymbolsize
   RemoveEmptyFoodSources?
   Repetitions
   RightBorder
   SatelliteFile
   SelectedFieldsList
   SetColour
   SexLocus?
   ShowCohorts?
   ShowDeadCols?
   ShowFoodsources?
   ShowGrid?
   ShowInspectedColony?
   ShowMasterpatchesOnly?
   ShowNests?
   ShowPlots?
   ShowQueens?
   ShowSearchingQueens?
   ShowWeather?
   BeespeciesFile ;  SpeciesFilename RENAMED
   SpeciesList
   StepWidth ; for drawing colony cohorts
   StopExtinct?
   Sunrise_s
   SwitchOn
   TextMap
   TopBorder
   TotalActiveBees
   TotalAdultMales
   TotalAdultMalesEverProduced
   TotalAdultQueens
   TotalAdultQueensEverProduced
   TotalAdults
   TotalAdultsEverProduced
   TotalAdultWorkers
   TotalBeeAgents
   TotalBeesEverDied
   TotalBeesEverProduced
   TotalColonies
   TotalColoniesEverProduced ; number of colonies formed during a model run
   TotalEggs
   TotalFoodSources
   TotalForagingTripsToday
   TotalHibernatingQueens
   TotalHibernatingQueensEverRemoved
   TotalIBMColonies
   TotalLarvae
   TotalMales
   TotalMapArea_km2
   TotalMatedQueens
   TotalPupae
   TotalQueens
   ;;TotalTrips
   TotalUnmatedQueens
   UnlimitedMales?
   UserHabitatSelected
   Weather
   White_TH
   WinterMortality?

   BeeSpeciesInitialQueensList
   BeeSpeciesInitialQueensListAsString
   Report_name
   BeeSpeciesDefinedList
   InitialQueensModifierBehaviorSpace
   PopulationSizeDay365List
   Survived?
   TimeToExtinction

   AllCSOList ; *MB RC*
]

; ===============================================================================

; *******************************************************************************

; ===============================================================================
; [PAR] ParametersProc
; Called by: SetupWithoutClearingProc [INIT-05]
; Context:   observer
; Purpose:   sets all global parameters that are NOT in the parameter file. Runs AFTER ReadAllParametersProc.
; Translate: yes (constants as default parameters), except display-only values and the check loop [PAR-09]
; ===============================================================================
to ParametersProc
  ; this procedure sets the GLOBAL parameters of the model
  ; [PAR-01] list of simulated bee species and their initial number of queens, from BeeSpeciesInitialQueensListAsString
  QueensInitialProc

  ; [PAR-02] reset the assertion flag (see [GO-01])
  set AssertionViolated false
  ; [PAR-03] hard-coded constants. They cannot be changed via files.
  ;          Display only, not translated: CohortSymbolSize, ColonySymbolsize, ColorIBM, FoodsourceSymbolSizeFactor,
  ;          MinFoodSourceSymbolSize, QueenSymbolSize, StepWidth (and BackgroundColor in [PAR-05])
  ;          NOTE: ForagingRangeMax_m (758 m) is the foraging range used by the model. MaxForagingRange_m from the
  ;          parameter file is never read.
  set CallItaDay_s 24 * 3600 ; [s]
  set CohortSymbolSize 0.75 * MasterSizeFactor
  set ColonySymbolsize 9 * MasterSizeFactor
  set ColorIBM 24 ; (24 = dark orange)
  set DailySwitchProbability 0.13  ; derived from Duchateau & Velthuis 1988 (50% of the (early switching) colonies switch within ca. 2*2.4d, i.e. 13% per day)
  set EnergyFactorOnFlower 0.3 ; for honeybees: Kacelnik et al 1986 (BES:19): 0.3 (rough estimation, based on Nunez 1982)
  set EnergyHoney_kJ/ml  22.67      ; 22.67 [kJ/ml] ; from B. vosnesenskii, Allen et al 1978 (J KANSAS ENTOMOLOGICAL SOCIETY; 51(3), 1978, pp. 329-342): Tab.2:
                                    ; 195ml honey contains 260g sugar; Energy Sucrose ca. 17 kJ/g; 260g * 17kJ/g = 4420 kJ energy stored in honey
                                    ; 4420kJ / 195ml = 22.67 kJ/ml (or 1 kJ = 0.04412 ml)
  set EnergyRequiredForPollenAssimilation_kJ_per_g 6.2 ;; Hrassnig, Crailsheim 2005 (honeybee larvae): consumes ca. 156.25 mg pollen (125-187.5 mg, Tab 1.) and 59.4 mg carbohydrates (Tab. 1, from Rortais et al 2005).
                                                       ;; Energy carbohydrates ca. 16.3 kJ/g (3.89kcal/g * 4.19 = 16.3 kJ/g (http://ndb.nal.usda.gov)),
                                                       ;; hence: energy from carbohydrates = 59.4mg * 16.3 kJ/g = 968.22 kJ to assimilate 156.25 mg pollen or 6.1966 kJ for 1 mg pollen
  set EnergySucrose_kJ/mymol 0.00582       ; 0.00582 [kJ/micromol]   342.3 g/mol     from BEEHAVE
  set FoodsourcesInFlowerUpdate? false
  set FoodsourceSymbolSizeFactor 1.5 * MasterSizeFactor
  set ForagingRangeMax_m 758  ; 758m: Knight et al. 2005 ; 1500m: Osborne et al. 2008,
  set GetUpTime_s 1 ; 1 (i.e: 0:00:01 AM)
  set LarvaWorkerRatioTH 3 ; Duchateau & Velthuis 1988
  set MaxLifespanMales 30  ; 30d of aldult age; Duchateau & Marien 1995 Ins. Soc. 42:255-266 (1995): 30.48+-10.23; however: bees were kept in flight-cages hence most likely overestimating life span
  set MetabolicRateFlight_W/kg 488.6 ; Wolf et al. 1999 (Tab. 1, Open air: 488.6+-226.7 W/kg)
  set MinFoodSourceSymbolSize 2.5 * MasterSizeFactor
  ; [PAR-04] foraging mortality per second, chosen by ForagingMortalityModel (parameter file).
  ;          Any other value leaves MortalityForager_per_s at 0 (value after clear-all).
  if ForagingMortalityModel = "high" [ set MortalityForager_per_s 1.0E-05 ] ;  (BEEHAVE VALUE: 0.00001, from Visscher&Dukas 1997 (Mort 0.036 per hour foraging)
  if ForagingMortalityModel = "intermediate" [ set MortalityForager_per_s 2.14E-06 ] ;  (Schmid-Hempel & Heeb 1991: mortality (B. lucorum) 30-40% per week (=>35%), survival rate per week: 0.65
     ; assuming 8hrs foraging per day: 7 * 8 * 3600 = 201600 seconds, survival rate/s = 0.65^(1/201600) => mortality rate/s 2.14E-06
  if ForagingMortalityModel = "low" [ set MortalityForager_per_s 2.75E-07 ] ;  Stelzer et al. 2010 (B. terrestris) (doi:10.1111/j.1469-7998.2010.00709.x), Tab. 1 (from mean of loss rate %/h)
  ; [PAR-03] continued: hard-coded constants
  set MortalityAdultsBackground_daily 0 ; Plowright & Jay 1968: negligible adult mortality in captive colonies (B. ternarius)
  set N_ForeignAlleles 24 ; (24) "The number of sex alleles in this population is estimated to be at least 24" Duchateau et al. 1994 Entomol. exp. appl. 71: 263-269, 1994.
  set NestSearchTime_h 6
  set NotSetHigh 999999999999999
  set NotSetLow -1 * NotSetHigh
  set QueenDestinedEggsBeforeSP_d 5 ; First queen destined egg is laid ca. 5d before SP  (Duchateau & Velthuis 1988 , Fig. 4: Queen destined eggs laid 5d before SP (or later))
  set QueensProducingColoniesList []
  set QueenSymbolSize 2 * MasterSizeFactor
  set StepWidth 0.5 * MasterSizeFactor
  set Sunrise_s 8 * 3600  ; 8 * 3600 = 8:00 a.m.

  ;; NEW FOR Bee-Steward:
  ; [PAR-05] name of the foodsources input file, derived from the map name: "X.png" -> "X_Foodsources.txt"
  set FoodsourcesFile (word remove ".png" MyMap "_Foodsources.txt")
  set BackgroundColor 5
  set SelectedFieldsList []
  ; [PAR-06] stewardship option names (e.g. "Margin", "Plot", "Legume") from the HabitatsFile, needed by CreateLayersProc
  set CSS_OptionsList AllCSOListREP                  ; *MB RC*

  ; [PAR-07] crop rotation: map names separated by blanks. The default "" gives [""] (length 1), i.e. no crop rotation
  set CropRotationList ListFromStringREP CropRotationListAsString

  ; [PAR-08] output variables
  set PopulationSizeDay365List [] ; for output, list is populated on each 1st Jan (starting at ticks = 1) in UpdateSeasonalEventsProc
  set Survived? 1
  ;clear-output
  ; [PAR-09] check only, not translated: evaluates every parameter name from the parameter file once.
  ;          A name that is not a global variable causes a runtime error here.
  foreach AllParametersList
  [
    let command (word "set GenericRunCommandValue " ?)
    run command
  ]
end

; *******************************************************************************

; ===============================================================================
; [QINI] QueensInitialProc
; Called by: ParametersProc [PAR-01]
; Context:   observer
; Purpose:   parses BeeSpeciesInitialQueensListAsString (e.g. "B_terrestris 500") into
;            BeeSpeciesInitialQueensList [["B_terrestris" 500]] and SpeciesList ["B_terrestris"]
; Translate: yes
; ===============================================================================
to QueensInitialProc
  ; Bees species (e.g. B_terrestris) are no longer global variables defined by GUI Input. Instead, the initial number of queens for
  ; each species is defined in the variable BeeSpeciesInitialQueensListAsString, read in from the parameter file
  ; This procedure uses the information in the string variable BeeSpeciesInitialQueensListAsString to create the list BeeSpeciesInitialQueensList
  ;; BeeSpeciesInitialQueensListAsString: e.g. "B_terrestris 517 O_rufa 100"

  set SpeciesList []
  set BeeSpeciesInitialQueensList []
  ; [QINI-01] split the string at blanks (see ListFromStringREP)
  let beeSpeciesInitialQueensList_preliminary ListFromStringREP BeeSpeciesInitialQueensListAsString  ; format of prelim. list e.g. ["B_hortorum" "100" "B_terrestris" "500"]  - whereas the format in the end should look like [["B_hortorum" 100] ["B_terrestris" 500]]
  ; [QINI-02] items alternate: species name, number of queens. Pairs are built in order.
  ;           The number is parsed with read-from-string. A trailing name without number is dropped.
  let newSpecies true ; keeps track whether the next item is a species name or a number
  let nextEntry []
  foreach beeSpeciesInitialQueensList_preliminary ;; e.g. e.g. ["B_hortorum" "100" "B_terrestris" "500"]
  [
    ifelse newSpecies = true  ; i.e. ? = e.g. "B_hortorum"
     [
       set nextEntry lput ? nextEntry ;; => ["B_hortorum"]
       set newSpecies false
     ]
     [ ;; ELSE ; i.e. ? = e.g. "100"
       set nextEntry lput read-from-string ? nextEntry ;; => ["B_hortorum" 100] (read-from-string to remove the quotation marks)
       set BeeSpeciesInitialQueensList lput nextEntry BeeSpeciesInitialQueensList
       set newSpecies true
       set nextEntry []
     ]
  ]
  ; [QINI-03] SpeciesList: species names only, same order. CreateSpeciesProc compares them case-sensitively.
  foreach BeeSpeciesInitialQueensList  ; e.g. [["B_hortorum" 100] ["B_terrestris" 500]]
    [ set SpeciesList lput item 0 ? SpeciesList ]
end

; *******************************************************************************

; ===============================================================================
; [NHAB] NestHabitatsListREP
; Called by: CreateSpeciesProc [SPEC-04]
; Context:   oneSpecies (runs inside create-Species)
; Purpose:   expands entries ending with "*" in a species' nestHabitatsList to all habitat types on the map
;            that contain this text, e.g. "Grassland*" -> "Grassland_neutral1", "Grassland_neutral2", ...
; Translate: yes
; ===============================================================================
; *MB RC* NEW REPORTER PROCEDURE
to-report NestHabitatsListREP [myNestHabitatsList]
; replaces some generic entries (marked with *) of nestHabitatsList by specific habitat types
; e.g. Grassland_neutral* by e.g. Grassland_neutral1, Grassland_neutral2 and Grassland_neutral3
; this is to keep the BumbleSpecies input file shorter

;let allHabitatsList ["Grassland_neutral1" "Grassland_neutral2" "Grassland_neutral3"]

; [NHAB-01] all habitat types (patchType) of the masterpatches on the map, each once, in the random order of ask.
;           ORDER: irrelevant because nestHabitatsList is only used with member? (CreateSpeciesProc, CropRotationProc).
let allHabitatsList [] ; will contain all habitat types actually present on the map
ask foodsources with [masterpatch? = true] ; only materpatches need to be addressed
[
 if member? patchType allHabitatsList = false ; if their habitat type is not yet on the list..
 [ set allHabitatsList lput patchType allHabitatsList ]  ; .. it is added now
]
;type "allHabitatsList: " show allHabitatsList


let resultList [] ; this list will finally be reported
;type "myNestHabitatsList: " print myNestHabitatsList

; [NHAB-02] entry with "*": the last character is removed, then every habitat type on the map that CONTAINS the rest
;           (substring, case-sensitive) is added, e.g. "Grassland*" also matches "Improved_Grassland".
;           A "*" anywhere else than at the end causes an assertion.
;           Entry without "*": copied as it is, also if this habitat type does not exist on the map.
;           Duplicates are possible (no remove-duplicates), irrelevant for member?.
foreach myNestHabitatsList ; goes through all suitable nesting habitat of the current BB species
[
  ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
  ifelse member? "*" ? ; if "*" is present, this general habitat type will be replaced by similar, more specific habitat types
  [
    let generalHabitatType but-last ? ; the * should be at the end and is removed here, otherwise...
    if member? "*" generalHabitatType [ AssertionProc "Wrong format of nesting habitat in BB species input file!" ]
    ;type "generalHabitatType: " show generalHabitatType
    foreach allHabitatsList ; goes through all habitats present on the map
    [
      if member? generalHabitatType ? [ set resultList lput ? resultList ] ; if specific, suitable nesting habitat is present, its added to te resultList
    ]
  ]
  [ ; ELSE (i.e. without "*")
    set resultList lput ? resultList
  ]
]
;type "resultList: " show resultList
report resultList ; the final list of all suitable nesting habitats is reported

end

; *******************************************************************************

; ===============================================================================
; [SPEC] CreateSpeciesProc
; Called by: SetupWithoutClearingProc [INIT-07]. CropRotationProc repeats the nest-site part [SPEC-06].
; Context:   observer
; Purpose:   creates one oneSpecies agent per simulated species with the parameters from the BeespeciesFile,
;            derived development values and the list of nest-site foodsources.
;            Runs after CreateFoodsourcesProc, because the nest sites are foodsources.
; Translate: yes
; ===============================================================================
to CreateSpeciesProc
 ; [SPEC-01] read the species table. BeeSpeciesDefinedList collects column 1 of all rows (header removed at the end).
 ;           It is only read by the GUI (ButtonInitialQueensProc), not translated.
 let speciesDataCSV csv:from-file BeespeciesFile ; a csv input file is loaded and saved
 let header item 0 speciesDataCSV  ; first line of the input file is the header
 set BeeSpeciesDefinedList []
 foreach speciesDataCSV ; goes through all lines in ordered way
  [
    ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
    set BeeSpeciesDefinedList lput item 0 ? BeeSpeciesDefinedList
    ; [SPEC-02] one species per file row whose first column ("species") is in SpeciesList (case-sensitive).
    ;           Species are created in FILE order, not in the order of BeeSpeciesInitialQueensList, so their who
    ;           numbers follow the file. A row listed twice in the file creates the species twice. A name in
    ;           SpeciesList that is missing in the file creates no species (CreateInitialQueensProc then fails).
    if member? item 0 ? SpeciesList ; if the species (i.e.first entry) of the current row is member of the SpeciesList (i.e. the list with those bee species added to the simulation, which was created in ParametersProc)
    [
      create-Species 1
      [
        ; [SPEC-03] copy the columns by header name. Column "dailyNestSiteChance" goes to chanceFindNest.
        ;           NOTE: emergingDay_sd is ROUNDED (default file: 14.5 -> 15, 20.5 -> 21, 30.5 -> 31).
        ;           flightCosts_kJ/m/mg is derived from the constant MetabolicRateFlight_W/kg [PAR-03].
        set name item (position "name" header) ?  ; checks in which column of the input data the species are listed and uses the value of the current row
        set maxLifespanWorkers item (position  "maxLifespanWorkers" header) ?
        set emergingDay_mean item (position "emergingDay_mean" header) ?
        set emergingDay_sd round (item (position "emergingDay_sd" header) ?)
        set batchsize item (position "batchsize" header) ?
        set flightVelocity_m/s item (position "flightVelocity_m/s" header) ?
        set flightCosts_kJ/m/mg MetabolicRateFlight_W/kg / flightVelocity_m/s / (1000 * 1000 * 1000)  ; W/kg = J/s/kg; div. by speed => J/m/kg i.e. 0.001kJ/s/(1000000*mg)
        set searchLength_m item (position "searchLength_m" header) ?
        set seasonStop item (position "seasonStop" header) ?
        set timeUnloading item (position "timeUnloading" header) ?
        set specMax_cropVolume_myl item (position "specMax_cropVolume_myl" header) ?
        set specMax_pollenPellets_g item (position "specMax_pollenPellets_g" header) ?
        ; [SPEC-04] nest habitats: list literal from the file, e.g. ["Grassland*" "Garden"], expanded by NestHabitatsListREP
        set nestHabitatsList []
        set nestHabitatsList read-from-string item (position "nestHabitatsList" header) ?
        set nestHabitatsList NestHabitatsListREP nestHabitatsList ; *MB RC* (new: auto-completion of nest habitats list)
        set minToMaxFactor item (position "minToMaxFactor" header) ?
        set devAgeHatchingMin_d item (position "devAgeHatchingMin_d" header) ?
        set devAgePupationMin_d item (position "devAgePupationMin_d" header) ?
        set devAgeEmergingMin_d item (position "devAgeEmergingMin_d" header) ?
        set devWeightEgg_mg item (position "devWeightEgg_mg" header) ?
        set devWeightPupationMin_mg item (position "devWeightPupationMin_mg" header) ?
        set devWeightPupationMax_mg item (position "devWeightPupationMax_mg" header) ?
        set pollenToBodymassFactor item (position "pollenToBodymassFactor" header) ?
        set dev_Q_DeterminationWeight_mg item (position "dev_Q_DeterminationWeight_mg" header) ?
        set devAge_Q_PupationMin_d item (position "devAge_Q_PupationMin_d" header) ?
        set devWeight_Q_PupationMin_mg item (position "devWeight_Q_PupationMin_mg" header) ?
        set devWeight_Q_PupationMax_mg item (position "devWeight_Q_PupationMax_mg" header) ?
        set devAge_Q_EmergingMin_d item (position "devAge_Q_EmergingMin_d" header) ?
        set growthFactor item (position "growthFactor" header) ?
        set proboscis_min_mm item (position "proboscis_min_mm" header) ?
        set proboscis_max_mm item (position "proboscis_max_mm" header) ?
        set chanceFindNest   item (position "dailyNestSiteChance" header) ?  ;dailychance for queen finding nest site
        ; [SPEC-05] derived development values (incubation quota, maximum ages, incubation thresholds).
        ;           dev_larvalAge_QueenDetermination_d is a constant (3 d), not from the file.
        set devQuotaIncubationToday_kJ 10 / (1.5 * batchsize)   ; 10 kJ: Silvola 1984: Queen (B. terrestris) spends ca. 10kJ/day for incubation; during this time it incubates about 1.5 batches of brood
        set devAgeHatchingMax_d devAgeHatchingMin_d * minToMaxFactor
        set devAgePupationMax_d devAgePupationMin_d * minToMaxFactor - devAgeHatchingMin_d
        set devAgeEmergingMax_d devAgeEmergingMin_d * minToMaxFactor -  devAgePupationMin_d
        set devIncubationHatchingTH_kJ devQuotaIncubationToday_kJ * devAgeHatchingMin_d
        set devIncubationPupationTH_kJ devQuotaIncubationToday_kJ * devAgePupationMin_d
        set devIncubationEmergingTH_kJ devQuotaIncubationToday_kJ * devAgeEmergingMin_d
        set dev_larvalAge_QueenDetermination_d   3    ; (3d) (Roeseler 1970 Z. Naturforsdi. 25 b, 543— 548: within the first 3.5 days of larval development
        set devAge_Q_PupationMax_d devAge_Q_PupationMin_d * minToMaxFactor - devAgeHatchingMin_d
        set devAge_Q_EmergingMax_d devAge_Q_EmergingMin_d * minToMaxFactor - devAge_Q_PupationMin_d
        set devIncubation_Q_PupationTH_kJ devQuotaIncubationToday_kJ * devAge_Q_PupationMin_d
        set devIncubation_Q_EmergingTH_kJ devQuotaIncubationToday_kJ * devAge_Q_EmergingMin_d ; * Incubation_Q_Factor

       ; [SPEC-06] nest sites: all MASTERPATCHES whose patchType is in nestHabitatsList (exact match, case-sensitive).       ;           nestsiteFoodsourceList is an agentset: fixed after setup, NetLogo drops dead agents from it.
       ;           nestSiteArea: sum of their areas (a masterpatch has the area of the whole flower patch).
       ;           ORDER: irrelevant, agentset and sum.
       ;Create list of foodSources as nest sites and calculate their total area    ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
        set nestsiteFoodsourceList    FoodSources with [ (member? patchtype [nestHabitatsList] of myself) AND masterPatch? ]
        set nestSiteArea sum [area_sqm] of nestsiteFoodsourceList
       ; [SPEC-07] minimum pollen store before egg laying: 50 % of the pollen for one batch
       ; queen may start egg lying once 50% of pollen needed to raise 1 batch of eggs is stored:
        set minPollenStore_g 0.5 * 0.001 * devWeightPupationMin_mg * batchsize / pollenToBodymassFactor
       ; [SPEC-08] message only: no nest sites for this species (Psithyrus needs none, it takes over host colonies)
        if count nestsiteFoodsourceList = 0 and name != "Psithyrus"
         [output-print (word name " has no suitable nesting foodsources. No colonies will form")]
      ]
    ]
  ]
  set BeeSpeciesDefinedList but-first BeeSpeciesDefinedList ; first entry was the header ("species")
end

; *******************************************************************************

; ===============================================================================
; [NSFS] NestSiteFoodSourceREP
; Called by: NestSitesSearchingProc [NEST-02]
; Context:   bee (a queen)
; Purpose:   chooses one nest-site foodsource of the queen's species at random, weighted by its area:
;            probability = area_sqm / nestSiteArea [SPEC-06].
;            Candidates: all nest sites of the whole landscape. The position of the queen plays no role.
;            The circle of the foodsource only decides where within it the nest is placed [NEST-03].
; Translate: yes
; ===============================================================================
; Reporter to find foodSource for queens that have found a nest site.
to-report NestSiteFoodSourceREP [ memoSpecies ]
  ; [NSFS-01] the nest sites in random order (sort by who, then shuffle; the sort has no effect).
  ;           Then the first foodsource at which the summed area proportions exceed p = random-float 1.
  ;           ORDER: irrelevant for the distribution, the choice is area-weighted in any order.
  ;           NOTE: floating point sums may stay slightly below 1. If p is larger than the full sum, the loop runs
  ;           past the end of the list and NetLogo stops with a runtime error (finding 27, see
  ;           trans/netlogo-findings.md#finding-27). Should be extremely rare, though.
  ;           SIMPLIFY: sort and shuffle are not needed for an area-weighted choice.
  let chosenFoodSource  nobody
  let foodSourceList    shuffle sort [nestsiteFoodsourceList] of memoSpecies  ; Randomise order of species-suitable foodSources (actually not necessary!)
  let foodSourceArea    [nestSiteArea] of memoSpecies                 ; total area of species-suitable foodSources
  let p                 random-float 1
  let probsSummedUp     0
  let foodCounter       0
  let fsFound?          FALSE
  while [not fsFound?] ; go through all food sources in the list
  [
   let probs          [area_sqm / foodSourceArea] of (item foodCounter foodSourceList)
   set probsSummedUp  probs + probsSummedUp

   if probsSummedUp > p
   [
     set chosenFoodSource  (item foodCounter foodSourceList)
     set fsFound?          TRUE
   ]
   set foodCounter foodCounter + 1
  ]
  report chosenFoodSource
end

; *******************************************************************************

; ===============================================================================
; [NEST] NestSitesSearchingProc
; Called by: EmergenceNewQueensProc [EMER-04], for queens of social species without a colony
; Context:   bee (a queen)
; Purpose:   once per day, a queen finds a nest site with probability chanceFindNest (default 0.2). Otherwise she
;            may die during the search.
; Translate: yes
; ===============================================================================
to NestSitesSearchingProc
  let memoX 0
  let memoY 0
  let memoSpecies    oneSpecies speciesID
  let nestSiteFound  false
  let memoFoodSource nobody
  let dailyChance    [chanceFindNest] of memoSpecies  ; chance is species-own variable
  ; [NEST-01] nest site found today if random-float 1 <= chanceFindNest
  ; Decide if queen finds a nest today
  if random-float 1 <= dailyChance
  [
    ; [NEST-02] area-weighted choice of a nest-site foodsource [NSFS]
    ; Find FoodSource for colony
    set memoFoodSource NestSiteFoodSourceREP memoSpecies
    ; [NEST-03] the nest is placed at the CENTRE of a random patch whose centre lies within the circle of the
    ;           foodsource (distance < radius_m * Scaling_NLpatches/m), not at the foodsource itself. So the
    ;           rounding of .5 coordinates plays no role here (correction of finding 24).
    ;           NOTE: if no patch centre lies within the circle (a very small foodsource far from a patch centre),
    ;           one-of reports nobody and NetLogo stops with a runtime error (finding 25, see
    ;           trans/netlogo-findings.md#finding-25). Not the case for the example farm.
    ; Find patch for colony
    ask memoFoodSource
    [
      ask one-of patches with [ distance myself < ([radius_m] of myself * SCALING_NLpatches/m) ]
      [
        set memoX pxcor
        set memoY pycor
      ]
    ]
    set nestSiteFound true
  ]

  ; [NEST-04] found nest site: the queen moves to the nest site, activity "nestConstruction" (colony is built in [EMER-05]).
  ;           Not found nest site: she dies with probability 1 - (1 - MortalityForager_per_s) ^ (NestSearchTime_h * 3600).
  ;           Default ("high", 6 h): 1 - (1 - 1e-5) ^ 21600 = 0.194 per day (finding 26, see
  ;           trans/netlogo-findings.md#finding-26). With an unknown ForagingMortalityModel: 0 (finding 5, see
  ;           trans/netlogo-findings.md#finding-5).
  ifelse nestSiteFound = true
  [
    setxy memoX memoY
    set activity "nestConstruction"
  ]
  ; If nest site not found, queen has probability of dying based on foraging mortality per sec multiplied by seconds searching for nest site
  [
    if random-float 1 < 1 - ((1 - MortalityForager_per_s) ^ (NestSearchTime_h * 60 * 60))
          ; 1 - MortalityForager_per_s: probability to survive 1 second
          ; ^ (NestSearchTime_h * 60 * 60): prob to survive the searching period
          ; 1 - prob. to survive = prob. to die

    [
      DieProc "Queen: died while searching nest site"
    ]
  ]
end

; *******************************************************************************

; ===============================================================================
; [PRNG] PatchesInRangeProc
; Called by: CreateColoniesProc [CCOL-06], CropRotationProc
; Context:   colony
; Purpose:   allPatchesInRangeList: all foodsources (every layer) whose centre is within ForagingRangeMax_m
;            (758 m) of the colony. Set once when the colony is created (and after a crop rotation).
; Translate: yes, except masterpatchesInRangeList (never read, finding 23, see trans/netlogo-findings.md#finding-23)
; ===============================================================================
to PatchesInRangeProc
  ; called by a colony; creates 2 lists, containing the who of all foodsources and masterpatch-foodsources within the foraging range of the colony

 ; [PRNG-01] distance <= ForagingRangeMax_m * Scaling_NLpatches/m, in NetLogo patch units, no wrapping.
 ;           ORDER: MATTERS for the list order. fput in the random order of ask gives a list in random order
 ;           (finding 29, see trans/netlogo-findings.md#finding-29). Whether the order matters for the foragers
 ;           is decided in step 6 (Foraging_searchingProc). In Go: shuffle, then build the list in this order.
 let allPatches []
 let allMasterPatches []
 let xcol xcor
 let ycol ycor
 set allPatchesInRangeList []
 set masterpatchesInRangeList []
 ask foodsources with [ distancexy xcol ycol <= (ForagingRangeMax_m * Scaling_NLpatches/m )  ]
 [
   set allPatches fput who allPatches
   if masterpatch? = true [ set allMasterPatches fput who allMasterPatches ]
 ]
 set allPatchesInRangeList allPatches ; rather: all food sources in range
 set masterpatchesInRangeList allMasterPatches
end

; *******************************************************************************

; ===============================================================================
; [FRNG] FoodsourcesInFlowerAndRangeProc
; Called by: CreateColoniesProc [CCOL-06], UpdateColoniesProc (only on days when a foodsource starts or stops
;            flowering, FoodsourcesInFlowerUpdate?)
; Context:   colony
; Purpose:   from allPatchesInRangeList [PRNG], the lists of foodsources and masterpatches that offer pollen or
;            nectar NOW (pollen_g > 0, nectar_myl > 0).
; Translate: yes
; ===============================================================================
to FoodsourcesInFlowerAndRangeProc
  ; called by a colony; creates 5 lists, containing the who of foodsources or masterpatches offering nectar, offering pollen or offering either nectar or pollen within the foraging range

 ; [FRNG-01] in the order of allPatchesInRangeList: a foodsource with pollen_g > 0 goes to pollenInFlowerAndRangeList,
 ;           its masterpatch to masterpatchesWithPollenlayersInFlowerAndRangeList. The same for nectar.
 ;           The masterpatch lists keep the first occurrence of each masterpatch (remove-duplicates).
 ;           allSourcesInFlowerAndRangeList: pollen list, then nectar list, without duplicates.
 ;           NOTE: uses the CURRENT amounts. Called in the morning after UpdateFoodsourcesProc, when every
 ;           foodsource in flower is full. The lists are not updated during the day when a foodsource is emptied.
 ;           ORDER: irrelevant, foreach over a list (the list order comes from [PRNG-01]).
 set pollenInFlowerAndRangeList []
 set nectarInFlowerAndRangeList []
 set allSourcesInFlowerAndRangeList []
 let pol []
 let polM []
 let nec []
 let necM []

 foreach allPatchesInRangeList ; all patches within foraging range are addressed
 [
   ask foodsource ?
   [
     if pollen_g > 0 ; if they contain pollen..
      [
        set pol lput who pol ; .. their ID is added to the list pol
        set polM lput masterpatchID polM ; .. and their masterpatch is added to the list polM
      ]
     if nectar_myl > 0  ; similar for nectar
      [
        set nec lput who nec
        set necM lput masterpatchID necM
      ]
    ]
  ]
 set polM remove-duplicates polM ; make sure, a masterpatch occurs only once in the polM list
 set necM remove-duplicates necM ; ditto for necM
 set pollenInFlowerAndRangeList pol
 set masterpatchesWithPollenlayersInFlowerAndRangeList polM
 set nectarInFlowerAndRangeList nec
 set masterpatchesWithNectarlayersInFlowerAndRangeList necM
 set allSourcesInFlowerAndRangeList remove-duplicates (sentence pollenInFlowerAndRangeList nectarInFlowerAndRangeList) ; combines the nectar and pollen list into a single list
end

; *******************************************************************************

; ===============================================================================
; [CCOL] CreateColoniesProc
; Called by: EmergenceNewQueensProc [EMER-05]
; Context:   observer
; Purpose:   creates one colony per queen in "nestConstruction", at the queen's position, and the lists of
;            foodsources within the foraging range.
; Translate: yes, except the store bars (GUI)
; ===============================================================================
to CreateColoniesProc
; Purpose: creates and sets up initial values of a newly founded colony

 let whoColony -1
 let memoSpeciesID -1
 let memoSpeciesName ""
 let xcol -1
 let ycol -1
 let speciesShape "bumblebeenest" ; will be replaced by species specific bumblebee symbol
 let nNewColonies count bees with [ activity = "nestConstruction" ]

 ; [CCOL-01] GUI ONLY, not translated: 2 store bars per new colony. NOTE: they are created BEFORE the colonies and
 ;           use up who numbers. This changes only the absolute who numbers of the colonies, not their order.
 ; each colony needs 2 storebars to display on the interface the relative amount of nectar and pollen stored:
 create-storebars 2 * nNewColonies
 [
   set shape "halfline"
   set heading 90
   set size 10 * MasterSizeFactor
   set maxSize size
   set storeColonyID whoColony
 ]

 ; [CCOL-02] one colony per queen in "nestConstruction". The colonies run this block one at a time in random order,
 ;           each takes ONE-OF the remaining queens. ORDER: irrelevant for the state, the pairing of colony who
 ;           numbers and queens is random either way.
 ; now the COLONIES are created:
 create-Colonies nNewColonies
 [
   set whoColony who ; the ID of the colony
   set colonyFoundationDay ticks
   ; [CCOL-03] the queen joins the colony (colonyID, activity "resting"). The colony takes her position (the patch
   ;           centre from [NEST-03]) and her species. show-turtle, shape: GUI only.
   ask one-of bees with [ activity = "nestConstruction" ]
   [
     set xcol xcor  ;  x and y coordinates of the queen are saved, so that the nest can be located where the queen is
     set ycol ycor
     set colonyID whoColony ; queen gets the ID of the colony..
     set memoSpeciesID SpeciesID ; and saves her species-type for the colony
     set memoSpeciesName speciesName
     set activity "resting"      ; as the colony is created now, the queen rests
     set speciesShape speciesName  ; saves the species of the queen so that the colony can be displayed in the according shape
     if ShowQueens? = true [show-turtle]
   ]
   ; [CCOL-04] start values: no queen production, switch point (timing of drone production(haploid eggs)), competition point, eusocial phase and queen
   ;           production date not set (NotSetHigh), queenright? true, colonysize 1 (the queen),
   ;           energyStore_kJ = 100 * EnergySucrose_kJ/mymol * 1.5 = 0.873 kJ (100 microlitres of 1.5 M nectar).
   ;           All other colony variables start at 0 (NetLogo default), e.g. pollenStore_g.
   ;           color, size, heading, shape, hide-turtle: GUI only.
   set queenProduction? false   ; no production of queens yet
   set switchPointDate NotSetHigh ; queen won't lay haploid eggs until switchPointDate is re-set
   set competitionPointDate NotSetHigh
   set eusocialPhaseDate NotSetHigh
   set queenProductionDate NotSetHigh
   set speciesIDcolony memoSpeciesID ; colony gets species-type from queen
   set speciesNameColony memoSpeciesName
   if ShowNests? = false [ hide-turtle ]
   set xcor xcol      ; the colony is placed at the location of queen
   set ycor ycol
   set queenright? true  ; queen is still alive
   carefully
     [ set shape speciesShape ]; colony is displayd on the interface as a bumblebee, showing the species of the queen
     [ set shape "b_genericus"]  ; *MB RC* to avoid error message if new BB species is defined but without creating a new shape
   set heading 0
   set color 33  ; (33) dark brown
   set size ColonySymbolsize; 14 (14)
   set energyStore_kJ 100 * EnergySucrose_kJ/mymol * 1.5  ; i.e. 0.873kJ (= 100 microliter of 1.5M nectar (i.e. ca. 1 crop))
   set colonysize 1  ; i.e. the queen
   ; [CCOL-05] individual-based (IBM) instead of cohort-based while fewer than COLONIES_IBM LIVING colonies are IBM.
   ;           Dead colonies are deadCols and no longer count, so a new colony can replace a dead IBM colony
   ;           (finding 30, see trans/netlogo-findings.md#finding-30). Default COLONIES_IBM = 0: all cohort-based.
   ;           InspectTurtle, color: GUI only.
   set cohortBased? true
   if count Colonies with [ cohortBased? = false ] < COLONIES_IBM
   [
     set cohortBased? false
     set color ColorIBM
     set InspectTurtle Who
   ]

   ; [CCOL-06] foodsources within the foraging range [PRNG], and those of them in flower today [FRNG]
   PatchesInRangeProc
   FoodsourcesInFlowerAndRangeProc

   ; [CCOL-07] GUI ONLY, not translated: assign and place the 2 store bars
   let barX 3.5
   let barY 5
   ; a nectar and a pollen storebar is now assigned to the new colony
   ask one-of storebars with [ storeColonyID = -1 ]
   [
     ifelse xcol - barX > min-pxcor and ycol - barY > min-pycor
      [ setxy xcol - barX ycol - barY ]
      [ hide-turtle ]
     set storeColonyID whoColony
     set store "Nectar"
     set color yellow
   ]

   set barY barY - 1
   ask one-of storebars with [ storeColonyID = -1 ]
   [
     ifelse xcol - barX > min-pxcor and ycol - barY > min-pycor
      [ setxy xcol - barX ycol - barY ]
      [ hide-turtle ]
     set storeColonyID whoColony
     set store "Pollen"
     set color orange - 0.5
   ]
   ; [CCOL-08] counter for output and for the colony check in CheckNumbersProc
   set TotalColoniesEverProduced  TotalColoniesEverProduced + 1
 ]
 ask storebars [ if ShowNests? = false [ hide-turtle ] ] ; *MB RC*
end

; *******************************************************************************

; ===============================================================================
; [FSRC] CreateFoodsourcesProc
; Called by: SetupWithoutClearingProc [INIT-06], CropRotationProc
; Context:   observer
; Purpose:   reads the FoodsourcesFile: one foodsource (flower patch) per line. Optionally merges small hedges
;            (MergeHedgesProc), then splits every flower patch into one layer per flower species (CreateLayersProc).
;            These are the first turtles of the run (PanelSettingProc creates none), so who numbers start at 0.
; Translate: partly. The map image and all display settings are GUI only.
; ===============================================================================
to CreateFoodsourcesProc
  ; [FSRC-01] GUI ONLY, not translated: map image as background (patch colours)
  ifelse ( file-exists? MyMap )
   [
     import-pcolors MyMap
     ask patches [ set pcolorSave pcolor ]
   ]
   [
     ask patches
      [
        set pcolor Backgroundcolor ; background/matrix colour if no map image is available; color 5  = grey
        set pcolorSave pcolor
       ]
    ]
  ifelse ( file-exists? FoodsourcesFile )
    [
      ; [FSRC-02] line 1: metres per NetLogo patch. Scaling_NLpatches/m = 1 / value, ROUNDED to 8 decimals (precision).
      ;           All distances in the model are converted with this value.
      file-open FoodsourcesFile
      set SCALING_NLpatches/m precision (1 / file-read) 8  ; CAUTION! Scaling in BEESCOUT: m/NLpatch; Scaling Bumbleworld: NLpatches per m !!!
      ; [FSRC-03] skip the header. Line 2 is either the number of flower patches (old format, <= 10 characters,
      ;           then line 3, the header, is skipped as well) or the header itself (new format).
      ;           _SYSTEM_Example_Farm_Foodsources.txt: line 1 "10", line 2 "73", line 3 header, 73 data lines.
      let dustbin file-read-line  ; N patches in old input file format or heading in new format
      if length dustbin <= 10 [ set dustbin file-read-line ] ; heading
      ; [FSRC-04] one foodsource per data line. Columns 1-8 are read with file-read as NetLogo values
      ;           (strings in quotes, flowerSpeciesList as nested list [["Bramble" 0.331] ...]).
      ;           Column 9 (patchInfo) is the raw rest of the line, incl. leading blank and quotes, e.g. ' "no info" '.
      while [ not file-at-end? ]
      [
        create-foodsources 1
        [
          ; imported file format:
          ; ;;;  OLD: id patchType patchColour xcor ycor size_sqm quantityPollen_g quantityNectar_l concentration startDay stopDay corollaLength_mm nectarFlowerVolume_myl interFlowerTime_s patchInfo
          ; id patchType patchColour xcor ycor size_sqm flowerSpeciesList perimeter_m info
          set id_Beescout file-read ; column 1: id
          set patchType file-read   ; column 2: patchType
          set flowerSpecies_relativeAbundanceList (list patchType 1)
          let memoFoodpatchColour file-read   ; column 3: patchColour: the colour of the food patch, as shown on the map
          set color memoFoodpatchColour - 1   ; the colour of the food source (= turtle), slightly darker then the food patch to be visible
          set colorMemo color  ; saves original color (for use in buttons)
          set xcor file-read   ; column 4: xcor
          set ycor file-read   ; column 5: ycor
          set area_sqm file-read  ; column 6: area_sqm [m^2]
          set flowerSpeciesList file-read  ; column 7: flowerSpeciesList    ; [s]
          set perimeter_m file-read   ;   column 8: perimeter_m NEW FOR BEESTEWARD!
          set occurrence "Patch"   ; NEW FOR BEESTEWARD!
          set patchInfo file-read-line        ; column 9: patchInfo: the rest of the line is now read in
          ; [FSRC-05] radius of a circle with this area. Read by DetectionProbREP and NestSitesSearchingProc.
          ;           shape, size, show/hide-turtle: GUI only.
          set radius_m sqrt (area_sqm / pi)   ; [m]
          set shape "circle"
          set size FoodsourceSymbolSizeFactor * radius_m * Scaling_NLpatches/m
          if size < MinFoodSourceSymbolSize [ set size MinFoodSourceSymbolSize ]
          ifelse ShowFoodsources? = false
            [ hide-turtle ]
            [ show-turtle ]
          ; [FSRC-06] every flower patch is its own masterpatch for now. CreateLayersProc replaces it by its layers.
          set masterpatch? true
          set layersInPatchList (list who)
          set masterpatchID who
          ; [FSRC-07] not translated: farmland? is never read anywhere in the code, so MyFarmlandPatches has no effect.
          ;           stewardshipSpeciesList is only used by the stewardship GUI.
          ;           SIMPLIFY: drop farmland?, MyFarmlandPatches and stewardshipSpeciesList.
          set farmland? false
          if member? (word " " who " ") MyFarmlandPatches [ set farmland? true ]    ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
          set stewardshipSpeciesList []
          ; [FSRC-08] MapAreaIncluded: remove flower patches outside the chosen part of the map
          ;           (max-pxcor / 2 = 150, max-pycor / 2 = 105). Default "complete" removes nothing.
          ;           NOTE: the foodsource was already created and has used up a who number before it dies,
          ;           so who numbers have gaps. The Who counter in go-Bumble-BEEHAVE must count these too.
          if MapAreaIncluded = "top left quarter" and (xcor > max-pxcor / 2 or ycor < max-pycor / 2)  [ die ]
          if MapAreaIncluded = "top right quarter" and (xcor <= max-pxcor / 2 or ycor < max-pycor / 2)  [ die ]
          if MapAreaIncluded = "bottom left quarter" and (xcor > max-pxcor / 2 or ycor >= max-pycor / 2)  [ die ]
          if MapAreaIncluded = "bottom right quarter" and (xcor <= max-pxcor / 2 or ycor >= max-pycor / 2)  [ die ]
          if MapAreaIncluded = "top half" and (ycor < max-pycor / 2)  [ die ]
          if MapAreaIncluded = "bottom half" and (ycor >= max-pycor / 2)  [ die ]
          if MapAreaIncluded = "left half" and (xcor > max-pxcor / 2)  [ die ]
          if MapAreaIncluded = "right half" and (xcor <= max-pxcor / 2)  [ die ]
        ]
      ]
      file-close
    ]
    [
      ; [FSRC-09] no file: message, and "stop" leaves only this procedure. Setup continues without foodsources.
      ;           In Go: error.
      user-message (word "There is no such FoodsourcesFile " FoodsourcesFile " in current directory!")
      stop
    ]

    ; [FSRC-10] merge small hedge patches (MergeHedges? is TRUE in the default parameter files)
    if MergeHedges? = true [ MergeHedgesProc ]

    ; [FSRC-11] GUI ONLY, not translated: area of the drawing brush
    ifelse CircularBrush? = false
     [ ; square brush
       set BrushArea_ha (BrushSize / Scaling_NLpatches/m) ^ 2 / 10000
     ]
     [ ; circular brush
       set BrushArea_ha (pi * ((BrushSize / Scaling_NLpatches/m) / 2) ^ 2) / 10000
     ]

    ; [FSRC-12] split every flower patch into one layer per flower species
    CreateLayersProc   ; creates new foodsources from those foodsources with multiple species (i.e. with flowerSpeciesList != [] )
    ; [FSRC-13] output only: number of foodsources incl. all layers
    set TotalFoodSources count foodsources
end

; *******************************************************************************

; ===============================================================================
; [HEDG] MergeHedgesProc
; Called by: CreateFoodsourcesProc [FSRC-10], only if MergeHedges? (TRUE in the default parameter files)
; Context:   observer
; Purpose:   each hedge patch ("Hedgerow") is linked to its nearest non-hedge flower patch of at least 6500 m2.
;            All hedges linked to the same patch are merged into the largest of them: it gets their area,
;            the others get area 0. Runs BEFORE CreateLayersProc, so every foodsource is still a whole flower patch.
; Translate: yes
; ===============================================================================
to MergeHedgesProc
  ; hedges are often represented by a large number of very small patches. If "MinSizeFoodSources?" (and "RemoveEmptyFoodSources?") are switched on,
  ; they may only contain one (Average willow) or very few foodsources.
  ; To avoid this, several small patches of hedges can be merged into a single, larger one (without a loss of total hedge area)
  ; The procedure is called before CreateLayersProc (i.e. before the actual foodsources are created). First, the closest non-hedge food patch for each hedge patch
  ; is determined. Then hedges sharing the same closest non-hedge patch are merged by
  ; adding up their areas to the biggest of those hedge patches, the other hedge patches get an area of 0 and will be removed in CreateLayersProc.

  ; [HEDG-01] minimum area of the non-hedge patch a hedge can be linked to [m2]
  let areaTH_sqm 6500 ; 1000 ; NEW for Beestew! To reduce the risk that hedges are linked to a non-hedge patch which will disappear because it does not provide
    ; enough resources (area is used as max. nectar and pollen is not defined yet. (The actual removal TH area for Grassland is just below 800m2, other defined SNH types lower.
    ; for Improved Grassland it is below 6500m2)
  let fieldsHedgeLinksList [] ; to link hedges with their closest non-hedge field, format e.g. [[1 17] [5 29] [1 18]..] each sublist with 2 elements: 1st: who of closest non-hedge patch, 2nd: who of hedge
  let fieldsWithHedgesList [] ; contains who of all non-hedge patches that are closest to at least one hedge patch

  ; [HEDG-02] hedges sorted by area, largest first. The order decides which hedge keeps the merged area [HEDG-04].
  ;           ORDER: MATTERS. sort-on breaks ties RANDOMLY (verified in NetLogo 5.3.1, finding 14, see trans/netlogo-findings.md#finding-14). Hedges with equal
  ;           area are common (example farm: 30 of 44 hedges). In Go: shuffle, then stable sort by area.
  ; [HEDG-03] for each hedge: nearest non-hedge foodsource with area >= 6500 m2 (distance between centres in
  ;           NetLogo patches, no wrapping). min-one-of picks a random one among equally near foodsources.
  ;           No range limit: a hedge is linked as long as any such foodsource exists on the map.
  foreach sort-on [(- area_sqm)] foodsources with [ patchType = "Hedgerow" ] ; NEW for BEESTEW: hedges are sorted by area, starting with largest.
                  ; The largest hedge patch will be kept, all other linked hedge patches add their area to it and are removed.
  [
    ask ?
    [
       let singleHedgeMatchList (list who)  ; here e.g. -> [7] (with 7 being a hedge), later e.g [19 7] with 19 NOT a hedge
       let myField min-one-of foodsources with [ patchType != "Hedgerow" and area_sqm >= areaTH_sqm ] [distance myself]  ; myField saves the (non-hedge) foodsource closest to the current hedge patch
       if myField != nobody
       [
         set singleHedgeMatchList fput [who] of myField singleHedgeMatchList  ; this is a 2 item list, 1st item: who of the hegde's closest non-hedge field, second item who of the hedge
         set fieldsWithHedgesList lput [who] of myField fieldsWithHedgesList  ; a (long) list with all patches being linked to a hedge
         set fieldsHedgeLinksList lput  singleHedgeMatchList fieldsHedgeLinksList ; a list of lists, e.g. [[19 7] [12 5]...]
       ]
    ]
  ]
  set fieldsWithHedgesList remove-duplicates fieldsWithHedgesList  ; duplicates are removed from the list

  ; [HEDG-04] per linked patch: the first linked hedge (= the largest, see [HEDG-02]) is the master hedge.
  ;           Every other hedge adds its area to the master hedge, gets area 0 and is hidden.
  ;           NOTE: the master hedge keeps its own position and flowerSpeciesList, the flower lists of the
  ;           merged hedges are lost. Their area now carries the master hedge's flower mix.
  ;           NOTE: nectarMax_myl and pollenMax_g are still 0 here (set only in CreateLayersProc),
  ;           so adding them has no effect. SIMPLIFY: drop these two additions.
  ;           Hedges with area 0 get layers with 0 nectar and pollen in CreateLayersProc. These are removed if
  ;           RemoveEmptyFoodSources? (TRUE in the default parameter files), otherwise they stay as empty layers.
  ;           ORDER: irrelevant, foreach over lists.
  foreach fieldsWithHedgesList
  [
    let myFieldID ?
    let hedgesSublist filter [first ? = myFieldID] fieldsHedgeLinksList ; this sublist only contains those elements where the current field is present
    let shortSublist []
    foreach hedgesSublist [ set shortSublist lput (item 1 ?) shortSublist ] ; this shortSublist only contains the who of those hedges, linked to the current field

    let masterHedgeID -1  ; will save who of the hedge patch that will increase in area
    foreach shortSublist
    [
      ifelse masterHedgeID = -1 ; in this case, the foodsource is the first hedge at that field and will increase in size
       [ set masterHedgeID ? ]
       [  ; the areas of all other hedge patches are now added to the "master" hedge patch
         let areaToBeAdded_sqm [ area_sqm ] of foodsource ?
         let nectarToBeAdded_myl [nectarMax_myl]  of foodsource ?
         let pollenToBeAdded_g [pollenMax_g]  of foodsource ?
         ask foodsource masterHedgeID
          [
            set area_sqm area_sqm + areaToBeAdded_sqm
            set nectarMax_myl nectarMax_myl + nectarToBeAdded_myl ; if hedges are composed of layers/several foodsources, this value will be overwritten in CreateLayersProc
            set pollenMax_g pollenMax_g + pollenToBeAdded_g  ; if hedges are composed of layers/several foodsources, this value will be overwritten in CreateLayersProc
          ]
         ask foodsource ?
          [
            set area_sqm 0
            hide-turtle
          ]
       ]
     ]
   ]
  ; [HEDG-05] new radius of all hedges (0 for merged ones). size: GUI only.
  ;           ORDER: irrelevant, each hedge only changes itself.
  ask foodsources with [ patchType = "Hedgerow" ]
   [
     set radius_m sqrt (area_sqm / pi)   ; [m]
     set size FoodsourceSymbolSizeFactor * radius_m * Scaling_NLpatches/m
     ; if size < MinFoodSourceSymbolSize [ set size MinFoodSourceSymbolSize ]
   ]
end



; *******************************************************************************

; ===============================================================================
; [LAYR] CreateLayersProc
; Called by: CreateFoodsourcesProc [FSRC-12]
; Context:   observer
; Purpose:   splits every flower patch into one foodsource ("layer") per flower species of its flowerSpeciesList,
;            at the same position, and removes the flower patch itself. The first surviving layer becomes the
;            masterpatch. Nectar, pollen and flowering period of each layer come from the FlowerspeciesFile.
; Translate: yes, except shapes [LAYR-11] and the stewardship area totals [LAYR-12]
; ===============================================================================
to CreateLayersProc

; if the flowerSpeciesList of food source is not empty (i.e. it usually contains several plant species that might be in flower at different times)
; this procedure then creates a single flowerspecies food source (at the same location, area etc) for
; each flowerspecies of the original foodsource. At the end, the original food source is removed.

; Remove foodsources with low resource values
                ; If the switch MinSizeFoodSources? is ON, all foodsources with either nectarMax or pollenMax values under a certain threshold will
                ; have that resource set to 0. This is to prevent foragers from visiting low-resource flowers and having very high handling times, leading
                ; to poor colony performance. The thresholds for nectar and pollen are set below, each one being the amount of nectar/pollen an average Bterr
                ; queen can carry multiplied by the FoodSourceLimit interface variable. For example, if the variable is set to 20, the minimum nectar/pollen
                ; amount at a foodsource is enough for 20 trips by a B. terrestris queen with a crop size of 180myl and pollen pellets of 0.05g.
                ; If the switch RemoveEmptyFoodSources? is ON, all foodsources with BOTH nectarMax and pollenMax levels set to 0 are removed from
                ; the model, which greatly improves the speed of the model.

 ; set minimum resource limits for foodsources. FSs with lower nectar or pollen amounts than these will have their values set to 0 if SetEmptySmallFoodSources? is TRUE
 ; [LAYR-01] minimum resources of a layer: FoodSourceLimit trips of a queen with 180 microlitres crop and 0.05 g pollen.
 ;           Default FoodSourceLimit 25: 4500 microlitres nectar, 1.25 g pollen. Used only if MinSizeFoodSources? [LAYR-06].
 let foodsourcesRemoved false
 let minNectSize_myl  FoodSourceLimit  * 180  ; minimum nectar for a foodsource is amount equal to "FoodSourceLimit" number of trips by a queen with a crop volume of 180myl
 let minPolsize_g     FoodSourceLimit  * 0.05 ; minimum pollen for a foodsource is amount equal to "FoodSourceLimit" number of trips by a queen with pollen pellet size of 0.05g

 ifelse ( file-exists? FlowerspeciesFile )
 [
   ; [LAYR-02] read the flower species table. The names are stored as """Name""" in the file,
   ;           read-from-string turns them into plain strings.
   let flowerspeciesDataCSV csv:from-file FlowerspeciesFile ; reads flower species data from csv file and saves it in list, i.e. [[line 1][line 2]..[last line]]
   let header item 0 flowerspeciesDataCSV  ; saves header = first line of csv file = item 0 of list
     ; e.g. ["Flowerspecies" "Default_pollen_g/m2" "Default_nectar_ml/m2" "proteinPollenProp" "concentration_mol/l" "startDay" "stopDay" "corollaDepth_mm" "nectarFlowerVolume_myl" "intFlowerTime_s"]
   let allFlowerspeciesList []
   foreach but-first flowerspeciesDataCSV ; but-first: ignores header
   [
     let flowerSpec read-from-string item 0 ? ; gets the first value (= flower species) of each column (in actual order)
     set allFlowerspeciesList lput flowerSpec allFlowerspeciesList ;  the species is now added to the list containing all possible flower species
         ; e.g. ["Bugle" "Burdock" "Oilseed_rape" "Giant_bindweed" "Common_knapweed" ... ]
   ]

   ; [LAYR-03] every flower patch with a non-empty flowerSpeciesList is split.
   ;           ORDER: MATTERS. hatch gives the layers their who numbers in the random order of this ask. Layers of one
   ;           flower patch get consecutive who numbers, but the order between flower patches is random. The who order
   ;           decides the order of layersInPatchList [LAYR-10] and thereby ties in Foraging_bestLayerREP.
   ask foodsources with [ flowerSpeciesList != [] ]  ; if foodsource is composed of several flower species
   [
     let memoMasterpatchID -1
     let currentoccurrence "Patch"
     ; [LAYR-04] walk through the flowerSpeciesList in file order. An entry whose name is a stewardship option
     ;           (CSS_OptionsList [PAR-06], e.g. ["Margin"]) creates no layer but sets the occurrence of all
     ;           following entries. Every other entry creates one layer with hatch.
     ;           ORDER: irrelevant, foreach over a list.
     foreach flowerSpeciesList  ; for each flowerspecies a new foodsource is created (flowerSpeciesList is a Foodsources-own)
     [                           ; NOTE: flowerSpeciesList is a nested list, hence every item is a list itself
       ifelse member? item 0 ? CSS_OptionsList ; = true    ; "?": e.g. ["Crop_Maize" 42.462] or ["Margin"] or ["Alsike_clover" 0.009] hence item 0 ? e.g. "Margin"
         [ set currentoccurrence item 0 ? ]
         [
           ; [LAYR-05] hatch copies ALL variables of the flower patch (position, area, patchType, patchInfo,
           ;           masterpatch? true, masterpatchID = who of the flower patch, ...). Then the flower data is set:
           ;             relative abundance = AbundanceBoost * value from the flowerSpeciesList
           ;             pollenMax_g   = area_sqm * relative abundance * pollen_g/flower
           ;             nectarMax_myl = area_sqm * relative abundance * nectar_ml/flower * 1000
           ;           NOTE: the value is multiplied by area and by amounts PER FLOWER, so it acts as flowers per m2
           ;           (finding 10, see trans/netlogo-findings.md#finding-10), although it is called relative abundance.
           ;           A flower species missing in the FlowerspeciesFile gives a message and then a runtime error.
           hatch 1
           [
             set flowerSpecies_relativeAbundanceList ?   ; e.g. ["Bugle" 0.236]
             let mySpecies item 0 flowerSpecies_relativeAbundanceList   ; e.g. "Bugle"
             set occurrence currentoccurrence ; describes where this species grows, e.g. in the "Patch", in the "Margin" etc.
             let myDataLine -999
             carefully
             [ set myDataLine item (position mySpecies allFlowerspeciesList + 1) flowerspeciesDataCSV ]
             [ user-message "Error when setting myDataLine (CreateLayersProc). Check habitatType in habitat input file!"]
               ; myDataLine: the relevant line of the csv file for this particular flower species; position..+1 to account for header
               ; e.g. ["\"Bugle\"" 7.7381E-5 9.63889E-5 0.072103857 0.824737635 120 211 10 0.80966667 2.5]
             let myRelativeAbundance AbundanceBoost * (item 1 flowerSpecies_relativeAbundanceList) ; proportion of patch area covered by this species
             ;  pollen available at patch: pollen produced by this plant species per m2 (where present) * total area of this foodsource * relative abundance of this flowerspecies in the habitat * ProportionModelledColonies (as only a fraction of the colonies is simulated)
             set pollenMax_g area_sqm * myRelativeAbundance * (item (position "pollen_g/flower" header) myDataLine)
             set nectarFlowerVolume_myl (item (position "nectar_ml/flower" header) myDataLine) * 1000
             set nectarMax_myl area_sqm * myRelativeAbundance * nectarFlowerVolume_myl ;; 1000 * (item (position "nectar_ml/flower" header) myDataLine)
             set nectarConcentration_mol/l (item (position "concentration_mol/l" header) myDataLine)  ; [mol/l] "position" determines the column with the relevant data
             set proteinPollenProp (item (position "proteinPollenProp" header) myDataLine)
             set startDay (item (position "startDay" header) myDataLine)
             set stopDay (item (position "stopDay" header) myDataLine)
             set corollaDepth_mm (item (position "corollaDepth_mm" header) myDataLine)
             set interFlowerTime_s (item (position "intFlowerTime_s" header) myDataLine)
             ; not translated: farmland? is never read [FSRC-07]. NOTE: here the LAYER's who is compared with
             ; MyFarmlandPatches, and this who depends on the random order of [LAYR-03].
             if member? (word " " who " ") MyFarmlandPatches [ set farmland? true ]    ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
             ; [LAYR-06] MinSizeFoodSources? (TRUE in the default parameter files): nectar or pollen below the
             ;           limits of [LAYR-01] is set to 0, each separately.
             ; Set nectar / pollen levels to 0 if smaller than the minimum size
             if MinSizeFoodSources? AND nectarMax_myl < minNectSize_myl
               [ set nectarMax_myl 0 ]
             if MinSizeFoodSources? AND pollenMax_g < minPolsize_g
               [ set pollenMax_g   0 ]
             ; [LAYR-07] RemoveEmptyFoodSources? (TRUE in the default parameter files): a layer without nectar AND
             ;           without pollen is removed, except if its patchType contains "Crop_" (substring).
             ;           NOTE: the removed layer has used up a who number (see [FSRC-08]).
             ; kill the foodSource if both nectar and pollen are below the respective minimum values and if RemoveEmptyFoodSources? is TRUE
             if nectarMax_myl = 0 AND pollenMax_g = 0 AND RemoveEmptyFoodSources?   ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
                AND member? "Crop_" patchType = false                              ; NEW FOR BEESTEW: crops are not removed to allow having e.g. margins around cerial fields
               [
                  set foodsourcesRemoved true
                  die
               ]
             ; [LAYR-08] the first SURVIVING layer of the flower patch becomes the masterpatch (masterpatchID = own who).
             ;           All further layers: masterpatch? false, masterpatchID = who of the masterpatch, hidden.
             ;           If all layers are removed, the flower patch disappears completely.
             ifelse memoMasterpatchID < 0  ; if the masterpatch hasn't been set yet..
             [
               set memoMasterpatchID who  ; ..the first foodsource/layer will be the masterpatch
               set masterpatchID memoMasterpatchID   ; only masterpatchID has to be updated,  as 'masterpatch?' is true by default
             ]
             [
               set masterpatch? false    ; .. for all other 'layers' of the original foodsource, masterpatch? is set false
               set masterpatchID memoMasterpatchID  ; set to the first 'layer' created at this flower patch

               set layersInPatchList []  ; will be populated later
               if ShowMasterpatchesOnly? = true [ hide-turtle ] ; non-masterpatches might be hidden
             ]
           ] ; end of hatch
         ]  ; end of ELSE: "?" is not member of CSS_OptionsList
       ;set currentoccurrence "Patch" ; occurrence needs to be set back to default ("Patch"), otherwise all other foodsources will be implemented as CSS option

     ]  ; end of "foreach flowerSpeciesList" loop
     ; [LAYR-09] the flower patch itself is removed, only its layers remain.
     ;           NOTE: a foodsource with an EMPTY flowerSpeciesList is not split and stays as it is: a masterpatch
     ;           with nectarMax_myl = pollenMax_g = 0 and startDay = stopDay = 0 (values after create), so it never
     ;           offers food. It can still be a nest site [SPEC-06]. (The example farm file has no empty list.)
     die ; the original foodsource  is no longer needed and can be removed
   ]
 ]
 ; no FlowerspeciesFile: message (unless "No Input File"), no layers are created. In Go: error.
 [ if FlowerspeciesFile != "No Input File"
   [ user-message "There is no such FlowerspeciesFile in current directory!" ]
 ]
; if foodsourcesRemoved = true [ output-print "One or more very small food sources removed! To avoid, set RemoveEmptyFoodSources? 'false'!" ]

 ; [LAYR-10] layersInPatchList of EVERY foodsource (not only of masterpatches, unlike the comment at the declaration):
 ;           all foodsources on the same NetLogo PATCH CELL, sorted by who. Read by Foraging_bestLayerREP.
 ;           NOTE: same cell, not same flower patch. Layers of another flower patch whose centre lies in the same
 ;           cell (patch = rounded coordinates) are included and can be chosen by foragers.
 ;           ORDER: irrelevant for this ask (each foodsource only changes itself), but the sort uses the who order
 ;           of [LAYR-03].
 ;           [LAYR-11] GUI ONLY, not translated: shapes for Margin, Plot and Legume.
 ; set layersInPatchList to a list of all foodsources at same location
 ask foodsources
 [
   set layersInPatchList sort [who] of foodsources-here
   if member? "Margin" occurrence
   [
     set shape "fieldmargin2"  ; margins of (crop) fields are presented on the map as a blue "M"
     ask foodsource masterpatchID [ set shape "fieldmargin2" ]
   ]
   if member? "Plot" occurrence
   [
     set shape "fieldplot"  ; "plot" is represented by a blue "P"
     ask foodsource masterpatchID [ set shape "fieldplot" ]
   ]
   if member? "Legume" occurrence
   [
     set shape "fieldlegume"  ; "legumes" are represented by a blue "L"
     ask foodsource masterpatchID [ set shape "fieldlegume" ]
   ]
 ]

 ; [LAYR-12] not translated: total areas of the stewardship options (CSS_TotalArea..._ha), read only by
 ;           StewardshipAreasProc (GUI). The area is read from patchInfo. member? is a substring test, so e.g.
 ;           "BirdBumble_Margin" counts as "Margin".
 ; Update total CSO areas:
 ask foodsources with [ masterpatch? = true ] ; and not member? "no info" patchInfo ]
 [
   let memoWho who
   if any? foodsources with [masterpatchID = memoWho and member? "Margin" occurrence ]
   [
      let myCSOarea_m2 read-from-string patchInfo
      if is-string? myCSOarea_m2 [ set myCSOarea_m2 read-from-string myCSOarea_m2 ] ; for some reason, myCSOarea_m2 can still be a string here!
      set CSS_TotalAreaMargin_ha CSS_TotalAreaMargin_ha + myCSOarea_m2 / 10000
      set CSS_TotalAreaAll_ha CSS_TotalAreaAll_ha + myCSOarea_m2 / 10000
   ]

   if any? foodsources with [masterpatchID = memoWho and member? "Plot" occurrence ]
   [
      let myCSOarea_m2 read-from-string patchInfo
      if is-string? myCSOarea_m2 [ set myCSOarea_m2 read-from-string myCSOarea_m2 ] ; for some reason, myCSOarea_m2 can still be a string here!
      set CSS_TotalAreaPlot_ha CSS_TotalAreaPlot_ha + myCSOarea_m2 / 10000
      set CSS_TotalAreaAll_ha CSS_TotalAreaAll_ha + myCSOarea_m2 / 10000
   ]

   if any? foodsources with [masterpatchID = memoWho and member? "Legume" occurrence ]
   [
      let myCSOarea_m2 read-from-string patchInfo
      if is-string? myCSOarea_m2 [ set myCSOarea_m2 read-from-string myCSOarea_m2 ] ; for some reason, myCSOarea_m2 can still be a string here!
      set CSS_TotalAreaLegume_ha CSS_TotalAreaLegume_ha + myCSOarea_m2 / 10000
      set CSS_TotalAreaAll_ha CSS_TotalAreaAll_ha + myCSOarea_m2 / 10000
   ]
 ]
end

; *******************************************************************************

; ===============================================================================
; [CLEAR] ClearProc
; Called by: Setup, "Default" interface button
; Context:   observer
; Purpose:   removes all agents, resets all globals to 0 and ticks to 0
; Translate: no (a new ark World is empty)
; ===============================================================================
to ClearProc
  clear-all
  stop-inspecting-dead-agents
  reset-ticks
end

; *******************************************************************************

; ===============================================================================
; [SETUP] Setup
; Called by: interface button "SETUP", SetupBehaviorSpace
; Context:   observer
; Purpose:   clears the world and initialises the model. The actual work is done in SetupWithoutClearingProc [INIT].
; Translate: yes, as the initialisation systems in model/default.go
; ===============================================================================
to Setup
  ClearProc
  SetupWithoutClearingProc
end

; *******************************************************************************

to SetupBehaviorSpace ;  only called when BehaviorSpace is used!

  ; 1.) When running a BehaviorSpace experiment, several cores might try to access and modify the parameter file at the same time, which causes errors.
  ; To avoid this, each run creates its own (temporary) parameter file, which is deleted at the end of the setup.

  ; 2.) In contrast to Bumble-BEEHAVE, most parameters of the model are no longer defined via input options on the GUI but read in. When using BehaviorSpace,
  ; this causes problems, because:
  ; either parameters are read in during Setup - which overwrites the values set in BehaviorSpace or this isn't done, which sets all parameters
  ; (except those defined in BehaviorSpace) to 0.
  ; This procedure solves this problem by (locally) saving the parameters (and their values) set in BehaviorSpace and then - after reading in the
  ; default values of all parameters, resetting the BehaviorSpace parameters to the previously saved values.
  ; This is possible, as "clear-all" doesn't re-set local variables.
  ; (However, the "run" command only works on global variables, so "BehavSpaceParameterValuesList" and "BehavSpaceCurrentValue" both have to be defined as
  ; global variables. "behavSpaceParameterVALUESListMemo" saves "BehavSpaceParameterValuesList"
  ; as a local variable (i.e. after Setup/ clear-all, BehavSpaceParameterValuesList will be 0 but behavSpaceParameterVALUESListMemo will still have the correct values)
  ; Also note: BehaviourSpaceParameters is a string (as lists cannot be defined in BehaviorSpace) and needs to be translated into a list first!)

  let temporaryParameterFilename (word "____ParameterFileTemporary_" behaviorspace-run-number ".csv") ; name of the temporary parameter file
  set ProjectsOwnParameterFile? false  ; this needs to be false, otherwise, the parameter file name automatically derived from the name of the map, will be used
  set BehavSpaceParameterValuesList [] ; this variable is a list! It will contain the VALUES of all parameters defined via BehaviorSpace

  ; first, save BehaviourSpaceParameters as a list: (NOTE: BehaviourSpaceParameters is defined by the user in BehaviorSpace)
  let behaviourSpaceParametersListMemo []  ; basically identical to BehaviourSpaceParameters, but defined as a LOCAL variable, and hence not affected by the clear-all command
  let continue? true
  if member? " " BehaviourSpaceParameters = false [ set continue? false ] ; i.e. if only one parameter (or none at all) is listed in BehaviourSpaceParameters
  while [ continue? = true ]
  [
     let nextBlankPosition position " "  BehaviourSpaceParameters ;
     let nextItem substring BehaviourSpaceParameters 0 nextBlankPosition ; the first parameter in the string (incl. first character but not the blank)
     set BehaviourSpaceParameters substring BehaviourSpaceParameters (nextBlankPosition + 1) length BehaviourSpaceParameters ; removes first parameter in the list as well as the first blank
     set behaviourSpaceParametersListMemo lput nextItem behaviourSpaceParametersListMemo
     if  member? " "  BehaviourSpaceParameters = false [ set continue? false ]
  ]

  if BehaviourSpaceParameters != "" ; add the very last parameter (which cannot be identified by the above method, as it is not followed by a blank)
  [
    set behaviourSpaceParametersListMemo lput BehaviourSpaceParameters behaviourSpaceParametersListMemo ; BehaviourSpaceParameters here represents the last parameter, which needs to be added to the list
  ]

  ; save the current values of the parameters set in BehaviorSpace in the new list BehavSpaceParameterValuesList
  if length BehaviourSpaceParameters > 0
  [
    foreach behaviourSpaceParametersListMemo
    [
      let nextCommand (word "set BehavSpaceCurrentValue " ? ) ; extra command here (replacing BehavSpaceCurrentValue in the next command by "?" creates an error)
      run nextCommand
      set nextCommand (word "set BehavSpaceParameterValuesList lput " BehavSpaceCurrentValue " BehavSpaceParameterValuesList") ; "run" cannot access local variable!
      run nextCommand
    ]
  ]

  let behavSpaceParameterVALUESListMemo BehavSpaceParameterValuesList ; the global BehavSpaceParameterValuesList is saved as local variable to survive clear-all!
  let beeSpeciesInitialQueensListAsStringMEMO BeeSpeciesInitialQueensListAsString
  let cropRotationListAsStringMEMO CropRotationListAsString

  ; set the parameters file to the default, "_SYSTEM_Parameters.csv" and read it in!
  set MyParametersFile "_SYSTEM_Parameters.csv"
  ReadAllParametersProc ; the new parameter settings are loaded
  Setup
  set ProjectsOwnParameterFile? false ; ProjectsOwnParameterFile? may be set true in Setup (for default map and parameter file) - but it MUST be FALSE in this procedure!

  ; all parameters are set to their default values now - those defined in BehaviorSpace need to be re-set:
  set StopExtinct? false ; make sure each run completes all time steps! (to set it true, list it in BehaviorSpace!)
  if behaviourSpaceParametersListMemo != []  ; i.e. only if there is actually a parameter defined that needs to be changed
  [
    let i 0
    foreach behaviourSpaceParametersListMemo
    [
      let newValue item i behavSpaceParameterVALUESListMemo
      let nextCommand (word "set " ? " " newValue)
      run nextCommand
      set i i + 1
    ]
  ]
  set BeeSpeciesInitialQueensListAsString beeSpeciesInitialQueensListAsStringMEMO
  set CropRotationListAsString cropRotationListAsStringMemo
  if CropRotationListAsString = 0 [set CropRotationListAsString "" ] ; if using more than 1 core, CropRotationListAsString is 0 (unless it is listed in BehavSpace), causing an error ("MEMBER? expected input to be a string or list or agentset but got the number 0 instead.")
  set MyParametersFile temporaryParameterFilename

  ; all parameters are now set to their correct value. Save these in the parameter file and continue with Setup (and run):
  SaveLoadSettingsProc "Save!" ""
  Setup ; now setup again with the correct parameterisation!
  if file-exists? temporaryParameterFilename [ file-delete temporaryParameterFilename]  ; and finally delete the temporary parameter file!
end

; *******************************************************************************

; ===============================================================================
; [INIT] SetupWithoutClearingProc
; Called by: Setup, "Default" interface button
; Context:   observer, ticks = 0
; Purpose:   the scheduler of the initialisation: parameters, landscape, species, badgers, initial queens,
;            then one morning routine and the first output. The order matters: species need the foodsources
;            (nest sites), queens need the species.
; Translate: yes, as the order of the initialisation systems in model/default.go
; ===============================================================================
to SetupWithoutClearingProc
  ; [INIT-01] random seed, only if RAND_SEED != 0. NetLogo's random number sequence cannot be reproduced in Go,
  ;           so single runs will never be identical, only distributions.
  ;if behaviorspace-run-number > 0 [ set RAND_SEED behaviorspace-run-number ]; *MB RC* i.e. only if BehaviorSpace is used;
     ;in this case: don't vary RAND_SEED but have it as output, set "Repetitions" (in BehaviorSpace when defining an "Experiment" to the number of replicates
  if RAND_SEED != 0 [ random-seed RAND_SEED ]
  ;; OR ALTERNATIVELY: if RAND_SEED != 0 [ random-seed RAND_SEED + 10000 * behaviorspace-run-number ] ; not recommended!

  ; [INIT-02] choose the parameter file. With ProjectsOwnParameterFile? the name is derived from the map:
  ;           "X.png" -> "X_Parameters.csv" ("_SYSTEM_" removed). The default map always uses MyParametersFile.
  ;           In Go: the parameter file is given directly, no GUI logic needed.
  if (MyMap = "_SYSTEM_Example_Farm.png" and MyParametersFile = "_SYSTEM_Example_Farm_Parameters.csv")
    [ set ProjectsOwnParameterFile? false ] ; to make sure that under default setting, the default (System) parameter file is used
  if ProjectsOwnParameterFile? = true
  [
    set MyParametersFile (word remove "_SYSTEM_" MyMap)  ; the parameter file of this project has the same name as the map used, but make sure, system files cannot be overwritten
    set MyParametersFile (word remove ".png" MyParametersFile)  ; MyMap is an image file but MyParametersFile is not - delete extension!
    set MyParametersFile (word MyParametersFile "_Parameters.csv") ; identifier for parameter file and correct extension
  ]

  ; [INIT-03] GUI ONLY, not translated
  PanelSettingProc
  ; [INIT-04] read the parameter file into global variables
  ReadAllParametersProc
  ; [INIT-05] hard-coded parameters (overwrites nothing from the file, the names do not overlap)
  ParametersProc
  ; [INIT-06] map background, foodsources from the Foodsources file, split into one layer per flower species
  CreateFoodsourcesProc
  ; [INIT-07] one oneSpecies agent per simulated species, incl. its nest-site foodsources
  CreateSpeciesProc
  ; [INIT-08] up to N_Badgers badgers, each on a random "Scrub" masterpatch at least 300 m from other badgers
  CreateBadgersProc
  ; [INIT-09] hibernating queens with emergence dates
  CreateInitialQueensProc
  ; [INIT-10] morning routine at ticks = 0, i.e. Day = 0. Foraging_periodREP is skipped for Day = 0,
  ;           so DailyForagingPeriod_s stays 0 until day 1.
  UpdateMorning_Proc
  ; [INIT-11] GUI ONLY, not translated
  CreateSignsProc
  ; [INIT-12] first daily totals (see [GO-18])
  OutputDailyProc
  ; [INIT-13] GUI ONLY, not translated: grid lines on the map
  if ShowGrid? = true
  [
    ask patches with [ remainder pxcor round (Gridsize * Scaling_NLpatches/m) = 0 ] [ set pcolor black ]
    ask patches with [ remainder pycor round (Gridsize * Scaling_NLpatches/m) = 0 ] [ set pcolor black ]
    ask patch 290 5 [ set  plabel-color black set plabel word Gridsize " m" ]
  ]
  ; [INIT-14] GUI ONLY, not translated: restore ProjectsOwnParameterFile? for the default map (see [INIT-02])
  if (MyMap = "_SYSTEM_Example_Farm.png" and MyParametersFile = "_SYSTEM_Example_Farm_Parameters.csv")
    [ set ProjectsOwnParameterFile? true ] ; to make sure that under default setting, the default (System) parameter file is used
  ; [INIT-15] assertion: every foodsource must have a habitat type
  if count foodsources with [patchtype = "undefined"] > 0 [ AssertionProc "Undefined habitat patch!" ]
end

; *******************************************************************************

; ===============================================================================
; [RPAR] ReadAllParametersProc
; Called by: SetupWithoutClearingProc [INIT-04], SetupBehaviorSpace, SaveLoadSettingsProc
; Context:   observer
; Purpose:   reads the parameter file (header row = global variable names, second row = values)
;            and sets each global with "run (word "set " name " " value)"
; Translate: yes, as reading a CSV file into the parameter structs. Only rows 1 and 2 are used.
; ===============================================================================
to ReadAllParametersProc

;;  if ProjectsOwnParameterFile? = true:
;;  MyParametersFile is set to the project's default parameter file name ("projectname_Parameters.csv").
;;  If this file exists, it is loaded, if it does not exist, it is created from "_SYSTEM_Parameters.csv"
;;
;;  if ProjectsOwnParameterFile? = false:
;;  A) if MyParametersFile exists, it is loaded as parameter file
;;  B) otherwise, MyParametersFile is set to "_SYSTEM_Parameters.csv" (and loaded, without being saved under a new name)
;;

 ; [RPAR-01] load MyParametersFile. If it does not exist, load "_SYSTEM_Parameters.csv" instead
 ;           (and remember to save a copy under the project's name if ProjectsOwnParameterFile?, see [RPAR-04]).
 ;           csv:from-file already converts numbers to numbers and TRUE/FALSE to booleans.
 let newParameterfileNeedsToBeCreated? false
 let parametersDataCSV  [] ; csv:from-file MyParametersFile ; a csv input file is loaded and saved
 ifelse file-exists? MyParametersFile
   [ set parametersDataCSV csv:from-file MyParametersFile  ]
   [
     ifelse file-exists? "_SYSTEM_Parameters.csv"
     [
       output-print "MyParametersFile was created from '_SYSTEM_Parameters.csv'"
       set parametersDataCSV csv:from-file "_SYSTEM_Parameters.csv"
       set MyParametersFile "_SYSTEM_Parameters.csv"

       if ProjectsOwnParameterFile? = true [ set newParameterfileNeedsToBeCreated? true ]
     ]
     [
       output-print "Neither the specified MyParametersFile nor '_SYSTEM_Parameters.csv' do exist in this folder!"
       user-message "Can't find input file '_SYSTEM_Parameters.csv'"
     ]
   ]
 ; [RPAR-02] row 1: parameter names (= names of global variables), row 2: values. Further rows are ignored.
 let header item 0 parametersDataCSV  ; first line of the input file is the header
 set AllParametersList header
 let parameterDataList item 1 parametersDataCSV

 ; [RPAR-03] for each column: turn the value into NetLogo source text and run "set <name> <value>".
 ;           Strings are stored in the file as """text""" and arrive as "text" incl. quotes, so "set" gets a string literal.
 ;           Values containing doubled quotes "" are reduced to one pair of quotes (exception: MyFarmlandPatches).
 ;           position finds the FIRST column with that name, so a duplicated column name would use the first value.
 foreach header
 [
   let nextCommand ""
   let newEntry (word item (position (word ?) header) parameterDataList)
   if member? "\"\"" newEntry and ? != "MyFarmlandPatches"  ; if margings are added doubled double-quotes can occur. They need to be replaced by single double-quotes. Exception for MyFarmlandPatches, which actually can be ""  CHANGE THIS!! set MyFarmland to "none"
   [
     set newEntry remove "\"" newEntry
     set newEntry (word "\"" newEntry "\"")
   ]
   set nextCommand (word "set " ? " " newEntry)
   run nextCommand
 ]
 ; [RPAR-04] not translated: save the parameters as the project's own parameter file
 if newParameterfileNeedsToBeCreated? = true [ SaveLoadSettingsProc "Save!" ""]
end


; *******************************************************************************

; ===============================================================================
; [NEXT] NextActiveBeeREP
; Called by: Go [GO-07], once per turn of the event loop
; Context:   observer
; Purpose:   puts the first bee of ActiveBeesSortedList (normally the bee that has just been active, whose
;            personalTime_s has increased) back at its sorted position, and reports the new first bee, i.e. the bee
;            with the smallest personalTime_s.
; Translate: yes, line by line including the tie rule (trans/data-model.md, "Daily activity queue")
; ===============================================================================
to-report NextActiveBeeREP
  ; determines which is the next bee to become active

 ; [NEXT-01] ActiveBee = the first bee of the list, persTime_activeBee = its personalTime_s.
 ;           The rest of the list stays sorted during the day: no procedure changes the personalTime_s of another
 ;           bee (checked: every "set personalTime_s" is run by the bee itself, in ActivityProc, EgglayingProc,
 ;           BroodIncubationProc, the Foraging procedures and [GO-10]), and DieProc only removes bees [DIE-01].
 ;           The first bee has not been active yet on the first turn of the day, and when the previous bee has
 ;           died. Re-inserting it can then only move it behind bees with the same personalTime_s.
 ;           The list is never empty here: [GO-06] requires an active adult worker or queen, all of them were put
 ;           into the list in [MORN-08], no bee becomes one during the day, and dying bees leave the list.
 set ActiveBee first ActiveBeesSortedList ; this refers to a bee that in most cases JUST HAD BEEN active! (but not e.g.if the previously active bee just had died!)
 let persTime_activeBee [ personalTime_s ] of bee ActiveBee
 ; the actual position is somewhere between the minimal and the maximal position:
 let minPosition 0  ; counting of items in listst start with 0
 let maxPosition length ActiveBeesSortedList - 1  ; -1, as counting of items in list start with 0
 let currentPosition round (maxPosition / 2) ; don't know where the final position will be so currentPosition is set to right into the middle

 ; [NEXT-02] binary search. currentPosition is always round ((minPosition + maxPosition) / 2) with .5 rounded up,
 ;           so it ends at maxPosition, which is at least 1 if the list holds 2 or more bees. The search moves right
 ;           when personalTime_s <= persTime_activeBee (also over the bee itself at position 0) and never compares
 ;           the last bee of the list.
 ; now the correct position is determined:
 while [ maxPosition - minPosition > 1 ]
  [
    ifelse [ personalTime_s ] of bee item currentPosition ActiveBeesSortedList > persTime_activeBee
      [
        set maxPosition currentPosition
        set currentPosition round ((currentPosition + minPosition) / 2)
      ]
      [
        set minPosition currentPosition
        set currentPosition round ((maxPosition + currentPosition) / 2)
      ]
  ]
  ; beginningList is activeList to currentposition & endList is currentPosition to end of list:
  let beginningList sublist ActiveBeesSortedList 0 currentPosition ; beginning to (excluding) currentPosition
  let endList sublist ActiveBeesSortedList currentPosition length ActiveBeesSortedList  ; from (including) currentPosition to end

  ; [NEXT-03] the bee is removed from position 0: from beginningList, or from endList if the list holds 1 bee.
  ; the activeBee is now removed from its original position..
  ;(if the number of bees in ActiveBeesSortedList is greater than 1, the first bee from the beginningList is removed, as this is the activeBee duplicated
                 ; if number of bees in list is 0, the first bee from the endList is removed, as this is the activeBee duplicated)
  ifelse length ActiveBeesSortedList > 1
   [ set beginningList but-first beginningList ]  ; first item of beginningList is removed
   [ set endlist but-first endlist ]               ; first item of endList is removed

  ; [NEXT-04] the bee is inserted before currentPosition. Exception: if endList holds only the last bee and
  ;           persTime_activeBee is larger than its personalTime_s, the bee goes to the end.
  ;           Tie rule that results: the bee goes behind all bees with the same personalTime_s, except the last bee
  ;           of the list, which it goes in front of.
  ;           Worked example (times chosen by hand): list A B C D, A has just been active. A 1810, B 900, C 1200,
  ;           D 2000 gives B C A D. With A 2500: B C D A. With A 2000: B C A D (in front of D with the same time).
  ;           List A B C with A 10, B 10, C 10 gives B A C.
  ;           SIMPLIFY: a priority queue (container/heap in Go) would be faster, but changes the order of bees with
  ;           the same personalTime_s (trans/data-model.md).
  ;.. and then the activeBee is placed at its correct position
  ifelse (length endList = 1
          and persTime_activeBee > [ personalTime_s ] of bee item 0 endList )
   [ set ActiveBeesSortedList (sentence beginningList endList ActiveBee) ]
   [ set ActiveBeesSortedList (sentence beginningList ActiveBee endList) ]

  ; the new activeBee is now the first in the list:
  report first ActiveBeesSortedList
end

; *******************************************************************************

; ===============================================================================
; [GO] Go
; Called by: interface buttons "Run" and "Run for period"
; Context:   observer
; Purpose:   simulates one day (1 tick). Morning updates, then an event-driven
;            loop over all active adult bees, then end-of-day processes.
; Translate: yes, as the system order in model/default.go
; ===============================================================================
to Go
  ; [GO-01] stop the run if an assertion failed in a previous step
  if AssertionViolated = true
     [
       ask patches [ set pcolor red ]
       user-message "Assertion violated!"
       stop
      ]
  ; [GO-02] GUI ONLY, not translated: keep InspectTurtle pointing to a living colony
  if (count bees with [ colonyID = InspectTurtle ] = 0 and count Colonies > 0)
   [ set InspectTurtle [ who ] of one-of colonies ]

  if any? turtles with [ who = InspectTurtle ] and count Colonies > 0
  [
    if ([ breed ] of turtle InspectTurtle != Colonies)
    [ set InspectTurtle [ who ] of one-of colonies ]
  ]

  ; continueWorking becomes false only in [GO-08], i.e. when the bee with the smallest personalTime_s is beyond CallItaDay_s
  let continueWorking true
  ; [GO-03] advance the day counter (1 tick = 1 day)
  tick
  ; [GO-04] morning routine: Day/Date, daily foraging period, flowering state of foodsources, seasonal events,
  ;         queens emerging from hibernation and founding colonies, wake-up times of all active bees
  ;         (sorted into ActiveBeesSortedList), crop rotation (day 365), colony updates (UpdateColoniesProc)
  UpdateMorning_Proc
  ; [GO-05] nectar and pollen the LARVAE of each colony need today (used by the foraging stimuli)
  NeedNectarPollenLarvaeTodayProc
  ; [GO-06] event loop. It runs while ALL three conditions hold:
  ;         (1) continueWorking (see [GO-08]), (2) at least one active adult worker or queen exists, (3) at least one colony exists
  ;         The loop ends: every turn increases the personalTime_s of the active bee (see [ACT-05], [GO-10]).
  ;         SIMPLIFY: condition (2) counts all bees in every turn. The number changes during the day only when such
  ;         a bee dies, so a counter would do.
  while [ continueWorking = true ; still some time left today to do some work..
          and count bees with [ (caste = "worker" or caste = "queen") and (activity != "hibernate") and stage = "adult" ] > 0 ; there are actually (active) bees, that can work
          and count colonies > 0 ]
   [
     ; [GO-07] select the bee with the SMALLEST personalTime_s (first entry of ActiveBeesSortedList).
     ;         Not random: randomness enters only via the wake-up times set in UpdateMorning_Proc [GO-04].
     ;         NextActiveBeeREP first re-sorts the previously active bee, whose personalTime_s has increased.
     set ActiveBee NextActiveBeeREP   ;  runs faster than using "ask min-one-of bees with [ (caste = "worker" or caste = "queen") and (activity != "hibernate") and stage = "adult" ][ personalTime_s ]"
     ask bee ActiveBee
     [
       ; [GO-08] end of the day: the selected bee has the smallest personalTime_s of all active bees.
       ;         If it is beyond CallItaDay_s (24 h), ALL bees are done and the loop ends for everybody.
       ifelse personalTime_s > CallItaDay_s
         [ set continueWorking false ]
         [
           ; [GO-09] the bee performs exactly ONE activity (ActivityProc), which increases its personalTime_s
           ;         (resting +0.5 h, egg laying +24 h, foraging + trip duration). Afterwards it goes back into the queue.
           set Daytime_s personalTime_s ; day time based on personal time of current bee
           ; activityList is only a log for the GUI (time stamp hh:mm, minutes < 10 padded with "0"); not translated
           ifelse (floor (remainder personalTime_s 3600) / 60) >= 10 ; adds current personal time to activityList (hh:mm)
             [ set activityList lput ( word floor (personalTime_s / 3600) ":" floor ((remainder personalTime_s 3600) / 60)) activityList ]
             [ set activityList lput ( word floor (personalTime_s / 3600) ":0" floor ((remainder personalTime_s 3600) / 60)) activityList ]
           ActivityProc
         ]
       ; [GO-10] a queen without a colony (colonyID = -1) is inactive for the rest of the day
       ;         Her nest search happens in the morning [EMER-04], so her only turn is one rest [ACT-01].
       ;         SIMPLIFY: queens without colony could stay out of ActiveBeesSortedList. Not fully without effect: being
       ;         in the list can change the order of bees with the same personalTime_s ([NEXT-04]).
       if colonyID = -1 [ set personalTime_s CallItaDay_s + 1 ]  ; if queen hasn't founded a colony yet, it won't be active for the rest of the day
     ]
   ]
  ; [GO-11] ALL adult, non-hibernating females (not only the ones still active) are set to "resting"
  ;         ORDER: irrelevant, each bee only sets itself. activityList: GUI log, not translated.
  ask bees with [ stage = "adult" and activity != "hibernate" and caste != "male" ]
  [
    set activity "resting"
    set activityList lput "End" activityList
  ]
  ; end-of-day processes, in this order:
  ; [GO-12] young queens leave the nest, mate and start hibernation
  QueensLeavingNestProc ; young queens leave the nest to mate & hibernate
  ; [GO-13] larvae are fed from the colony stores, larval weight gain, stores are reduced
  FeedLarvaeProc
  ; [GO-14] sets queenProduction? = true and back-calculates queenProductionDate (day the first queen-destined eggs
  ;         were laid) once (ticks - 10 d) >= switchPointDate - 5 d and larvaWorkerRatio < 3. From then on female
  ;         larvae can develop into queens. No queen is created here. Data only for B. terrestris.
  QueenProductionDateProc
  ; [GO-15] all bees age by 1 day, eggs -> larvae -> pupae -> adults (incl. caste of larvae), adult mortality
  ;         (Development_Mortality_AdultsProc)
  DevelopmentProc
  ; [GO-16] brood that exceeded its maximum development age dies (eggs, larvae: cause weight or incubation deficit,
  ;         pupae), all eggs die after the competition point. Food shortage acts only indirectly via larval weight.
  MortalityBroodProc
  ; [GO-17] per badger: each colony within 735 m is dug up with p = 0.19 * 0.1 per day (stores set to 0, all bees die).
  ;         No time of day involved.
  BadgersOnTheProwlProc
  ; [GO-18] daily totals (Total... globals, some are read by model procedures, e.g. TotalHibernatingQueens) and plots
  OutputDailyProc
  ; [GO-19] GUI ONLY, not translated: draw colony cohorts
  if ShowCohorts? = true [ DrawCohortsProc ]
  ; [GO-20] POPULATION EXTINCT? => END OF RUN (record TimeToExtinction, stop if StopExtinct?)
  if count Colonies + count Bees = 0
  [
    if TimeToExtinction <= 0 [ set TimeToExtinction ticks ]
    set Survived? 0
    if StopExtinct? = true [ stop ]
  ]
end

; *******************************************************************************

; ===============================================================================
; [THR] ThresholdLevelREP
; Called by: CreateInitialQueensProc, EmergenceNewQueensProc, QueensLeavingNestProc, PsithyrusNestSearchProc,
;            EggsParameterSettingProc, Development_PupaeProc, Development_Mortality_AdultsProc
; Context:   any
; Purpose:   table of task thresholds by task type and situation. A bee does a task if the colony's stimulus is
;            above her threshold (ActivityProc). NotSetHigh means: never.
; Translate: yes, as a lookup table. An unknown type or situation is an assertion.
; ===============================================================================
to-report ThresholdLevelREP [ thType situation ]
  ;TYPES: eggLaying pollenForaging nectarForaging nursing
  ;SITUATIONS: egg worker youngQueen QueenInitiationPhase QueenSocialPhase Psith

  let th  -1
  ;Egg Laying
  if thType = "eggLaying"
  [
    if situation = "egg"                  [set th NotSetHigh]
    if situation = "worker"               [set th NotSetHigh]
    if situation = "youngQueen"           [set th NotSetHigh]
    if situation = "QueenInitiationPhase" [set th 0.1]
    if situation = "QueenSocialPhase"     [set th 0]
    if situation = "Psith"                [set th 0.2]
  ]

  ; Pollen foraging
  if thType = "pollenForaging"
  [
    if situation = "egg"                  [set th NotSetHigh]
    if situation = "worker"               [set th 0.9]
    if situation = "youngQueen"           [set th NotSetHigh]
    if situation = "QueenInitiationPhase" [set th 0.7]
    if situation = "QueenSocialPhase"     [set th NotSetHigh]
    if situation = "Psith"                [set th NotSetHigh]
  ]

  ; Nectar foraging
  if thType = "nectarForaging"
  [
    if situation = "egg"                  [set th NotSetHigh]
    if situation = "worker"               [set th 0.9]
    if situation = "youngQueen"           [set th NotSetHigh]
    if situation = "QueenInitiationPhase" [set th 0.7]
    if situation = "QueenSocialPhase"     [set th NotSetHigh]
    if situation = "Psith"                [set th NotSetHigh]
  ]

  ; Nursing
  if thType = "nursing"
  [
    if situation = "egg"                  [set th NotSetHigh]
    if situation = "worker"               [set th 0.9]
    if situation = "youngQueen"           [set th NotSetHigh]
    if situation = "QueenInitiationPhase" [set th 0.5]
    if situation = "QueenSocialPhase"     [set th 0.9]
    if situation = "Psith"                [set th NotSetHigh]
  ]
 if th = -1 [ AssertionProc "Assertion violated in ThresholdLevelREP: TH not set!" ]
 report th
end

; *******************************************************************************

; ===============================================================================
; [QLN] QueensLeavingNestProc
; Called by: Go [GO-12], every evening after the event loop and before FeedLarvaeProc
; Context:   observer
; Purpose:   every young (unmated) adult queen in a colony leaves it, mates and starts to hibernate.
; Translate: yes
; ===============================================================================
to QueensLeavingNestProc
 ; young queens leave the colony, mate and hibernate:
 ; [QLN-01] all adult, unmated queens with a colony. A queen emerges in DevelopmentProc [DEVP-04], which runs after
 ;          this procedure, so she stays in the colony for one whole day (in the activity queue with the
 ;          "youngQueen" thresholds she only rests, [ACT-03]) and leaves on the next evening.
 ;          A young queen cohort (number > 1) leaves and hibernates as one agent; it is split when it emerges
 ;          next year (finding 32, see trans/netlogo-findings.md#finding-32).
 ;          ORDER: irrelevant. Each queen only changes herself, and mating does not use up the male.
 ; [QLN-02] mating: if any adult male of her species exists ANYWHERE (any colony, not only her own), her
 ;          spermathecaList becomes the allelesList of one random such male (1 allele, or 2 for a diploid male).
 ;          Otherwise: with UnlimitedMales? = false she dies (DieProc ends her code, finding 28, see
 ;          trans/netlogo-findings.md#finding-28). With UnlimitedMales? = true (netlogo/_SYSTEM_Example_Farm_Parameters.csv)
 ;          she mates with a male from outside: one foreign allele -1 to -N_ForeignAlleles (24, [PAR-03]), put in
 ;          front of her empty spermathecaList [EGGP-03]. Assertion: more than 1 allele.
 ; [QLN-03] mated, egg-laying threshold "QueenInitiationPhase" (the other three thresholds stay "youngQueen" until
 ;          she emerges next year and gets all four [EMER-01]), activity "hibernate", colonyID -1. Her
 ;          emergingDate was set when she emerged from the pupa [DEVP-04]. size, shape, color: GUI only.
 ; [QLN-04] a queen that mated with a diploid male (2 alleles) dies: she could not found a colony (Duchateau &
 ;          Marien 1995). Diploid males need SexLocus? = true, which is false by default [EGGP-01].
  ask bees with [ stage = "adult" and caste = "queen" and mated? = false and colonyID != -1 ]  ; young, adult queens still in a colony..
  [
    let memoSpecies speciesID
    ifelse count bees with [ caste = "male" and stage = "adult" and speciesID = memoSpecies ] > 0  ; if suitable males are present..
     [
       let newAlleleList []  ; .. the queen will mate with one
       ask one-of bees with [ caste = "male" and stage = "adult" and speciesID = memoSpecies ] ;   mating with a haploid or diploid(!) adult male of the same species,
         [ set newAlleleList allelesList ]
       set spermathecaList newAlleleList
     ]
     [ ; mating with a male from outside:
       if UnlimitedMales? = false [ DieProc "Queen: no mating" ] ; if queen's can't mate, they are removed
       let foreignAllele -1 * (random N_ForeignAlleles) - 1 ; random integer number: -1, -2, ... -N_ForeignAlleles
       set spermathecaList fput foreignAllele spermathecaList
       if length spermathecaList > 1 [ AssertionProc "Assertion violated in QueensLeavingNestProc: too many alleles here!" ]
     ]
    set mated? true    ; queen is now mated
    set thEgglaying ThresholdLevelREP "eggLaying" "QueenInitiationPhase"  ; queen is now ready to lay eggs
    set size QueenSymbolSize
    set shape "circle"
    set color red
    set activity "hibernate"  ; queen hibernates and be active untile she emerges in spring
    set colonyID -1   ; queen is no longer member of a colony
    if length spermathecaList = 2 [ DieProc "Queen: mating with diploid male" ]
       ; queens mating with diploid male are removed from the simulation as they are not able to establish a colony (Duchateau & Marien 1995)
  ]
end

; *******************************************************************************

; ===============================================================================
; [IQUE] CreateInitialQueensProc
; Called by: SetupWithoutClearingProc [INIT-09]
; Context:   observer
; Purpose:   creates the hibernating, mated queens of the first year, one bee agent per queen (number = 1),
;            for each species of BeeSpeciesInitialQueensList, with a random emergence day and a random weight.
; Translate: yes
; ===============================================================================
to CreateInitialQueensProc
  let newQueens 0
  let counter 0
  ; [IQUE-01] species in the order of BeeSpeciesInitialQueensList [QINI-02].
  ;           A modifier of 0 (missing in the parameter file) is set to 1. NOTE: this changes the global.
  ;           Number of queens = round (number * modifier), round: .5 up.
  foreach BeeSpeciesInitialQueensList   ; e.g. [["B_hortorum" 100] ["B_terrestris" 500]]
  [
   let modelledSpecies item 0 ?

   if InitialQueensModifierBehaviorSpace = 0 [ set InitialQueensModifierBehaviorSpace 1 ] ; i.e. if not defined via parameter file, this is to modify initial queens when using BehaviorSpace
   set newQueens round (item 1 ? * InitialQueensModifierBehaviorSpace)

   ; [IQUE-02] create the queens. The new turtles get consecutive who numbers and then run this block one at a
   ;           time in random order. ORDER: irrelevant, each queen only sets her own values from her own random draws.
   create-bees newQueens  ; newQueens = number of new queens created here
   [
     ; shape, size, color, show/hide: GUI only
     set shape "circle"
     if ShowQueens? = false [ hide-turtle ]
     set size QueenSymbolSize
     ; [IQUE-03] state of a hibernated, mated adult queen. Genetics: mtDNA, two alleles and one allele of the
     ;           male in the spermatheca, each random-float 139.9 (a NetLogo colour, used for display and as allele).
     ;           colonyID -1: no colony yet.
     set adultAge 180  ; queens have hibernated (exact age doesn't matter)
     set broodAge 36  ; (exact age doesn't matter)
     set color red
     set brood? false
     set caste "queen"
     set mated? true
     set number 1
     set ploidy 2
     set mtDNA random-float 139.9 ; i.e. within the range of Netlogo colours
     set allelesList list (random-float 139.9) (random-float 139.9)
     set spermathecaList [] ;list (allele)
     set spermathecaList fput (random-float 139.9) spermathecaList
     set colonyID -1 ; i.e. does not belong to any colony yet
     ; [IQUE-04] species of the queen: one-of the species agents with this name. If the species does not exist
     ;           (missing in the BeespeciesFile, see [SPEC-02]), speciesID stays -1 and the next line using it fails.
     let speciesIDmemo -1
     let speciesNameMemo "noName"
     ask one-of Species with [ name = modelledSpecies ]
       [
         set speciesIDmemo who
         set speciesNameMemo name
       ]
     set speciesID speciesIDmemo
     set speciesName speciesNameMemo
     set stage "adult"
     ; [IQUE-05] task thresholds of a queen before her first workers: egg laying 0.1, nectar and pollen foraging 0.7,
     ;           nursing 0.5 [THR]
     set thEgglaying ThresholdLevelREP "eggLaying" "QueenInitiationPhase"
     set thForagingNectar ThresholdLevelREP "nectarForaging" "QueenInitiationPhase"
     set thForagingPollen ThresholdLevelREP "pollenForaging" "QueenInitiationPhase"
     set thNursing ThresholdLevelREP "nursing" "QueenInitiationPhase"
     set activity "hibernate"
     set activityList [ ]
     ; [IQUE-06] NOTE: with GetUpTime_s = 1 this gives -3599 to 3600 s, not "7:00 to 9:00" as the comment says
     ;           (finding 31, see trans/netlogo-findings.md#finding-31). No effect: UpdateMorning_Proc sets a new
     ;           personalTime_s for every active bee each morning, and hibernating queens are not active.
     set personalTime_s random (2 * 3600) + (GetUpTime_s - 3600) ; = Start_time_s +- 1hr (i.e. between 7:00 and 9:00 am)
     ; [IQUE-07] emergence day: round (random-normal emergingDay_mean emergingDay_sd), drawn again until it is
     ;           > 0 and < seasonStop. emergingDate starts at 0, so it is drawn at least once. It is compared with
     ;           ticks in EmergenceNewQueensProc [EMER-01], i.e. the initial queens emerge in year 1.
     let yearEndSeason [seasonStop] of OneSpecies speciesID ; prevent bees from setting emergingDate past the end of season
     while [ emergingDate <= 0 OR emergingDate >= yearEndSeason]
       [ set emergingDate  round random-normal [ emergingDay_mean ]
    of OneSpecies speciesID [emergingDay_sd] of OneSpecies speciesID ]
    ; emerging from hibernation next year on day "emergingDay_mean" (+- s.d.)

     ; [IQUE-08] no foodsource known yet
     set currentFoodsource -1
     set nectarsourceToGoTo -1
     set pollensourceToGoTo -1
     set pollenForager? false
     set knownMasterpatchesNectarList [ ]
     set knownMasterpatchesPollenList [ ]

     ; [IQUE-09] weight: random-normal with mean (min + max) / 2 and sd (max - min) / 4 of the queen weights of the
     ;           species, cut to [min, max]. Worked example, computed from _SYSTEM_BumbleSpecies_UK_01.csv (the
     ;           default BeespeciesFile), row B_terrestris: devWeight_Q_PupationMin_mg = 590 and
     ;           devWeight_Q_PupationMax_mg = 980, so mean (590 + 980) / 2 = 785 mg and sd (980 - 590) / 4 = 97.5 mg.
     ;           Then proboscis length [PROB], crop volume and pollen load [LOAD] from the weight.
     ; determination of the queen's weight:
     let minWeight_mg [ devWeight_Q_PupationMin_mg ] of oneSpecies speciesID
     let maxWeight_mg [ devWeight_Q_PupationMax_mg ] of oneSpecies speciesID
     let meanWeight_mg (maxWeight_mg + minWeight_mg) / 2
     let sd_weight (maxWeight_mg - minWeight_mg) / 4 ; mean +- 2xSD > 95%

     set weight_mg random-normal meanWeight_mg sd_weight
     if weight_mg > maxWeight_mg [ set weight_mg maxWeight_mg ]
     if weight_mg < minWeight_mg [ set weight_mg minWeight_mg ]
     set glossaLength_mm ProboscisLengthREP
     set cropvolume_myl   CropAndPelletSizeREP "nectar"
     set pollenPellets_g  CropAndPelletSizeREP "pollen"
   ]
  ]
end

; *******************************************************************************

; ===============================================================================
; [LOAD] CropAndPelletSizeREP
; Called by: CreateInitialQueensProc [IQUE-09], Development_PupaeProc
; Context:   bee
; Purpose:   crop volume [microlitres] ("nectar") or pollen load [g] ("pollen") of a bee from her weight:
;            nectar = min (specMax_cropVolume_myl, weight_mg * 0.402),
;            pollen = min (specMax_pollenPellets_g, weight_mg * 0.402 * 0.015 / 50).
;            Worked example, not from the code: a B. terrestris queen of the mean weight 785 mg [IQUE-09] gets
;            min (173, 785 * 0.402) = 173 microlitres and min (0.15, 785 * 0.402 * 0.015 / 50) = 0.0947 g.
;            173 and 0.15 are from _SYSTEM_BumbleSpecies_UK_01.csv (the default BeespeciesFile), row B_terrestris,
;            columns specMax_cropVolume_myl and specMax_pollenPellets_g.
;            A result of 0 is an assertion.
; Translate: yes
; ===============================================================================
to-report CropAndPelletSizeREP [ forage ]
 ; bee crop and pollen capacity based on weight using (1) linear formula
 ; (2) pollen:crop ratio from HBs in BEEHAVE, with both
 ; having an upper limit set by species-own variables.
  let beeWeightToLoadFactor 0.402 ; 0.402: derived from Ings et al 2006 for nectar loads
  let beehaveCropToPelletFactor_ul-to-g 0.015 / 50  ; nectar load BEEHAVE: 50ul (Winston (1987), Nuñez (1966, 1970), Schmid-Hempel et al. (1985); POLLENLOAD  0.015 [g]  (from HoPoMo, Schmickl Crailsheim 2007, based on Seeley 1995)
  let result 0
  let maxCropVol_myl [ specMax_cropVolume_myl ] of oneSpecies speciesID
  let maxPollen_g  [ specMax_pollenPellets_g ] of oneSpecies speciesID
  if forage = "nectar"
    [ set result min list (maxCropVol_myl) (weight_mg * beeWeightToLoadFactor) ] ; result is the lower of these two values
; equation derived from Ings et al 2006
  if forage = "pollen"
    [ set result min list (maxPollen_g)  (weight_mg * beeWeightToLoadFactor * beehaveCropToPelletFactor_ul-to-g) ]  ; result is the lower of these two values
; pollen load in same proportion as values used in BEEHAVE
  if result = 0 [  AssertionProc "Assertion violated: Error in CropAndPelletSizeREP" ]
  report result  ; units: ul for nectar, g for pollen!
end

; *******************************************************************************

; ===============================================================================
; [BADC] CreateBadgersProc
; Called by: SetupWithoutClearingProc [INIT-08]
; Context:   observer
; Purpose:   creates N_Badgers badgers, each in the centre of the patch cell of a "Scrub" masterpatch, at least
;            300 m from the badgers placed before. N_Badgers = 0 in netlogo/_SYSTEM_Example_Farm_Parameters.csv.
; Translate: yes
; ===============================================================================
to CreateBadgersProc
  ; [BADC-01] candidates: masterpatches of the habitat "Scrub". create-badgers creates ALL badgers first, at the
  ;           origin (0, 0), then each runs the block in random order (as ask): one-of the candidates, the badger
  ;           moves to the centre of its patch cell (pxcor, pycor), and the candidates are recomputed: no badger on
  ;           the same patch cell and no badger within 300 m. The badgers that have not moved yet still sit at the
  ;           origin, the lower left corner of the world, and exclude the Scrub patches within 300 m of it
  ;           (finding 48, see trans/netlogo-findings.md#finding-48).
  ;           No candidate left: the badger dies (DieProc prints "Badger: not enough habitat!").
  ;           size, shape: GUI only. Badgers have who numbers like all turtles.
  ; suggestions for initial number of badgers: zero, intermediate (>0–3 setts km2) and high (>3 setts km2),
  ; Reilly & Courtenay 2007 (Preventive Veterinary Medicine 80 (2007) 129–142)

  let burrowHabitatsList  ["Scrub"]  ; habitats badgers can nest in
  let distanceLimit_m     300          ; badgers cannot be created within this distance of a current sett
                                       ; (Kruuk 1978, J. Zool., Lond.184, 1-19; Fig. 2)
  let memoX 0
  let memoY 0
  ; convert distance to netlogo patches:
  let distance_patches    distanceLimit_m * SCALING_NLpatches/m
  ; agentset of suitable foodsources:
  let burrowFsSet FoodSources with [ (member? patchtype burrowHabitatsList) AND masterPatch? ]    ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
  create-badgers N_Badgers ; create the badgers
  [
    ifelse count burrowFsSet > 0 ; check for suitable foodsource
    [
      let chosenFs     one-of burrowFsSet  ; one of the suitable patches is chosen..
      ask chosenFs     [ set memoX pxcor set memoY pycor ]  ; its location is saved..
      setxy            memoX memoY           ; .. the badger moves to the location of the patch
      set size         9 * MasterSizeFactor
      set shape        "badger"
      ; recreate the agentset, only taking masterpatches without any badgers in a certain radius into account:
      set burrowFsSet  FoodSources with [ (member? patchtype burrowHabitatsList) AND         ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
                                          masterPatch? AND
                                          count badgers-here = 0 AND
                                          count badgers in-radius distance_patches = 0
                                        ]
    ]
    [ DieProc "Badger: not enough habitat!" ]; no badgers if there is no habitat for their burrows!
  ]
end

; *******************************************************************************

; ===============================================================================
; [BADG] BadgersOnTheProwlProc
; Called by: Go [GO-17], every evening after MortalityBroodProc
; Context:   observer
; Purpose:   every badger digs up each colony closer than 735 m with probability 0.19 * 0.1 = 0.019 per day: the
;            colony loses its stores and all its bees.
; Translate: yes
; ===============================================================================
to BadgersOnTheProwlProc
  ; [BADG-01] per badger, per colony with distance < 735 m (strict, NetLogo patch units * Scaling, no wrapping):
  ;           one draw random-float 1 < 0.019. Dug up: energyStore_kJ 0, pollenStore_g 0, every bee with this
  ;           colonyID dies (brood counted in broodDeathBadger). color: GUI only.
  ;           The colony itself dies the next morning in [UCOL-11] (no bees left), counted as ColonyDeathsNoBees, or
  ;           as ColonyDeathsEndSeason from Day seasonStop on.
  ;           A colony within reach of two badgers gets two draws. Hibernating queens have colonyID -1 and are safe.
  ;           ORDER: irrelevant for the state. A colony dug up twice in one evening has nothing left to lose.
  ;           Within a colony each bee dies independently.
  let foragingRange_m 735 ; estimated from Kruuk & Parish, J. Zool., Lond. (1982) 196,31-39, Tab. 1: territory: ca. 170ha, hence radius ca. 735m
  let encounterProb  0.19 ; probablity to come across the nest; Kowalczyk et al 2006, Wildlife Biology 12(4):385-391. 2006 Tab1;  DR% daily range as % of total home range: 19% (19+-18%);
  let digUpProb 0.1 ; probability to perceive the nest and dig it up - ARBITRARY VALUE
  ask Badgers
  [
   let memoX xcor
   let memoY ycor
   ask colonies with [ distancexy memoX memoY < SCALING_NLpatches/m * foragingRange_m ]
   [
     if random-float 1 < encounterProb * digUpProb
     [
       set energyStore_kJ 0
       set pollenStore_g 0
       set color red
       let victimColonyID who
       let memobroodDeaths 0
       ask bees with [ colonyID = victimColonyID ]
       [
         if brood? [set memobroodDeaths memobroodDeaths + number]
         DieProc "Colony killed by badger!"
       ]
       set broodDeathBadger broodDeathBadger + memobroodDeaths
     ]
    ]
  ]
end

; *******************************************************************************

; ===============================================================================
; [PSI] PsithyrusNestSearchProc
; Called by: EmergenceNewQueensProc [EMER-04], for Psithyrus (cuckoo bumblebee) queens without a colony
; Context:   bee (a Psithyrus female)
; Purpose:   the cuckoo bee may find and enter a host colony, where she may kill the host queen.
;            Not part of the default runs (only B_terrestris in the default parameter files).
; Translate: yes
; ===============================================================================
to PsithyrusNestSearchProc
  ;  determines if a cuckoo bee finds a suitable host colony and can enter it successfully
  ; [PSI-01] arbitrary probabilities (comments in the code): find one nest 0.05, get access 0.25, be killed 0.25,
  ;          kill the host queen 0.5. Probability to find any nest: 1 - 0.95 ^ (number of colonies).
  let memoColID -1
  let findSingleNestProb 0.05     ;    arbitrary value
  let getAccessProb 0.25          ;    arbitrary value
  let getKilledProb 0.25          ;    arbitrary value
  let killQueenProb 0.5           ;    arbitrary value
  let succesful false
  let myWho who
  let findAnyNestProb 1 - ((1 - findSingleNestProb) ^ count colonies)

  ; [PSI-02] finds a nest, gets access, and is either killed by the host queen or enters the colony.
  ;          The host is ONE-OF ALL colonies: any species, also colonies already taken by another cuckoo bee
  ;          (finding 35, see trans/netlogo-findings.md#finding-35). Thresholds as "Psith" [THR]: only egg laying.
  ;          color, size, shape: GUI only.
  if random-float 1 < findAnyNestProb
  [
    if random-float 1 < getAccessProb
    [
      ifelse random-float 1 < getKilledProb
      [ DieProc "Psithyrus: killed by Bombus queen" ]
      [
        set succesful true
        set color black
        set size size * 8
        set shape "circleSingle"
        ask one-of colonies [ set memoColID who ]
        set colonyID memoColID
        move-to colony colonyID
        set thForagingNectar ThresholdLevelREP "nectarForaging" "Psith"
        set thForagingPollen ThresholdLevelREP "pollenForaging" "Psith"
        set thNursing ThresholdLevelREP "nursing" "Psith"
        set thEgglaying ThresholdLevelREP "eggLaying" "Psith"
      ]
    ]
  ]
  ; [PSI-03] in the colony: every other mated queen of the colony dies with probability 0.5.
  ;          ORDER: irrelevant, each queen draws independently.
  ; [PSI-04] no nest found (and not killed): death with the same search mortality as in [NEST-04].
  ifelse succesful = true
  [
    if count bees with [colonyID = memoColID and caste = "queen" and mated? = true] > 0
    [
      ask bees with [colonyID = memoColID and caste = "queen" and mated? = true and who != myWho ]   ; queen might be killed by Psithyrus
      [
        if random-float 1 < killQueenProb
        [
          DieProc "Queen killed by cuckoo bee!"
        ]
      ]
    ]
  ]
  ; If not successful at finding a nest
  [
    if random-float 1 < 1 - ((1 - MortalityForager_per_s) ^ (NestSearchTime_h * 60 * 60))
    [
      DieProc "Psithyrus: died while searching nest"
    ]
  ]
end

; *******************************************************************************

to AssertionProc [ message ]
  show message
  set AssertionMessage  message
  set AssertionViolated true
end

; *******************************************************************************

; ===============================================================================
; [QPD] QueenProductionDateProc
; Called by: Go [GO-14], every evening after FeedLarvaeProc and before DevelopmentProc
; Context:   observer
; Purpose:   starts the queen production of a colony: queenProduction? becomes true, and queenProductionDate is
;            back-calculated as the day on which the eggs of the larvae now at the caste determination age were
;            laid. From then on female larvae become queens at larval day 3 [CAST]. queenProductionDate also sets
;            the competition point [CPD]. No queen is created here.
; Translate: yes
; ===============================================================================
to QueenProductionDateProc
  ; for B. terrestris, based on Duchateau & Velthuis 1988 - no data for other species!
  ; queenProductionDate: the (theoretical) date (time step) when the first queen-destined eggs were laid, back calculated on the day when "queenProduction?" is set true (in QueenProductionDateProc).
  ; Does not require that any eggs were actually laid on that day.
  ; ORDER: irrelevant, each colony only reads its own larvae and changes itself.
  ask colonies
  [
    let memoColony who
    ; [QPD-01] time from egg laying to the caste determination age: 7 d (assumed egg phase) + 3 d
    ;          (dev_larvalAge_QueenDetermination_d [SPEC-05]) = 10 d. If larvae of this colony are at larval day 3
    ;          (cumulTimeLarva_d = 3), their largest broodAge replaces the 10 d.
    ;          NOTE: this procedure runs BEFORE DevelopmentProc. The larvae with cumulTimeLarva_d = 3 reached it in
    ;          the previous evening and had their caste determined then, while queenProduction? was still false.
    ;          The first queen larvae are those that reach larval day 3 tonight [DEVL-02]. queenProductionDate is
    ;          therefore the laying day of the last worker larvae (finding 42, see
    ;          trans/netlogo-findings.md#finding-42).
    ;          speciesIDcolony and speciesID are the same species here.
    let averageCumulTimeEgg_d 7 ; average (realised) duration of egg phase in the model is about 6.4; set to 7 as this results in better sex ratio than 6 (min hatching age 5, max hatching age 10)
    let timeEggToLarvalAgeAtQueenDetermination averageCumulTimeEgg_d + [ dev_larvalAge_QueenDetermination_d ] of OneSpecies speciesIDcolony  ;  i.e. 7+3=10d for B. terrestris
   ; (only) if larvae of the right age are present, timeEggToLarvalAgeAtQueenDetermination can be directly determined from their brood age (in this case, the previous value is overwritten)
    if any? bees with [ stage = "larva" and colonyID = memoColony and cumulTimeLarva_d = [ dev_larvalAge_QueenDetermination_d ] of OneSpecies speciesID ]
      [ set timeEggToLarvalAgeAtQueenDetermination max[ broodAge ] of bees with [ stage = "larva" and colonyID = memoColony and cumulTimeLarva_d = [ dev_larvalAge_QueenDetermination_d ] of OneSpecies speciesID ] ]
       ; asking for "max" in case there are 2 larval cohorts of dev_larvalAge_QueenDetermination_d age but different broodAges (because younger cohort has developed quicker as eggs).
       ; This should not happen in the current version, but might be the case in a future version.
    ; [QPD-02] set once: when the larvae at the determination age were laid at most QueenDestinedEggsBeforeSP_d
    ;          (5 d, [PAR-03]) before the switch point, and larvaWorkerRatio (this morning, [UCOL-06]) is below
    ;          LarvaWorkerRatioTH (3). Without switch point (NotSetHigh) the condition is false.
    ;          Worked example (dates chosen by hand): switch point on day 100, no larvae at larval day 3:
    ;          ticks - 10 >= 95 from day 105 on. With larvae at larval day 3 of broodAge 8 (hatched after 5 d, the
    ;          minimum devAgeHatchingMin_d in netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris):
    ;          ticks - 8 >= 95 from day 103 on.
    ;          queenProductionDate >= switchPointDate - 5 (used in [CPD-01]).
    if queenProduction? = false  ; is set true ca. 5 - 16 days after SW was determined
       and ticks - timeEggToLarvalAgeAtQueenDetermination  ; this is the date when the larvae which are today at the queen determination stage were laid as eggs
           >= switchPointDate - QueenDestinedEggsBeforeSP_d  ; "queen eggs" are laid QueenDestinedEggsBeforeSP_d (5d) before switchpoint at earliest
       and larvaWorkerRatio < LarvaWorkerRatioTH        ; but also the L:W ratio on that day has to be below LarvaWorkerRatioTH (= 3)
      [
        set queenProduction? true ; female larvae can now develop into queens
        set queenProductionDate ticks - timeEggToLarvalAgeAtQueenDetermination ; ..these larvae were laid as eggs on that day
      ]
  ]
end

; *******************************************************************************

; ===============================================================================
; [WGAIN] MaxWeightGainToday_mg_REP
; Called by: NeedNectarPollenLarvaeTodayProc [NEED-01], FeedLarvaeProc [FEED-02], always by the larva itself
;            (myID = who)
; Context:   bee (a larva). speciesID in the first lines is the caller's, i.e. the larva's own.
; Purpose:   the largest weight gain of a larva in one day: weight * (growthFactor - 1), but not beyond the
;            maximum pupation weight of its caste.
; Translate: yes, as a function of the larva
; ===============================================================================
to-report MaxWeightGainToday_mg_REP [ myID ] ; calculates a larva's maximal weight gain during 24 hrs
 ; [WGAIN-01] gain = weight * growthFactor - weight. Caps: queens devWeight_Q_PupationMax_mg, all other castes
 ;            (worker, male, undefined) devWeightPupationMax_mg.
 ;            Worked example from netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris:
 ;            growthFactor = 1.88, devWeightEgg_mg = 1.5, devWeightPupationMax_mg = 249.5,
 ;            devWeight_Q_PupationMax_mg = 980.
 ;            With full food, weight before applying the caste-specific cap is 1.5 * 1.88^k mg
 ;            after k feedings: 1.5, 2.82, 5.30, 9.97, 18.74, 35.23, 66.23, 124.51,
 ;            234.07, 440.06, 827.31, 1555.35. Worker weight is capped at 249.5 mg
 ;            on the ninth feeding; queen weight is capped at 980 mg on the eleventh feeding.
 let maxWeightGain_mg 0
 let memoQPupationMax [ devWeight_Q_PupationMax_mg ] of OneSpecies speciesID ; max. weight a queen pupa of this species can have
 let memoWPupationMax [ devWeightPupationMax_mg ] of OneSpecies speciesID  ; max. weight a worker pupa of this species can have

 ask bee myID
 [
  let myGrowthFactor [ growthFactor ] of OneSpecies speciesID ; growth factor depends on the species
  set maxWeightGain_mg (weight_mg * myGrowthFactor) - weight_mg ; i.e. a larva's max. weight gain today
    ; weight can't exceed a caste specific maximal weight, i.e. no weight gain in this case!
    ; if the maximum new weight is greater than the pupation max, reduce maxWeightGain to difference between pupation max and current weight

  if caste = "queen" and weight_mg + maxWeightGain_mg > memoQPupationMax
      [ set maxWeightGain_mg   memoQPupationMax - weight_mg ]  ; for queens

  ; .. and for worker (or still undefined) larvae:
  if (caste = "worker" or caste = "undefined" or caste = "male") and weight_mg + maxWeightGain_mg > memoWPupationMax
      [ set maxWeightGain_mg   memoWPupationMax - weight_mg ]
 ]
 report maxWeightGain_mg
end

; *******************************************************************************

; ===============================================================================
; [NEED] NeedNectarPollenLarvaeTodayProc
; Called by: Go [GO-05], every morning after UpdateMorning_Proc
; Context:   observer
; Purpose:   per colony, the pollen its larvae need today for the largest possible growth [WGAIN], and the energy
;            to assimilate it. Read by the foraging stimuli (StimForagingPollenREP, StimForagingNectarREP, step 5),
;            which set the ideal stores, and these limit the feeding in the evening [FEED-01].
; Translate: yes
; ===============================================================================
to NeedNectarPollenLarvaeTodayProc ; calculates how much nectar and pollen is approximately required today to feed the larvae
 ; [NEED-01] pollenNeedLarvaeToday_g = sum over the larvae of number * gain / pollenToBodymassFactor / 1000.
 ;           energyNeedToday_kJ = pollen need * EnergyRequiredForPollenAssimilation_kJ_per_g (6.2, [PAR-03]).
 ;           NOTE: despite the name, energyNeedToday_kJ is only the energy for the larvae's pollen. Incubation
 ;           and flights take energy from the store elsewhere (BroodIncubationProc, foraging, steps 5 and 6).
 ;           Worked example (cohort chosen by hand): 12 larvae of 10 mg each, pollenToBodymassFactor = 1
 ;           (netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris): gain 8.8 mg each, pollen need
 ;           12 * 8.8 / 1000 = 0.1056 g, energy need 0.1056 * 6.2 = 0.655 kJ.
 ;           ORDER: irrelevant, sums.
 ask colonies
 [
  let myColony who
  let pollenNeedMyColony_g 0
  ask bees with [ stage = "larva" and colonyID = myColony ]
    [ set pollenNeedMyColony_g pollenNeedMyColony_g ; pollen need summed up here..
                               + number             ; calculated from cohort size ..
                               * ((MaxWeightGainToday_mg_REP who)    ; times max. possible gain in weight..
                               / ([pollenToBodymassFactor] of OneSpecies speciesID)) ;..translated into pollen
                               / 1000 ]                                              ; units: mg -> g
  set pollenNeedLarvaeToday_g pollenNeedMyColony_g
  set energyNeedToday_kJ pollenNeedLarvaeToday_g * EnergyRequiredForPollenAssimilation_kJ_per_g
 ]
end

; *******************************************************************************

; ===============================================================================
; [DEV] DevelopmentProc
; Called by: Go [GO-15], every evening after QueenProductionDateProc
; Context:   observer
; Purpose:   all bees age by one day. Adults: adult mortality and queen thresholds [MORA]. Brood: development to
;            the next stage [DEVP], [DEVL], [DEVE].
; Translate: yes
; ===============================================================================
to DevelopmentProc
 ; [DEV-01] ALL bees, also hibernating queens and queens without colony.
 ;          ORDER: irrelevant for the state. Each bee changes itself, the counters of its colony and global
 ;          counters (sums). Random numbers: only the emergence date of new queens [DEVP-03]. The order of
 ;          QueensProducingColoniesList depends on it, but this list is never read.
 ask bees
 [
   let whoCol colonyID
   ; [DEV-02] adults: adultAge + 1, then [MORA]. Assertions: no adult older than 700 d (two hibernations), no
   ;          adult with brood? = true.
   ;          A pupa that emerges tonight is still in the brood branch, so its adultAge stays 0 until tomorrow
   ;          (see the comment in EggsParameterSettingProc [EGGP-03]).
   ifelse stage = "adult"
    [
      set adultAge adultAge + 1
      if adultAge > 700 [ AssertionProc "Assertion violated: Bee with 2 hibernations!" ]
      if brood? = true [ AssertionProc "Assertion violated: adult bee with brood? = true (DevelopmentProc)" ]
      Development_Mortality_AdultsProc
    ]
    [
      ; [DEV-03] brood: broodAge + 1 (days since the egg was laid, over all stages), then the development of its
      ;          stage. An egg gets its first + 1 in the evening of the day it was laid, so on the evening k days
      ;          after laying broodAge = k + 1.
      ;          ORDER of the checks: MATTERS. Pupa, then larva, then egg: a bee that changes its stage tonight is
      ;          not checked again for the new stage, so each bee advances at most one stage per day. In Go: a
      ;          switch on the stage at the start.
      set broodAge broodAge + 1
      if brood? = false  [ AssertionProc "Assertion violated: brood with brood? = false (DevelopmentProc)" ]
      if stage =  "pupa" [ Development_PupaeProc ]
      if stage = "larva" [ Development_LarvaeProc whoCol ]
      if stage =  "egg"  [ Development_EggsProc ]
    ]
  ; [DEV-04] GUI ONLY, not translated: move unmated bees to the right. Bee positions are never read by model
  ;          procedures: all distances in the foraging code are measured from the colony.
  if xcor + StepWidth < max-pxcor and mated? = false  ; move graphic representation of bees on GUI
       [ set xcor xcor + StepWidth ]
 ]
end

; *******************************************************************************

; ===============================================================================
; [MORA] Development_Mortality_AdultsProc
; Called by: DevelopmentProc [DEV-02], for every adult bee after adultAge + 1
; Context:   bee (adult)
; Purpose:   maximum life span of workers and males, social-phase thresholds of the colony queen, background
;            mortality.
; Translate: yes
; ===============================================================================
to Development_Mortality_AdultsProc
 ; [MORA-01] workers die when adultAge > maxLifespanWorkers, males when adultAge > MaxLifespanMales.
 ;           Worked example: netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris, column
 ;           maxLifespanWorkers = 60: a worker dies on the evening when adultAge becomes 61. Males: MaxLifespanMales
 ;           = 30 ([PAR-03]), death at adultAge 31.
 ;           DieProc ends the bee's code (finding 28, see trans/netlogo-findings.md#finding-28). In Go: return.
 ;           Queens have no maximum life span.
 if caste = "worker" ; behavioural development workers
 [
   if adultAge > [ maxLifespanWorkers ] of OneSpecies speciesID [ DieProc "Worker: adultAge > maxLifespanWorkers" ]
 ]

 if caste = "male"    ; death of adult males after max lifespan
 [
   if adultAge > MaxLifespanMales [ DieProc "Male: adultAge > MaxLifespanMales" ]
 ]

 ; [MORA-02] a mated queen in a colony with adult workers (allAdultWorkers of this morning, [UCOL-06]) gets the
 ;           thresholds "QueenSocialPhase" [THR]: she lays eggs and incubates, but no longer forages.
 ;           Set every evening, never set back: if all workers die later, the queen still does not forage.
 ;           Also a Psithyrus queen in a host colony with workers gets these thresholds instead of "Psith"
 ;           (finding 44, see trans/netlogo-findings.md#finding-44). Her nursing threshold drops from NotSetHigh to
 ;           0.9. In ActivityProc nursing then overwrites egg laying whenever the host brood still needs incubation
 ;           today, and the Psithyrus rule turns nursing into resting. So she lays eggs only once the host brood is
 ;           incubated enough that day. The egg-laying thresholds 0.2 and 0 select the same days (stimulus 0 or 1).
 if caste = "queen" and mated? = true and colonyID >= 0 and [ allAdultWorkers ] of colony colonyID > 0 ; i.e. if colony is in the social phase
 [
    set thForagingNectar ThresholdLevelREP "nectarForaging" "QueenSocialPhase"
    set thForagingPollen ThresholdLevelREP "pollenForaging" "QueenSocialPhase"
    set thNursing ThresholdLevelREP "nursing" "QueenSocialPhase"
    set thEgglaying ThresholdLevelREP "eggLaying" "QueenSocialPhase"
 ]

 ; [MORA-03] background mortality with the inverted condition (finding 22, see trans/netlogo-findings.md#finding-22).
 ;           MortalityAdultsBackground_daily = 0 ([PAR-03]): "and" stops after the first part, so no random number
 ;           is drawn and nobody dies.
 if MortalityAdultsBackground_daily > 0 and random-float 1 > MortalityAdultsBackground_daily ; MortalityAdultsBackground_daily = 0 so no effect!
   [ DieProc "Adult bee: mortality in colony" ]
end

; *******************************************************************************

; ===============================================================================
; [DEVP] Development_PupaeProc
; Called by: DevelopmentProc [DEV-03]
; Context:   bee (pupa)
; Purpose:   a pupa becomes an adult once it is old enough (broodAge) and has received enough incubation
;            (cumulIncubationReceived_kJ, summed over all brood stages). Pupae are not fed.
; Translate: yes
; ===============================================================================
to Development_PupaeProc ; procedure checks if pupae develop into adults
  ; [DEVP-01] cumulTimePupa_d: output only, never read. SIMPLIFY: not needed.
  ;           Workers and males: broodAge >= devAgeEmergingMin_d and incubation >= devIncubationEmergingTH_kJ.
  ;           Queens: devAge_Q_EmergingMin_d and devIncubation_Q_EmergingTH_kJ.
  ;           Worked example from netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris, 
  ;           with values from [SPEC-05] (incubation quota 10 / (1.5 * batchsize 12) = 0.556 kJ per day):
  ;           workers and males broodAge >= 23.8, i.e. 24, and >= 13.2 kJ. Queens broodAge >= 32 and >= 17.8 kJ.
  ;           The incubation thresholds are the quota times the minimum age, so a brood that receives the quota
  ;           every day reaches both on the same day.
  set cumulTimePupa_d cumulTimePupa_d + 1 ; potential ouput (time spent as pupa)
  ; [DEVP-02] worker emerges: adult, crop and pollen load capacity [LOAD], worker thresholds [THR], proboscis
  ;           [PROB]. Counters: TotalAdultsEverProduced (output), colony totalAdultsProduced (egg accounting
  ;           [CHK-04]) and totalWorkersProduced (never read). color: GUI only.
  if caste = "worker"
  [
    ; Development factors pupae: age & incubation:
    if cumulIncubationReceived_kJ >= [ devIncubationEmergingTH_kJ ] of OneSpecies speciesID
          and broodAge >= [ devAgeEmergingMin_d ] of OneSpecies speciesID
          [
            set stage "adult"
            set brood? false
            set color black

            let newWorkers number ; saves the cohort size
            set TotalAdultsEverProduced TotalAdultsEverProduced + number
            ask colony colonyID [set totalAdultsProduced  totalAdultsProduced + newWorkers]
            ask colony colonyID [set totalWorkersProduced  totalWorkersProduced + newWorkers]


            ; bee crop and pollen capacity based on weight using (1) linear formula (2) pollen:crop ratio from HBs in BEEHAVE, with both
            ; having an upper limit set by species-own variables.
            set cropvolume_myl   CropAndPelletSizeREP "nectar"
            set pollenPellets_g  CropAndPelletSizeREP "pollen"
            set thEgglaying      ThresholdLevelREP "eggLaying" "worker"
            set thForagingNectar ThresholdLevelREP "nectarForaging" "worker"
            set thForagingPollen ThresholdLevelREP "pollenForaging" "worker"
            set thNursing        ThresholdLevelREP "nursing" "worker"
            set glossaLength_mm  ProboscisLengthREP
          ]
  ]

  ; NOTE: in bumblebees (B. terrestris) diploid males develop into (sterile) adults (Duchateau et al. 1994)
  ; (dipl. males can also mate but these queens are not able to establish a colony (Duchateau & Marien 1995) and are removed (in QueensLeavingNestProc)
  ; [DEVP-03] male emerges (haploid or diploid): adult, counters (TotalAdultMalesEverProduced: output only).
  ;           Males get no crop, pollen load, thresholds or proboscis. They keep the egg values (0, NotSetHigh), and
  ;           they are not in the daily activity queue [MORN-08], so they never work.
  if caste = "male" ; MALE PUPAE - might develop into adult males
  [
     if cumulIncubationReceived_kJ >= [ devIncubationEmergingTH_kJ ] of OneSpecies speciesID
     and broodAge >= [ devAgeEmergingMin_d ] of OneSpecies speciesID
          [
             set brood? false
             set stage "adult"
             set color green
             let newMales number
             set TotalAdultsEverProduced TotalAdultsEverProduced + number
             set TotalAdultMalesEverProduced TotalAdultMalesEverProduced + number
             ask colony colonyID
             [
               set totalAdultsProduced totalAdultsProduced + newMales
               set totalMalesProduced  totalMalesProduced + newMales
             ]
          ]
   ]
  ; [DEVP-04] queen emerges: emergingDate for next year, drawn until it lies in (yearStart, yearStart + seasonStop]
  ;           with yearStart = 365 * ceiling (ticks / 365), the first tick of the next year.
  ;           emergingDate = yearStart + round random-normal emergingDay_mean emergingDay_sd. Each new draw uses
  ;           new random numbers. emergingDate is NotSetLow from the egg [EGGP-03], so there is at least one draw.
  ;           Worked example: netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris, columns emergingDay_mean =
  ;           91, emergingDay_sd = 28, seasonStop = 305. A queen emerging at ticks 200 (year 1): yearStart = 365,
  ;           emergingDate from 366 to 670, on average 456 (Day 91 of year 2). A draw of Day <= 0 (3.25 sd below the
  ;           mean, about 0.06 %) is repeated.
  ;           Then adult, counters (TotalAdultQueensEverProduced: output only), the colony enters
  ;           QueensProducingColoniesList (never read, SIMPLIFY: not needed), crop and pollen load [LOAD],
  ;           thresholds "youngQueen" [THR], proboscis [PROB]. The young queen stays in the colony until she leaves
  ;           the nest (QueensLeavingNestProc [GO-12], step 7).
  if caste = "queen" ; QUEEN PUPAE - might develop into adult queens
  [
     if cumulIncubationReceived_kJ >= [ devIncubation_Q_EmergingTH_kJ ] of OneSpecies speciesID
     and broodAge >= [ devAge_Q_EmergingMin_d ] of OneSpecies speciesID
          [
            let yearEndSeason (365 * ceiling (ticks / 365)) + [seasonStop] of OneSpecies speciesID ; prevent bees from setting emergingDate past the end of season
            let yearStartSeason (365 * ceiling (ticks / 365))
            while [ emergingDate <= yearStartSeason  OR emergingDate > yearEndSeason] ; add start season to the while statement
              [ set emergingDate  (365 * ceiling (ticks / 365)) ; emerging from hibernation next year on day "emergingDay_mean" (+- s.d.)
                    + round random-normal [ emergingDay_mean ] of OneSpecies speciesID ; mean
                                          [ emergingDay_sd ] of OneSpecies speciesID] ; SD
            set stage "adult"
            set brood? false
            set color red
            let newQueensProduced number
            if not member? colonyID QueensProducingColoniesList ; output    ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
              [ set QueensProducingColoniesList lput colonyID QueensProducingColoniesList ]
            set TotalAdultsEverProduced TotalAdultsEverProduced + number
            set TotalAdultQueensEverProduced TotalAdultQueensEverProduced + number
            ask colony colonyID
            [
              set totalQueensProduced totalQueensProduced + newQueensProduced
              set totalAdultsProduced  totalAdultsProduced + newQueensProduced
            ]
            set cropvolume_myl   CropAndPelletSizeREP "nectar"
            set pollenPellets_g  CropAndPelletSizeREP "pollen"
            set thEgglaying      ThresholdLevelREP "eggLaying" "youngQueen"
            set thForagingNectar ThresholdLevelREP "nectarForaging" "youngQueen"
            set thForagingPollen ThresholdLevelREP "pollenForaging" "youngQueen"
            set thNursing        ThresholdLevelREP "nursing" "youngQueen"
            set glossaLength_mm ProboscisLengthREP
          ]
   ]
   ; [DEVP-05] assertion: a pupa with caste "undefined" (larvae get their caste at larval day 3 [DEVL-02])
   if caste = "undefined" [ AssertionProc "Assertion violated: undefined caste! (Development_PupaeProc)" ]
end

; *******************************************************************************

; ===============================================================================
; [CAST] DetermineCaste_REP
; Called by: Development_LarvaeProc [DEVL-02], for a female larva at larval day 3
; Context:   bee (larva). whoCol is its own colonyID.
; Purpose:   caste of a female larva: queen if she is heavy enough AND her colony produces queens, else worker.
; Translate: yes
; ===============================================================================
to-report DetermineCaste_REP [ whoCol ]
  ; [CAST-01] queen if weight_mg >= dev_Q_DeterminationWeight_mg and queenProduction? of the colony [QPD].
  ;           NOTE: dev_Q_DeterminationWeight_mg is 0 for all species in netlogo/_SYSTEM_BumbleSpecies_UK_01.csv
  ;           (column dev_Q_DeterminationWeight_mg), so the weight criterion has no effect: once the colony
  ;           produces queens, EVERY female larva becomes a queen larva (finding 40, see
  ;           trans/netlogo-findings.md#finding-40).
  let mycaste "worker" ; bee will develop into a worker, unless it becomes a queen
  ; it will be a queen if individual weight and colony conditions for becoming a queen are both fulfilled:
  if (weight_mg >= [ dev_Q_DeterminationWeight_mg ] of OneSpecies speciesID ; individual criterion
    and [ queenProduction? ] of colony whoCol = true)                        ; colony criterion
    [ set mycaste "queen" ]
  report mycaste
end

; *******************************************************************************

; ===============================================================================
; [DEVL] Development_LarvaeProc
; Called by: DevelopmentProc [DEV-03]
; Context:   bee (larva). whoCol is its own colonyID.
; Purpose:   caste determination of female larvae at larval day 3, and pupation once the larva is old enough,
;            incubated enough and heavy enough.
; Translate: yes
; ===============================================================================
to Development_LarvaeProc [ whoCol ] ; procedure checks if larvae develop into pupa
  ; Development factors larva: age, incubation and weight - option to develop into queen!
  ; [DEVL-01] cumulTimeLarva_d: days as larva, read by [DEVL-02] and [QPD-01].
  set cumulTimeLarva_d cumulTimeLarva_d + 1
  ; [DEVL-02] a female larva (caste "undefined") gets her caste [CAST] on the evening when cumulTimeLarva_d becomes
  ;           dev_larvalAge_QueenDetermination_d (3, [SPEC-05]), independent of how long she was an egg. Males have
  ;           their caste from the egg [EGGP-01]. color: GUI only. A pupation check follows in the same evening.
  ;           Worked example (egg hatched at the minimum broodAge 5, devAgeHatchingMin_d in
  ;           netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris): laid on day L, larva in the evening of
  ;           day L + 4, larval day 3 and caste in the evening of day L + 7 (broodAge 8).
  if caste = "undefined" and cumulTimeLarva_d = [ dev_larvalAge_QueenDetermination_d ] of OneSpecies speciesID ; age of determination is independent of of time spent as egg
  [
    set caste DetermineCaste_REP whoCol ; this reporter-procedure determines the caste
    if caste = "queen" [ set color orange ]
    if caste = "undefined" [ AssertionProc "Assertion violated: undefined caste! (Development_LarvaeProc)" ]
  ]

  ; [DEVL-03] pupation of workers and males: incubation >= devIncubationPupationTH_kJ, broodAge >= devAgePupationMin_d,
  ;           weight >= devWeightPupationMin_mg. Queens: the _Q_ values. A larva with caste "undefined" cannot pupate.
  ;           NOTE: the condition mixes "or" and "and" without brackets. NetLogo gives "and" and "or" the same
  ;           precedence and evaluates from left to right, so it means (worker or male) and incubation and age and
  ;           weight, as intended. In Go "&&" binds tighter than "||": the brackets around (worker || male) are
  ;           required (finding 41, see trans/netlogo-findings.md#finding-41). The only such condition in the model.
  ;           Counter: colony totalPupaeProduced (never read). color: GUI only.
  ;           Worked example from netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris, with [SPEC-05] and full
  ;           food and incubation, egg laid on day L: workers broodAge >= 12.9, i.e. 13 (evening L + 12), weight
  ;           >= 62.4 mg (reached after 6 feedings, [WGAIN-01]; the larva is fed from the evening L + 5 on [FEED],
  ;           so by L + 12 it has 8 feedings and 234 mg), incubation >= 7.17 kJ. Queens broodAge >= 17
  ;           (evening L + 16), >= 590 mg (after 10 feedings), >= 9.44 kJ.
  if caste = "worker" or caste = "male"  ; larvae develop into pupae as soon as they  1) received enough incubation, and 2) they are old enough and 3.) heavy enough
     and cumulIncubationReceived_kJ >= [ devIncubationPupationTH_kJ ] of OneSpecies speciesID
     and broodAge >= [ devAgePupationMin_d ] of OneSpecies speciesID
     and weight_mg >= [ devWeightPupationMin_mg ] of OneSpecies speciesID
  [
    set stage "pupa"
    set color brown
    if ploidy = 1 [ set color grey - 2 ]
    let memoNumber number
    ask colony colonyID [set totalPupaeProduced  totalPupaeProduced + memoNumber]
  ]

  if caste = "queen" ;
     and cumulIncubationReceived_kJ >= [ devIncubation_Q_PupationTH_kJ ] of OneSpecies speciesID
     and broodAge >= [ devAge_Q_PupationMin_d ] of OneSpecies speciesID
     and weight_mg >= [ devWeight_Q_PupationMin_mg ] of OneSpecies speciesID
  [
    set stage "pupa"
    set color red
    let memoNumber number
    ask colony colonyID [set totalPupaeProduced  totalPupaeProduced + memoNumber]
  ]
end

; *******************************************************************************

; ===============================================================================
; [DEVE] Development_EggsProc
; Called by: DevelopmentProc [DEV-03]
; Context:   bee (egg)
; Purpose:   an egg hatches into a larva once it is old enough and has received enough incubation. Eggs are not fed,
;            they keep devWeightEgg_mg.
; Translate: yes
; ===============================================================================
to Development_EggsProc  ; ; procedure checks if eggs develop into larvae
 ; [DEVE-01] broodAge >= devAgeHatchingMin_d and incubation >= devIncubationHatchingTH_kJ. cumulTimeEgg_d: output only,
 ;           never read (SIMPLIFY: not needed). Counter: colony totalLarvaeProduced (never read). color: GUI only.
 ;           Worked example from netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris, column
 ;           devAgeHatchingMin_d = 5, with [SPEC-05]: broodAge >= 5 and >= 2.78 kJ. An egg laid on day L hatches at
 ;           the earliest in the evening of day L + 4.
 set cumulTimeEgg_d cumulTimeEgg_d + 1
 if cumulIncubationReceived_kJ >= [ devIncubationHatchingTH_kJ ] of OneSpecies speciesID
    and broodAge >= [ devAgeHatchingMin_d ] of OneSpecies speciesID
    [
      set stage "larva"
      set color white
      if ploidy = 1 [ set color yellow ]  ; male larvae are represented by yellow bars on the interface
      let memoNumber number
      ask colony colonyID [set totalLarvaeProduced  totalLarvaeProduced + memoNumber]
    ]
end


; *******************************************************************************

; ===============================================================================
; [MORB] MortalityBroodProc
; Called by: Go [GO-16], every evening after DevelopmentProc
; Context:   observer
; Purpose:   brood that is older than the maximum age of its stage dies, and after the competition point all eggs
;            die. Each death is counted in one brood death counter of the colony (egg accounting [CHK-04]).
;            Food shortage kills only indirectly: a larva that stays too light cannot pupate and dies of age.
; Translate: yes
; ===============================================================================
to MortalityBroodProc
  ; Duchateau & Velthuis 1988: "At the end of the colony development the third important phase sets in with the start of worker oviposition and of mutual
  ;                             overt aggression between the workers and between the workers and their queen. In this ultimate phase of the colony development most of the eggs
  ;                             and larvae from queen and workers will not survive to adulthood due to the aggressive interactions and to reciprocal oophagy (SLADEN, 1912;
  ;                             RICHARDS, 1977; VAN DOORN & HERINGA, 1986; own observations)."

 ; [MORB-01] to [MORB-04] in this order for each bee. DieProc ends the bee's code (finding 28, see
 ;           trans/netlogo-findings.md#finding-28), so a bee is counted only once. In Go: return after the death.
 ;           ORDER of the bees: irrelevant. Each bee changes only itself and the counters of its colony (sums).
 ;           Worked example of the maximum ages from netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris,
 ;           with minToMaxFactor = 2 ([SPEC-05]): eggs devAgeHatchingMax_d = 5 * 2 = 10, larvae devAgePupationMax_d
 ;           = 12.9 * 2 - 5 = 20.8, pupae devAgeEmergingMax_d = 23.8 * 2 - 12.9 = 34.7. Queen larvae 17 * 2 - 5 = 29,
 ;           queen pupae 32 * 2 - 17 = 47. All compared with broodAge, i.e. the age since the egg was laid.
 ask bees
 [
   let memoNumber number ; (either 1 or cohort size)
   ; [MORB-01] egg older than devAgeHatchingMax_d (it has not received enough incubation to hatch [DEVE-01]):
   ;           counted as eggDeathsIncubation.
   if stage = "egg" and broodAge > [ devAgeHatchingMax_d ] of OneSpecies speciesID
   [
     ask colony colonyID [ set eggDeathsIncubation  eggDeathsIncubation + memoNumber]
     DieProc "Egg: broodAge > devAgeHatchingMax_d"
   ]
   ; [MORB-02] larva older than the maximum pupation age of its caste (queens: devAge_Q_PupationMax_d, all others:
   ;           devAgePupationMax_d). The cause is the smaller of relative weight and relative incubation (relative to
   ;           the pupation thresholds): larvaDeathsWeight or larvaDeathsIncubation.
   ;           NOTE: if both are equal and < 1, NEITHER counter is increased, and the egg accounting of the colony
   ;           fails at its death [CHK-04]. Both are ratios of continuous values, so this is practically impossible.
   ;           Assertion: both >= 1 (the larva would have pupated in DevelopmentProc this evening [DEVL-03]).
   if stage = "larva"
     [
      if ((caste = "worker" or caste = "male" or caste = "undefined") and  broodAge > [ devAgePupationMax_d] of OneSpecies speciesID )
       or (caste = "queen" and  broodAge > [ devAge_Q_PupationMax_d] of OneSpecies speciesID )
       [
         ; Get relative incubation and weights (relative to minimum target required for developing into the next stage).
         let relativeIncub  -1
         let relativeWeight -1
         ifelse caste = "queen"
           [
             set relativeWeight (weight_mg / [ devWeight_Q_PupationMin_mg ] of OneSpecies speciesID)
             set relativeIncub  (cumulIncubationReceived_kJ / [ devIncubation_Q_PupationTH_kJ ] of OneSpecies speciesID)
           ]
           [
             set relativeWeight (weight_mg / [ devWeightPupationMin_mg ] of OneSpecies speciesID)
             set relativeIncub  (cumulIncubationReceived_kJ / [ devIncubationPupationTH_kJ ] of OneSpecies speciesID)
           ]
         ; Record the outputs: number of bees that die due to relative weight/incubation received is less than 1
         if relativeWeight < 1 AND relativeWeight < relativeIncub [ ask colony colonyID [set larvaDeathsWeight  larvaDeathsWeight + memoNumber] ]
         if relativeIncub  < 1 AND relativeIncub < relativeWeight [ ask colony colonyID [set larvaDeathsIncubation  larvaDeathsIncubation + memoNumber] ]
         if relativeWeight >= 1 AND relativeIncub >= 1 [ AssertionProc "Neither Weight or Incubation reason for death: MortalityBroodProc (1)"]
         DieProc "Larva: broodAge > max. pupation age"
       ]
     ]
   ; [MORB-03] pupa older than the maximum emerging age of its caste: pupaDeathsIncubation (pupae are not fed, so
   ;           only the incubation can be missing). Assertion: a pupa with caste "undefined".
   if stage = "pupa"
     [
       if caste = "undefined" [ AssertionProc "Pupa with undefined caste (MortalityProc)!" ]
       if ((caste = "worker" or caste = "male") and  broodAge > [ devAgeEmergingMax_d ] of OneSpecies speciesID )
       or (caste = "queen" and  broodAge > [ devAge_Q_EmergingMax_d ] of OneSpecies speciesID )
       [
         ask colony colonyID ; as pupae are not fed, they died due to lack of incubation
               [ set pupaDeathsIncubation  pupaDeathsIncubation + memoNumber ]
         DieProc "Pupa: broodAge > max. emerging age"
       ]
     ]
   ; [MORB-04] after the competition point (ticks > competitionPointDate [CPD]) every egg of the colony dies, also
   ;           the eggs laid today: broodDeathsCP. An egg that died in [MORB-01] is already gone.
   ;           colonyID >= 0: adults without colony (hibernating or searching queens) are skipped, brood always has
   ;           a colony.
   if colonyID >= 0 and ticks > [ competitionPointDate ] of Colony colonyID   ; development of eggs into larvae only possible before CP! (Duchateau & Velthuis 1988)
   [
      if stage = "egg"
      [
        ask colony colonyID [set broodDeathsCP  broodDeathsCP + memoNumber]
        DieProc "Egg: CP!"
      ]
   ]
 ]
end

; *******************************************************************************

; ===============================================================================
; [DIE] DieProc
; Called by: many procedures, always by the dying agent itself
; Context:   bee, colony or badger
; Purpose:   removes an agent. causeOfDeath is only printed for badgers, it is not counted.
;            NOTE: die ends the agent's execution at once. Commands after DieProc in the calling block are not run
;            for this agent. In Go: return from the calling code (finding 28, see trans/netlogo-findings.md#finding-28).
; Translate: yes
; ===============================================================================
to DieProc [ causeOfDeath ] ; calls the actual "die" command for all biologically relevant agents and keeps track of all their deaths
 ; [DIE-01] bee: TotalBeesEverDied + number, remove from ActiveBeesSortedList (the daily activity queue), die
 if breed = bees
  [
    set TotalBeesEverDied TotalBeesEverDied + number
    ; Remove dying bees from the ActiveBeesSortedList:
    if member? who ActiveBeesSortedList       ; CAUTION: Netlogo 'member?'-command is CASE SENSITIVE!!!
     [
       set ActiveBeesSortedList filter [? != who] ActiveBeesSortedList ]
       die
     ]
 ; [DIE-02] colony: becomes a deadCol, colonyDeathDay = ticks. The store bars die (GUI). size, label, color,
 ;           shape, ht: GUI only. In Go: record the colony's data and delete it (decision E in trans/data-model.md,
 ;           finding 9, see trans/netlogo-findings.md#finding-9).
 if breed = colonies
  [
    ; instead of removing colony, change breed to deadCol
                   ; also kill store bars and change agent into a small white dot on the 2D view
    ask storebars with [ storeColonyID = [who] of myself ] [ die ]
    set breed deadCols
    set size 1
    set label ""
    set color white
    set shape "circle"
    set colonyDeathDay ticks
    if not showDeadCols? [ ht ]
 ]

 ; [DIE-03] badger: print the cause, die
 ; [DIE-04] assertion: only a dead colony reaches this line (bees and badgers have died above)
 if breed = badgers
  [
    output-show causeOfDeath
    die
  ]

 if breed != deadCols [ AssertionProc "Zombie alarm in DieProc" ] ; only dead colonies are supposed to survive DieProc
end

;;;; *******************************************************************************

; ===============================================================================
; [CHK] CheckNumbersProc
; Called by: UpdateMorning_Proc [MORN-12], after UpdateColoniesProc
; Context:   observer
; Purpose:   assertions on the bee numbers, BUT ALSO sets the daily totals TotalEggs ... TotalAdults and resets
;            TotalForagingTripsToday (finding 39, see trans/netlogo-findings.md#finding-39).
; Translate: yes, the totals as model state, the checks as panics.
; ===============================================================================
to CheckNumbersProc

  ; [CHK-01] assertion: initial queens + bees ever produced - bees ever died = bees alive (sums of number).
  ;          Initial queens as in CreateInitialQueensProc: round (number * InitialQueensModifierBehaviorSpace).
  ;          Worked example from netlogo/_SYSTEM_Example_Farm_Parameters.csv, columns
  ;          BeeSpeciesInitialQueensListAsString = "B_terrestris 500" and InitialQueensModifierBehaviorSpace = 1:
  ;          500 initial bees.
  ;          TotalBeesEverProduced grows only by laid eggs (EggsParameterSettingProc). The copies of emerging
  ;          queens [EMER-01] do not count, the sum of number does not change there.
  let totalInitalBees 0
  foreach BeeSpeciesInitialQueensList   ; e.g. [["B_hortorum" 100] ["B_terrestris" 500]]
    [ set totalInitalBees totalInitalBees + round (item 1 ? * InitialQueensModifierBehaviorSpace)]

  let totalBeesPresent sum [ number ] of bees

  if totalInitalBees + TotalBeesEverProduced - TotalBeesEverDied != totalBeesPresent
  [ AssertionProc "Error in number of bees ever produced/died! (CheckNumbersProc)" ]

  ; [CHK-02] daily totals. TotalEggs, TotalLarvae, TotalPupae, TotalAdultWorkers, TotalAdultMales: sums of the
  ;          colony statistics of this morning [UCOL-06]. TotalAdultQueens, TotalAdults: sums over all bees
  ;          (also queens without colony and hibernating queens).
  ;          Read by: UpdateSeasonalEventsProc of the NEXT morning (TotalEggs + TotalLarvae + TotalPupae = 0, it runs
  ;          before this procedure [MORN-06]), plots and BehaviorSpace. A BehaviorSpace metric such as TotalEggs
  ;          therefore shows the MORNING value of the day.
  ;          TotalForagingTripsToday = 0: start of the daily count, incremented in ForagingProc (step 6) and
  ;          plotted in OutputDailyProc in the evening.
  set TotalEggs sum [ allEggs ] of Colonies
  set TotalLarvae sum [ allLarvae ] of Colonies
  set TotalPupae sum [ allPupae ] of Colonies
  set TotalAdultWorkers sum [ allAdultWorkers ] of Colonies
  set TotalAdultQueens sum [ number ] of bees with [ stage = "adult" and caste = "queen" ] ; total adult queens, (not necessarily member of a colony!)
  set TotalAdultMales sum [ allAdultMales ] of Colonies
  set TotalAdults sum [ number ] of bees with [ stage = "adult" ]                          ; total adults, including queens (not necessarily member of a colony!)
  set TotalForagingTripsToday 0

  ; [CHK-03] assertion: the colony sums equal the sums over all bees. Holds because every brood, adult worker and
  ;          adult male has a living colony: a colony dies only when no bee with its colonyID is left [UCOL-11].
  if TotalEggs != sum [ number ] of bees with [ stage = "egg" ]
     or TotalLarvae != sum [ number ] of bees with [ stage = "larva" ]
     or TotalPupae != sum [ number ] of bees with [ stage = "pupa" ]
     or TotalAdultWorkers != sum [ number ] of bees with [ caste = "worker" and  stage = "adult" ]
     or TotalAdultMales != sum [ number ] of bees with [ stage = "adult" and caste = "male" ]
  [ AssertionProc "Error in total numbers of bees! (CheckNumbersProc)" ]

  ; [CHK-04] on day 364 only:
  ;          - colony check: every colony ever produced has died, counted in [UCOL-11]. Holds only if all colonies
  ;            are dead by day 364. The end of season (seasonStop 305 for all species, [MORN-06]) kills all
  ;            non-hibernating bees, and their colonies die in [UCOL-11] of the same morning. A species with
  ;            seasonStop >= 364 would violate the assertion.
  ;          - egg accounting per dead colony: every egg ever laid became an adult or is counted in one of the
  ;            brood death counters. With KeepDeadColonies? TRUE also the dead colonies of earlier years are
  ;            checked again. In Go: checked once at the death of each colony (decision E in trans/data-model.md).
  ;          ORDER: irrelevant, only checks.
  if day = 364
  [
    let colCheck TotalColoniesEverProduced - (ColonyDeathsEndSeason + ColonyDeathsNoBees)
    if colCheck != 0 [AssertionProc "Colonies produced cannot be accounted for"]
    ask deadCols
    [
       let eggcheck totalEggsProduced - (totalAdultsProduced
                                       + broodDeathsEnergyStores
                                       + broodDeathsNoAdults
                                       + broodDeathsCP
                                       + broodDeathEndSeason
                                       + broodDeathBadger
                                       + eggDeathsIncubation
                                       + larvaDeathsIncubation
                                       + larvaDeathsWeight
                                       + pupaDeathsIncubation
                                       )
     if eggcheck != 0 [AssertionProc (word "Dead Colony " who " cannot account for all eggs produced" eggcheck)]
    ]
  ]
end

;;;; *******************************************************************************

; ===============================================================================
; [STEG] StimEgglayingREP
; Called by: ActivityProc [ACT-02]
; Context:   colony
; Purpose:   egg-laying stimulus of the colony, 0 or 1.
; Translate: yes
; ===============================================================================
to-report StimEgglayingREP
  ; calculates the stimulus for egg laying within a colony
  ; [STEG-01] 1 if (pollenStore_g > minPollenStore_g and no eggs and no larvae) or allAdults > 1.
  ;           allEggs, allLarvae and allAdults are this morning's counts [UCOL-06]: eggs laid today do not count.
  ;           First part, the founding phase: the queen lays her next batch only when the previous brood has
  ;           pupated and the pollen store is above its minimum [SPEC-07].
  ;           Worked example from netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris, columns
  ;           devWeightPupationMin_mg = 62.4, batchsize = 12, pollenToBodymassFactor = 1:
  ;           minPollenStore_g = 0.5 * 0.001 * 62.4 * 12 / 1 = 0.3744 g.
  ;           Second part: the comment says "at least 1 worker", but allAdults counts every adult of the colony: the
  ;           queen herself, males, young queens and a Psithyrus queen (finding 45, see
  ;           trans/netlogo-findings.md#finding-45).
  ;           The energy store is not checked here. EgglayingProc checks both stores against the cost [EGG-02].
  let egglayingStim 0
  if ((pollenStore_g > [ minPollenStore_g ] of oneSpecies speciesIDcolony
       and (allEggs + allLarvae) = 0))
     or allAdults > 1 ; i.e. if at least 1 worker is present
   [ set egglayingStim  1 ]
  report egglayingStim
end

; *******************************************************************************

; ===============================================================================
; [STNU] StimNursingREP
; Called by: ActivityProc [ACT-02]
; Context:   colony
; Purpose:   nursing (incubation) stimulus of the colony, 0 or 1: 1 while the brood has received less heat today
;            than it needs.
; Translate: yes
; ===============================================================================
to-report StimNursingREP      ; asked by colony
  ; [STNU-01] need = devQuotaIncubationToday_kJ [SPEC-05] * (allEggs + allLarvae + allPupae), this morning's counts
  ;           [UCOL-06]. 1 if the need is larger than summedIncubationToday_kJ, which is reset every morning
  ;           [UCOL-05] and increased by BroodIncubationProc [INC-02].
  ;           Once 0, the stimulus stays 0 for the rest of the day: the need is fixed for the day, the summed heat
  ;           only grows. A colony without brood this morning has the stimulus 0 all day.
  ;           Worked example from netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris, column batchsize = 12:
  ;           quota 10 / (1.5 * 12) = 0.556 kJ per brood and day. 12 eggs need 6.67 kJ today.
  ;           SIMPLIFY: nursingStim is set to 0 twice.
  ; if the energy required for incubation today (devQuotaIncubationToday_kJ), which is the average energy required per day
  ; for an individual (devQuotaIncubationToday_kJ) times the individual brood (allEggs + allLarvae + allPupae) is smaller then
  ; the incubation actually received today (), then the stimulus to nurse (nursingStim) is set to 1 or otherwise to 0.

 let nursingStim 0
 let incubationRequiredToday_kJ [ devQuotaIncubationToday_kJ ]  of Onespecies speciesIDcolony * (allEggs + allLarvae + allPupae) ; approx. incubation required for whole brood nest today
 set nursingStim 0
 if incubationRequiredToday_kJ > summedIncubationToday_kJ [ set nursingStim 1 ] ; bees will try to incubate brood nest, until requirements for today are fulfilled
 report nursingStim
end

; *******************************************************************************

; ===============================================================================
; [STNE] StimForagingNectarREP
; Called by: ActivityProc [ACT-02]
; Context:   colony
; Purpose:   nectar foraging stimulus of the colony, 0 or 1. Also SETS the colony's ideal energy store.
; Translate: yes
; ===============================================================================
to-report StimForagingNectarREP ; asked by colony
  ; [STNE-01] idealEnergyStore_kJ = 6 * energyNeedToday_kJ [NEED-01] * 5 d + 20 kJ, stored in the colony. Read by
  ;           FeedLarvaeProc [FEED-01] and by the foraging (step 6). It is set at every turn of a bee of the colony,
  ;           also at night, and energyNeedToday_kJ does not change during the day, so it holds today's value from
  ;           the first turn on. At least 20 kJ, so there is no division by 0 and the assertion is never violated.
  ;           Worked example with energyNeedToday_kJ = 0.65472 kJ from [NEED-01]: 6 * 0.65472 * 5 + 20 = 39.64 kJ.
  ; [STNE-02] 1 if (ideal - energyStore_kJ) / ideal > 0.005, i.e. the store is below 99.5 % of the ideal store
  ;           (worked example: below 39.44 kJ).
  ; [STNE-03] 0 outside the foraging period: Daytime_s (the personalTime_s of the bee whose turn it is, [GO-09])
  ;           before Sunrise_s (8:00, [PAR-03]) or after Sunrise_s + DailyForagingPeriod_s [MORN-04]. Both limits
  ;           belong to the period.
  ;           Worked example: Weather = "Constant 8 hrs" in netlogo/_SYSTEM_Example_Farm_Parameters.csv: foraging
  ;           from 8:00 (28800 s) to 16:00 (57600 s).
  let storeSize_d 5
  let minNectarStore_kJ 20
  let nectarStimTH  0.005 ; heuristically determined
  let idealEnergyFactor 6 ; heuristically determined
  set idealEnergyStore_kJ idealEnergyFactor * energyNeedToday_kJ * storeSize_d + minNectarStore_kJ
  if idealEnergyStore_kJ < 0 [ AssertionProc "Negative idealEnergyStore_kJ! (StimForagingNectarREP)" ]
  let nectarStim (idealEnergyStore_kJ - energyStore_kJ) / idealEnergyStore_kJ
  ifelse nectarStim > nectarStimTH
    [ set nectarStim 1 ]
    [ set nectarStim 0 ]
  if (Daytime_s < Sunrise_s) or (Daytime_s > Sunrise_s + DailyForagingPeriod_s)   ; foraging only during daytime
    [ set nectarStim 0 ]
  report nectarStim
 end

; *******************************************************************************

; ===============================================================================
; [STPO] StimForagingPollenREP
; Called by: ActivityProc [ACT-02]
; Context:   colony
; Purpose:   pollen foraging stimulus of the colony, 0 or 1. Also SETS the colony's ideal pollen store.
; Translate: yes
; ===============================================================================
to-report StimForagingPollenREP ; asked by colony
  ; [STPO-01] idealPollenStore_g = pollenNeedLarvaeToday_g [NEED-01] * 5 d + minPollenStore_g [SPEC-07], stored in
  ;           the colony, read as in [STNE-01]. minPollenStore_g > 0 for all species, so there is no division by 0.
  ;           The assertion text says "kJ", the unit is g (text only).
  ;           Worked example with pollenNeedLarvaeToday_g = 0.1056 g from [NEED-01] and minPollenStore_g = 0.3744 g
  ;           [STEG-01]: 0.1056 * 5 + 0.3744 = 0.9024 g.
  ; [STPO-02] 1 if the store is below 99.5 % of the ideal store (worked example: below 0.8979 g).
  ; [STPO-03] 0 outside the foraging period, as [STNE-03].
  let storeSize_d 5
  let pollenStimTH  0.005 ; heuristically determined
  set idealPollenStore_g pollenNeedLarvaeToday_g * storeSize_d + [ minPollenStore_g ] of oneSpecies speciesIDcolony
  if idealPollenStore_g < 0 [ AssertionProc "Negative idealPollenStore_kJ! (StimForagingPollenREP)" ]
  let pollenStim (idealPollenStore_g - pollenStore_g) / idealPollenStore_g
  ifelse pollenStim > pollenStimTH
    [ set pollenStim 1 ]
    [ set pollenStim 0 ]
  if (Daytime_s < Sunrise_s) or (Daytime_s > Sunrise_s + DailyForagingPeriod_s)    ; foraging only during daytime
    [ set pollenStim 0 ]
  report pollenStim
end

; *******************************************************************************

; ===============================================================================
; [ACT] ActivityProc
; Called by: Go [GO-09], once per turn of a bee in the event loop
; Context:   bee (an active adult worker or queen from ActiveBeesSortedList)
; Purpose:   the bee chooses ONE task by comparing the stimuli of her colony with her thresholds [THR], and does the task.
;            Every task increases her personalTime_s.
; Translate: yes
; ===============================================================================
to ActivityProc
  ; [ACT-01] default: resting for 30 min. A queen without colony (searching a nest site) can only rest, and
  ;          [GO-10] then ends her day.
  let break_s 0.5 * 3600 ; time a bee spents resting
  set activity "resting"
  if colonyID >= 0  ; only colony members can engage in tasks
  [
   ; [ACT-02] the colony computes its four stimuli now, from the state at this moment: stores, today's summed
   ;          incubation (egg heating), and Daytime_s = personalTime_s of this bee [GO-09]. They are computed again at every turn,
   ;          because stores and incubation change during the day. Side effect: [STNE-01] and [STPO-01] set the
   ;          colony's ideal stores.
   ;          ORDER of the four: irrelevant, no reporter reads what another one sets.
   ;          SIMPLIFY: the four colony variables stim... are read only here, local values would do.
   ask Colony colonyID  ; the stimuli in a bees' colony are determined
     [
       set stimEgglaying StimEgglayingREP
       set stimNectarForaging StimForagingNectarREP
       set stimPollenForaging StimForagingPollenREP
       set stimNursing StimNursingREP
     ]

  ; [ACT-03] four separate "if" with strict ">": the LAST matching task wins (finding 11, see
  ;          trans/netlogo-findings.md#finding-11). Precedence: nectar foraging, pollen foraging, nursing, egg
  ;          laying. In Go: four separate ifs, no "else if".
  ;          All stimuli are 0 or 1. A threshold below 1 therefore means "when the stimulus is 1", NotSetHigh means
  ;          never. With the thresholds of [THR]:
  ;          worker (nectar 0.9, pollen 0.9, nursing 0.9, egg laying never): forages while a store is low in the
  ;            foraging period, otherwise nurses while the brood needs heat, otherwise rests.
  ;          "QueenInitiationPhase" (0.7, 0.7, 0.5, 0.1): foraging before nursing before egg laying.
  ;          "QueenSocialPhase" (never, never, 0.9, 0): nursing before egg laying.
  ;          "youngQueen" (all never): rests in 30 min steps all day, until she leaves the nest in the evening
  ;            [GO-12]. SIMPLIFY: her turns change only her personalTime_s.
  ;          "Psith" (never, never, never, 0.2): only egg laying.
  ;          NOTE: outside the foraging period both foraging stimuli are 0 [STNE-03]. Bees wake up between 0:00 and
  ;          0:30 [MORN-08]. A queen with egg-laying stimulus 1 whose brood needs no more heat today lays her batch
  ;          at one of her turns before 8:00, and egg laying takes 24 h [EGG-03]: she does nothing else that day.
  ;          Because nursing comes after egg laying, a queen (nursing threshold 0.5 or 0.9) lays eggs only when the
  ;          nursing stimulus is 0, and it stays 0 for the rest of the day [STNU-01]. Eggs therefore get no heat on
  ;          the day they are laid (finding 46, see trans/netlogo-findings.md#finding-46).
  ; if a colony-specific stimulus exceeds the individual threshold, "activity" of the bee is set to this particular task,
  ; tasks are ordered by their importance:
  if [ stimEgglaying ] of Colony colonyID > thEgglaying [ set activity "egglaying" ]
  if [ stimNursing ] of Colony colonyID > thNursing [ set activity "nursing" ]
  if [ stimPollenForaging ] of Colony colonyID > thForagingPollen [ set activity "pollenForaging" ]
  if [ stimNectarForaging ] of Colony colonyID > thForagingNectar [ set activity "nectarForaging" ]
 ]

  ; [ACT-04] a Psithyrus queen (species "Psithyrus" in netlogo/_SYSTEM_BumbleSpecies_UK_01.csv) never nurses or
  ;          forages: these tasks become resting. With the "Psith" thresholds only egg laying can be chosen anyway.
  ;          The rule matters with the social-phase thresholds (finding 44, see trans/netlogo-findings.md#finding-44).
  if speciesName = "Psithyrus" and (activity = "nursing" or activity = "pollenForaging" or  activity = "nectarForaging")
    [ set activity "resting" ]

  ; [ACT-05] the task. activityList: GUI log, not translated.
  ;          The five "if" run one after the other, but at most one of them runs: EgglayingProc and
  ;          BroodIncubationProc do not change activity, and ForagingProc sets it only to other values (searching,
  ;          collect..., returning..., bringing..., expForaging..., checked against every "set activity" in the
  ;          code), never to "nectarForaging". In Go: a switch.
  ;          personalTime_s increases by: resting 1800 s, egg laying 24 h [EGG-03], nursing 2880 s [INC-03], foraging
  ;          the trip duration (asserted > 0 in Foraging_costs&choiceProc, step 6).

  if activity = "resting" [ set activityList lput "REST" activityList
                            set personalTime_s personalTime_s + break_s
                          ]
  if activity = "egglaying" [ set activityList lput "EGG" activityList
                              EgglayingProc
                            ]
  if activity = "nursing" [ set activityList lput "NURSE" activityList
                            BroodIncubationProc
                          ]
  if activity = "pollenForaging"
                          [ set activityList lput "P-FOR" activityList
                            ForagingProc
                          ]
  if activity = "nectarForaging"
                          [ set activityList lput "N-FOR" activityList
                            ForagingProc
                          ]
end

; *******************************************************************************

; ===============================================================================
; [EGG] EgglayingProc
; Called by: ActivityProc (step 5), when the bee's activity is "egglaying"
; Context:   bee (the mother, a queen of a colony or a Psithyrus queen in a host colony)
; Purpose:   lays one batch of eggs if the colony stores cover its cost, and takes 24 h of the mother's time.
; Translate: yes, as a function of the mother. Until step 5 it is only called by tests.
; ===============================================================================
to EgglayingProc
  ; [EGG-01] cohort-based colony: 1 cohort of batchsize eggs. Individual-based colony (cohortBased? false,
  ;          [CCOL-05]): batchsize cohorts of 1 egg.
  ;          Cost: pollen = beesInCohort * devWeightEgg_mg * pollenToBodymassFactor / 1000 g, energy = pollen *
  ;          EnergyRequiredForPollenAssimilation_kJ_per_g (6.2, [PAR-03]).
  ;          NOTE: the cost uses beesInCohort, which is 1 in an individual-based colony. Such a colony pays for one
  ;          egg and gets batchsize eggs (finding 43, see trans/netlogo-findings.md#finding-43). COLONIES_IBM is 0 in
  ;          netlogo/_SYSTEM_Parameters.csv and netlogo/_SYSTEM_Example_Farm_Parameters.csv, so by default all
  ;          colonies are cohort-based and this has no effect.
  ;          Worked example from netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris, columns batchsize = 12,
  ;          devWeightEgg_mg = 1.5, pollenToBodymassFactor = 1: 12 * 1.5 * 1 / 1000 = 0.018 g pollen and
  ;          0.018 * 6.2 = 0.1116 kJ for a batch of 12 eggs.
  ;          "mother" is the caste of the egg-laying bee. Workers never lay eggs: their egg-laying threshold is
  ;          NotSetHigh [THR], above the stimulus (0 or 1). So the worker branch in [EGG-02] is never run.
  let mother caste  ; to distinguish queen and worker laid eggs
  let newCohorts 1  ; this will later be changed for IBM colonies
  let beesInCohort [ batchsize ] of OneSpecies speciesID               ; this will later be changed for IBM colonies
  let eggWeight [devWeightEgg_mg] of OneSpecies speciesID
  let pollenToMass [pollenToBodymassFactor] of OneSpecies speciesID

  if [ cohortBased? ] of colony colonyID = false   ; i.e. IBM colonies..
    [
      set newCohorts [ batchsize ] of OneSpecies speciesID  ; .. number of "cohorts" = batchSize, as each "cohort" contains only a single bee (as IBM colony)..
      set beesInCohort 1                                    ; .. with only 1 bee in each
    ]

  ; Pollen cost is total mass of laid eggs * the conversion of pollen to bee body mass
  ; Energy cost is amount needed by female to facilitate replacement lost pollen
  let pollenCost_g   beesInCohort * eggWeight * pollenToMass / 1000
  let energyCost_kJ  pollenCost_g * EnergyRequiredForPollenAssimilation_kJ_per_g

  ; [EGG-02] only if both stores are larger than the cost (strict >). hatch: the new eggs are copies of the mother
  ;          (species, colonyID, mtDNA, alleles, spermatheca, position, ...) with new who numbers.
  ;          Ploidy: a queen lays haploid (male) eggs only AFTER the switch point (ticks > switchPointDate, so on the
  ;          day of the switch point still diploid ones), before it diploid eggs. Then [EGGP] sets the egg values.
  ;          ORDER: irrelevant, the new eggs run the block in random order, but each egg only sets itself (one-of
  ;          for the alleles draws independent random numbers). Only the who numbers follow the order.
  ;          Then the colony pays the cost.
  if [ pollenStore_g ] of colony colonyID > pollenCost_g  and [ energyStore_kJ ] of colony colonyID > energyCost_kJ
  [  ; eggs can only be laid, if enough energy and pollen is present!
    hatch newCohorts ; "hatch" command, as "create" is not possible in a turtle context
    [
      ifelse mother = "queen"
        [ ; queens can produce male and female offspring:
          ifelse ticks > [ switchPointDate ] of colony colonyID  ; after the switch point, only males are produced
            [ set ploidy 1 ]   ; 1: haploid male
            [ set ploidy 2 ]   ; 2: diploid bee (worker, queen or diploid male)
        ]
        [ ; workers can only produce male offspring:
          set ploidy 1         ; 1: haploid male
        ]
      EggsParameterSettingProc beesInCohort ; calls the procedure EggsParameterSettingProc and transfers the local variable beesInCohort
    ]

    ; Remove costs from store
    ask colony colonyID
    [
     set pollenStore_g  pollenStore_g - pollenCost_g
     set energyStore_kJ energyStore_kJ - energyCost_kJ
    ]
  ]
  ; [EGG-03] egg laying takes the rest of the day: personalTime_s + 24 h, ALSO if no eggs were laid because the
  ;          stores were too small. The bee is beyond CallItaDay_s (24 h) and does nothing else today ([GO-08]).
  set personalTime_s personalTime_s + 24 * 3600  ; will be reset on next morning!
end

; *******************************************************************************

; ===============================================================================
; [EGGP] EggsParameterSettingProc
; Called by: EgglayingProc [EGG-02], by each new egg (cohort) right after hatch
; Context:   bee (the new egg, still with all values of its mother)
; Purpose:   alleles and caste of the egg, and start values of all other bee variables.
; Translate: yes
; ===============================================================================
to EggsParameterSettingProc [ beesInCohort ]
  ; sets parameter values for new eggs
  ; alleles of the egg:
  ; [EGGP-01] alleles: one random allele of the mother (one-of allelesList, the mother's list after hatch).
  ;           Haploid egg (ploidy 1): caste "male". Diploid egg (ploidy 2): an allele from the spermatheca is put
  ;           IN FRONT (item 0 = father, item 1 = mother). Caste "undefined" (determined at larval day 3 [DEVL-02]),
  ;           or "male" (diploid male) if SexLocus? and both alleles are equal. SexLocus? is FALSE in
  ;           netlogo/_SYSTEM_Parameters.csv and netlogo/_SYSTEM_Example_Farm_Parameters.csv (column SexLocus?), so
  ;           by default there are no diploid males.
  ;           A cohort is one egg agent with number = beesInCohort: all eggs of the cohort have the same alleles.
  ;           Assertion: ploidy 1 or 2. color: GUI only.
  let shiftDrawnCohorts 1  ; (1) to show cohorts above the colony
  let myAllelesList []
  set myAllelesList fput one-of allelesList myAllelesList   ; egg gets (only) one allele from its mother
  set allelesList myAllelesList
  set caste "undefined"   ; "undefined", "queen", "worker", "male"
  ifelse ploidy = 1  ; haploid males
    [
      set color violet
      set caste "male"
    ]
    [                    ; females and diploid males:
      if ploidy != 2 [ AssertionProc "Wrong ploidy! (EggsParameterSettingProc)" ]
      set color blue
      set allelesList fput one-of spermathecaList allelesList  ; diploid bees get another allele from their father/spermatheca
      if  SexLocus? = true  ; if alleles refer to the sex locus..
          and item 0 allelesList = item 1 allelesList  ; .. and bee is homozygous..
        [ set caste "male" ]   ; .. it becomes a diploid male!
    ]
  ; [EGGP-02] number = beesInCohort, TotalBeesEverProduced + number (read by [CHK-01]).
  ; [EGGP-03] start values of an egg: stage "egg", brood? true, ages and times 0 (adultAge 0, so that it does not
  ;           grow on the evening of emergence, see [DEV-02]), weight devWeightEgg_mg, incubation 0, emergingDate
  ;           NotSetLow, thresholds "egg" (all NotSetHigh [THR]), foraging values 0, -1 or [ ], not mated, empty
  ;           spermatheca, activity "resting", personalTime_s 0.
  ;           NOT reset, kept from the mother: colonyID, speciesID, speciesName, mtDNA. Every other bee variable
  ;           is set here (checked against bees-own). activityList: GUI log, not translated.
  ;           size, shape, line thickness, heading, position (xcor, ycor), hide/show: GUI only.
  ;           Then the colony's totalEggsProduced + beesInCohort (egg accounting [CHK-04]).
  set spermathecaList [] ; eggs haven't mated yet..
  set size CohortSymbolSize
  set shape "halfline"
  __set-line-thickness 0.5
  set heading 0
  set number beesInCohort
  set TotalBeesEverProduced TotalBeesEverProduced + number
  set activity "resting"
  set adultAge 0 ; (changed from -1. To stop both brood and adultAge incrementing in tick of maturity/emergence)
  set brood? true
  set broodAge          0   ; set to 0 as eggs are created with the "hatch" command
  set cumulTimeEgg_d    0   ; Set to 0, not mother's value
  set cumulTimeLarva_d  0   ; Set to 0, not mother's value
  set cumulTimePupa_d   0   ; Set to 0, not mother's value
  set cropVolume_myl    0   ; now based on weight, has to be set on emergence
  set pollenPellets_g   0   ; now based on weight, has to be set on emergence
  set currentFoodsource -1  ; not set yet
  set nectarsourceToGoTo -1 ; not set yet
  set pollensourceToGoTo -1 ; not set yet
  set stage "egg"   ; egg, larva, pupa, adult
  set mated? false

  set thEgglaying       ThresholdLevelREP "eggLaying" "egg"
  set thForagingNectar  ThresholdLevelREP "nectarForaging" "egg"
  set thForagingPollen  ThresholdLevelREP "pollenForaging" "egg"
  set thNursing         ThresholdLevelREP "nursing" "egg"
  set activityList [ ]
  set knownMasterpatchesNectarList [ ]
  set knownMasterpatchesPollenList [ ]
  set weight_mg [ devWeightEgg_mg ] of OneSpecies speciesID
  set cumulIncubationReceived_kJ 0
  set emergingDate NotSetLow
  set expectation_NectarTrip_s 0
  set expectation_PollenTrip_s 0
  set glossaLength_mm 0
  set nectarLoadSquadron_kJ 0
  set personalTime_s 0
  set pollenForager? false
  set pollenLoadSquadron_g 0
  ; location of egg cohort on the interface is relative to its colony's location:
  if [ xcor ] of Colony colonyID - [ devAgeEmergingMin_d / 10 ] of OneSpecies speciesID > min-pxcor
    [ set xcor [ xcor ] of Colony colonyID - [ devAgeEmergingMin_d / 10 ] of OneSpecies speciesID ]
  if [ ycor ] of Colony colonyID + shiftDrawnCohorts < max-pycor
    [ set ycor [ ycor ] of Colony colonyID + shiftDrawnCohorts ]

  ifelse ShowCohorts? = false
    [ hide-turtle ]
    [ show-turtle ]
  ask colony colonyID [set totalEggsProduced  totalEggsProduced + beesInCohort]
end

; *******************************************************************************

; ===============================================================================
; [INC] BroodIncubationProc
; Called by: ActivityProc [ACT-05], when the activity is "nursing"
; Context:   bee (the nurse: a worker or a queen, or a cohort of number workers)
; Purpose:   the nurse heats the brood of her colony for 48 min. The heat is shared equally among the brood
;            individuals counted this morning and is paid from the colony's energy store.
;            "Incubation" in the model means this brood warming (bumblebees heat the brood with their flight
;            muscles). "Nursing" means only incubation: the larvae are fed separately in FeedLarvaeProc [FEED].
; Translate: yes
; ===============================================================================
to BroodIncubationProc
  ; [INC-01] heat = 2880 s * 0.000000217013888 kJ per mg and s * weight_mg * number. The constant is 12.5 kJ per g
  ;          and day (Silvola 1984, see the comments below) spread over 960 min.
  ;          Worked example (weights chosen by hand): a worker of 100 mg gives about 0.0625 kJ, a queen of 800 mg
  ;          about 0.5 kJ (exactly 0.499999998 kJ: the constant is truncated).
  ;          A cohort of number workers heats number times as much in ONE turn, so the summed heat can exceed
  ;          today's need by up to the heat of one turn [STNU-01].
  ; [INC-02] heat per brood individual = heat / (allEggs + allLarvae + allPupae) (this morning's counts [UCOL-06]),
  ;          0 if the colony had no brood this morning. Every brood agent of the colony adds this share to its
  ;          cumulIncubationReceived_kJ (a value per individual, so a cohort adds it once).
  ;          Brood laid today is not in the divisor. It gets a share only if somebody nurses after the egg laying
  ;          (finding 46, see trans/netlogo-findings.md#finding-46).
  ;          ORDER: irrelevant, each brood agent only changes itself.
  ;          The colony: summedIncubationToday_kJ + heat, energyStore_kJ - heat. The energy store can become
  ;          negative, then the colony dies the next morning [UCOL-03].
  ;          Worked example: a queen of 800 mg and 12 eggs (need 6.67 kJ, [STNU-01]): 0.5 / 12 = 0.0417 kJ per egg
  ;          and turn. The need is met after 14 turns (7 kJ), i.e. 14 * 48 min = 11.2 h.
  ; [INC-03] nursing takes 2880 s (48 min).
  ; Heinrich p. 70, Fig. 5.2: 144 tempertature recordings in 24hrs (every 10 minutes) of which ca. 48 are below optimal (20 heating periods)
  ; hence: 96 * 10 min = 960 mins heating in 20 periods = 2880s heating
  ; Silvola 1984: Queen (B. terrestris) spends ca. 10kJ/day for incubation
  ; Bombus terrestris Queen weight: mean: 0.8g (Beekman et al 1998)  (2017-03-29: HOWEVER: Silvola assumes a weight of 650mg, which should have been used here)
  ; hence: 10kJ/0.8g = 12.5 kJ/g per day provided from heating bees
  ; with 1 day = 960 minutes (16hrs) (Heinrich (see above))
  ; hence incubation energy per heating bee-mass is:
  ; 0.0130208333kJ per minute and g (or 0.000217013888 kJ per second and g)
  ; or 0.000000217013888 kJ per second and mg

 let heatingPeriod_s 2880  ; (2880s = 48 min) time spent on incubation - ca. 48 min. between foraging flights of incubating queen, Heinrich, p. 92, Fig. 5.2
 let incubationEnergy_kJ_per_mg_s 0.000000217013888 ; (better alternative: 0.00000026709?) kJ per mg heating bee-mass per second (calculation see above)
 let heatProvided_kJ heatingPeriod_s * incubationEnergy_kJ_per_mg_s * weight_mg * number ; [kJ] energy released by heating bee during an incubation phase
 let heatProvidedPerBrood_kJ 0
 if [ allEggs + allLarvae + allPupae ] of  Colony colonyID > 0
  [ set heatProvidedPerBrood_kJ heatProvided_kJ / [ allEggs + allLarvae + allPupae ] of  Colony colonyID ]   ; the amount of heat is equally distributed over the brood
 let memoColonyID colonyID
 ask bees with [ colonyID = memoColonyID and (stage = "egg" or stage = "larva" or stage = "pupa") ]
  [ set cumulIncubationReceived_kJ cumulIncubationReceived_kJ + heatProvidedPerBrood_kJ ]
 ask Colony colonyID
 [
   set summedIncubationToday_kJ summedIncubationToday_kJ + heatProvided_kJ
   set energyStore_kJ energyStore_kJ - heatProvided_kJ  ; energy spent for heating is subtracted from colonies' energy stores
 ]
 set personalTime_s personalTime_s + heatingPeriod_s  ; heating takes some time..
end

; *******************************************************************************

; ===============================================================================
; [MORN] UpdateMorning_Proc
; Called by: Go [GO-04] every morning, once in Setup at ticks = 0 [INIT-10], and VersionTestProc (not translated)
; Context:   observer (all callers are observer procedures, and CreateColoniesProc, called via [MORN-07], uses
;            the observer-only commands create-storebars and create-Colonies)
; Purpose:   everything that happens before the first bee becomes active: day of the year, foraging period,
;            flowering, end of season, emergence and colony foundation, wake-up times, crop rotation, colony
;            updates and the daily totals.
; Translate: yes, as several systems in this order. Translated in step 4a: [MORN-02] to [MORN-05], [MORN-10],
;            [MORN-12]. [MORN-07] was translated in step 3. [MORN-08] follows in step 5, [MORN-06] and
;            [MORN-09] in step 7.
; ===============================================================================
to UpdateMorning_Proc
  ; [MORN-01] stop sign for the GUI if an assertion failed. In Go assertions panic where they occur (see [GO-01]).
  if AssertionViolated [ ask patches [ set pcolor red ] user-message "Assertion violated!" ]
  ; [MORN-02] day of the year, 1 to 365 (0 only in Setup). Every year has 365 days. Models gets Day from current tick. 
  ;           Problem: show (365 mod 365) = 0 AND NOT 1, as wanted. 
  ;           Solution: The divisor 365.00000001 makes day 365 come out as 365 instead of 0 (finding 36, see
  ;           trans/netlogo-findings.md#finding-36).
  ;           Worked example (ticks chosen by hand): ticks 365 -> 365 mod 365.00000001 = 365 -> Day 365.
  ;           ticks 366 -> 0.99999999 -> Day 1. ticks 730 -> 364.99999999 -> Day 365.
  ;           Same result as ((ticks - 1) mod 365) + 1 for ticks > 0.
  set Day round (ticks mod 365.00000001)
  if ticks > 0 and (Day < 1 or Day > 365) [ AssertionProc "Error in calculation of Day! (Updates_Proc)" ]
  ; [MORN-03] date string for the interface [DATE]: not translated, no model procedure reads Date
  set Date DateREP
  ; [MORN-04] foraging period of today [FPER]. Skipped in Setup (Day = 0), so it stays 0 until day 1 (finding 4,
  ;           see trans/netlogo-findings.md#finding-4).
  if Day > 0 [ set DailyForagingPeriod_s Foraging_PeriodREP ]
  ; [MORN-05] nectar and pollen of every foodsource for today, and whether any foodsource starts or stops
  ;           flowering today [UFS]
  UpdateFoodsourcesProc
  ; [MORN-06] end of the season, killing of males, 1 January: limit of hibernating queens [SEAS]
  UpdateSeasonalEventsProc
  ; [MORN-07] queens emerge from hibernation, search nest sites and found colonies [EMER] (step 3)
  EmergenceNewQueensProc
  ; [MORN-08] wake-up time of every active adult worker and queen (also queens without a colony): personalTime_s =
  ;           GetUpTime_s + random 1800, i.e. an integer from 1 to 1800 s (GetUpTime_s = 1, [PAR-03]).
  ;           ActiveBeesSortedList: the who numbers sorted by personalTime_s, the daily activity queue (step 5).
  ;           activityList: GUI log, not translated.
  ;           ORDER: MATTERS for ties. fput in the random order of ask, then sort-by, which is stable: bees with
  ;           the same wake-up time stay in the random order of ask. In Go: shuffle, then a stable sort.
  let randomTimeToGetUp_s 1800 ; [s]
  set ActiveBeesSortedList []
  ask bees with [ (caste = "worker" or caste = "queen") and (activity != "hibernate") and stage = "adult" ]
  [
    set personalTime_s GetUpTime_s + random randomTimeToGetUp_s
    set activityList [ ]
    set ActiveBeesSortedList fput who ActiveBeesSortedList
  ]
  set ActiveBeesSortedList sort-by [[personalTime_s] of bee ?1 < [personalTime_s] of bee ?2] ActiveBeesSortedList
  ; [MORN-09] crop rotation on the last day of the year, only if CropRotationList has more than 1 item
  ;           (finding 3, see trans/netlogo-findings.md#finding-3). Step 7.
  if Day = 365 and length CropRotationList > 1 [ CropRotationProc ]
  ; [MORN-10] deaths of whole colonies, colony statistics, eusocial phase, switch point, competition point [UCOL]
  UpdateColoniesProc
  ; [MORN-11] GUI ONLY, not translated: store bars of the colonies
  UpdateColonyStoreBarsProc
  ; [MORN-12] checks the bee numbers, AND sets daily totals and resets TotalForagingTripsToday [CHK]
  ;           (finding 39, see trans/netlogo-findings.md#finding-39)
  CheckNumbersProc
end

; *******************************************************************************

; ===============================================================================
; [SEAS] UpdateSeasonalEventsProc
; Called by: UpdateMorning_Proc [MORN-06], every morning (also in Setup at Day 0, where nothing happens)
; Context:   observer
; Purpose:   end of the season per species, death of the males once all queens hibernate, and on 1 January the
;            limit of hibernating queens.
; Translate: yes
; ===============================================================================
to UpdateSeasonalEventsProc
  ; addresses seasonal events such as the species specific end of the season
  ; [SEAS-01] on Day = seasonStop of a species (305 for all 7 species in netlogo/_SYSTEM_BumbleSpecies_UK_01.csv)
  ;           every bee of this species that does not hibernate dies: workers, males, all queens with or without
  ;           colony (also young queens that have not left yet), and the brood (counted in broodDeathEndSeason).
  ;           The colonies die later this morning in [UCOL-11] (no bees left), counted as ColonyDeathsEndSeason.
  ;           ORDER: irrelevant, each bee dies independently, the colony counters are sums.
  ;           NOTE: emergence [MORN-07] runs after this procedure. A queen whose emergingDate falls on Day
  ;           seasonStop would survive it and could found a colony after the end of the season. Initial queens
  ;           cannot ([IQUE-07]: emergingDate < seasonStop), young queens can ([DEVP-04]: up to yearStart +
  ;           seasonStop), but only with a draw 7.6 standard deviations above the mean, i.e. practically never.
  ask Species
    [
      let whoSpec who

      if Day = seasonStop
      [
        ask bees with [ speciesID = whoSpec and activity != "hibernate" ]
          [
            let memoNumber number
            if brood? [ ask colony colonyID [ set broodDeathEndSeason  broodDeathEndSeason + memoNumber ] ]
            DieProc "End of season"
          ]
      ]
    ]
  ; [SEAS-02] all males (of all species) die if every queen hibernates, there is no brood, and males exist.
  ;           The totals come from two different times: TotalHibernatingQueens, TotalQueens and TotalMales from
  ;           OutputDailyProc of the previous evening [OUT-01], TotalEggs, TotalLarvae and TotalPupae from
  ;           CheckNumbersProc of the previous morning [CHK-02] (finding 39, see
  ;           trans/netlogo-findings.md#finding-39). TotalQueens and TotalMales count all stages (queen and male
  ;           brood too). Brood that emerged in the previous evening still counts as brood, so the males die at
  ;           most one day later than with current numbers.
  ;           ORDER: irrelevant.
  if TotalHibernatingQueens = TotalQueens and (TotalEggs + TotalLarvae + TotalPupae = 0) and TotalMales > 0;  i.e. kill males in autumn if all queens are in hibernation and no brood is left
    [
      ask bees with [ caste = "male" ][ DieProc "Males: all queens in hibernation!" ]
    ]
  ; [SEAS-03] on Day = 1 (ticks 1, 366, 731, ...):
  ;           PopulationSizeDay365List + the number of bees: output only (also on ticks 1, despite the name).
  ;           GUI ONLY, not translated: hibernating queens are moved to (0, 0). with-local-randomness: no effect on
  ;           the random numbers. Their position is never read (a queen gets a new one at her nest site [NEST-03]).
  ;           Limit: queensToKill = TotalHibernatingQueens (previous evening, [OUT-01]) - MaxHibernatingQueens
  ;           (10000 in netlogo/_SYSTEM_Example_Farm_Parameters.csv). While > 0, one random hibernating queen agent
  ;           dies and queensToKill - number. A cohort can remove more queens than needed.
  ;           TotalHibernatingQueensEverRemoved + queensToKill (the planned number, not the removed one): output
  ;           only.
  ;           CumulVisitsOnlyLastYear?: the visit counters of the foodsources are reset. They are read only by the
  ;           GUI and output files.
  ;           ORDER: the random choice of the queens matters only through the random numbers.
  if Day = 1
    [
      set PopulationSizeDay365List lput sum [number] of bees PopulationSizeDay365List
      with-local-randomness [ ask bees with [ caste = "queen" and activity = "hibernate" ] [ setxy 0 0 ] ]   ; hibernating queens are moved to bottem left corner to distinguish this year's and last years queens
         ; with-local-randomness: to not change sequence of random numbers, results of "Version test", 2017-04-21
      let queensToKill TotalHibernatingQueens - MaxHibernatingQueens
      if queensToKill > 0
        [
          set TotalHibernatingQueensEverRemoved TotalHibernatingQueensEverRemoved  + queensToKill
          output-print "Reduced number of hibernating queens to no more than MaxHibernatingQueens!"
        ]
      while [ queensToKill > 0 ]
      [
        ask one-of bees with [ caste = "queen" and activity = "hibernate" ] ; hibernatingQueensToBeKilled of hibernating queens are killed on 1st January
           [
             set queensToKill queensToKill - number
             DieProc "max. number of hibernating queens"
           ]
      ]
      ask foodsources
      [
        if CumulVisitsOnlyLastYear? = true
        [
          set cumulNectarVisits 0
          set cumulPollenVisits 0
        ]
      ]
    ]
end

; *******************************************************************************

; ===============================================================================
; [UFS] UpdateFoodsourcesProc
; Called by: UpdateMorning_Proc [MORN-05]
; Context:   observer
; Purpose:   every foodsource in flower today is FILLED UP to its maximum nectar and pollen, every other foodsource
;            is set to 0. Foragers deplete foodsources only within a day, nothing carries over to the next day.
;            Also the landscape totals for the plots, and the flag FoodsourcesInFlowerUpdate? for [UCOL-01].
; Translate: yes. The totals NectarAvailableTotalToday_l and PollenAvailableTotalToday_kg are only plotted, but they
;            are the first quantity of step 4 that can be compared with NetLogo.
; ===============================================================================
to UpdateFoodsourcesProc
  ; [UFS-01] reset the landscape totals and the flag
  ; updating FOODSOURCES (nectar & pollen):
  set PollenAvailableTotalToday_kg 0
  set NectarAvailableTotalToday_l 0
  set FoodsourcesInFlowerUpdate? false ; might be set true below (if true, colonies need to update their nectarInFlowerAndRangeList)
  ; [UFS-02] per foodsource:
  ;          - assertion: no flowering period across the turn of the year (startDay > stopDay).
  ;          - the flag becomes true if any foodsource starts (startDay) or stops (stopDay) flowering today.
  ;          - in flower if startDay <= Day < stopDay. stopDay is the first day AFTER flowering.
  ;          Worked example from netlogo/_SYSTEM_Flowerspecies.csv: row "Dandelion", columns startDay = 1 and
  ;          stopDay = 364: in flower on days 1 to 363, the flag is set on days 1 and 364. Row "Daisy", startDay = 1,
  ;          stopDay = 365: in flower on days 1 to 364, never on day 365. Row "Crop_Cereals", startDay = stopDay = 0:
  ;          never in flower, sets the flag only in Setup (Day = 0).
  ;          - nectar_myl and pollen_g: maximum if in flower, otherwise 0. Totals in litres and kg.
  ;          ORDER: irrelevant for the state, each foodsource only changes itself. The totals are float sums in
  ;          random order, so their last digits can differ between runs (plots only).
  ask foodsources
  [
    if startDay > StopDay ; turn of the year must not occur during the flowering period of any food source!
      [ AssertionProc "Foodsource: startDay > StopDay! (UpdateFoodsourcesProc)"  ]
    if day = startDay or day = stopDay [ set FoodsourcesInFlowerUpdate? true ] ; if true, colonies need to update their nectarInFlowerAndRangeList
    ifelse day >= startDay and day < StopDay  ; IMPRORTANT: day < StopDay  (and NOT <=) otherwise nectarInFlowerAndRangeList is not updated correctly!!
    [
       set nectar_myl nectarMax_myl
       set pollen_g pollenMax_g
    ]
    [
       set nectar_myl 0
       set pollen_g 0
    ]
    set NectarAvailableTotalToday_l NectarAvailableTotalToday_l + (nectar_myl / (1000 * 1000))
    set PollenAvailableTotalToday_kg PollenAvailableTotalToday_kg + (pollen_g / 1000)
  ]
end

; *******************************************************************************

; ===============================================================================
; [BARS] UpdateColonyStoreBarsProc
; Called by: UpdateMorning_Proc [MORN-11]
; Context:   observer
; Purpose:   GUI ONLY. Bar sizes show the stores relative to the ideal stores. Store bars of dead colonies die here.
; Translate: no
; ===============================================================================
to UpdateColonyStoreBarsProc
 ask storeBars
  [
    let nectarSizeFactor 0
    let pollenSizeFactor 0
    ifelse colony storeColonyID = nobody
     [ die ]  ; storeBars die here (and not in DieProc as not a biological agent)
     [
       ask colony storeColonyID
       [
         set nectarSizeFactor energyStore_kJ / (idealEnergyStore_kJ + 0.00001)   ; + 0.00001 to avoid division by zero
         set pollenSizeFactor pollenStore_g / (idealPollenStore_g + 0.00001)
         if nectarSizeFactor > 1 [ set nectarSizeFactor 1 ]
         if pollenSizeFactor > 1 [ set pollenSizeFactor 1 ]
       ]
     ]
    if store = "Nectar"
     [ set size maxSize * nectarSizeFactor ]
    if store = "Pollen"
     [ set size maxSize * pollenSizeFactor ]
  ]
end

; *******************************************************************************

; ===============================================================================
; [CPD] CompetitionPointDateREP
; Called by: UpdateColoniesProc [UCOL-09], once per colony, as soon as eusocialPhaseDate and queenProductionDate
;            are set
; Context:   colony
; Purpose:   day of the competition point (CP). Biologically, the CP is the day from which workers and queen
;            compete for male production: workers become aggressive, lay their own (male) eggs and eat the eggs
;            of others. The model does not simulate this behaviour, only its consequences: after the CP eggs no
;            longer develop (MortalityBroodProc) and the colony ends once no brood is left [UCOL-02].
;            The CP is linear in the delay between the first worker and the
;            first queen-destined eggs (Duchateau & Velthuis 1988, Fig. 6).
; Translate: yes
; ===============================================================================
to-report CompetitionPointDateREP
  ; determines the date of a colonies' competition point
 ; [CPD-01] y = 0.7 * (queenProductionDate - eusocialPhaseDate) + 15.5, CP = round (eusocialPhaseDate + y),
 ;          but at most eusocialPhaseDate + 45. round: .5 is rounded up.
 ;          Range: queenProductionDate >= switchPointDate - 5 >= eusocialPhaseDate - 5 ([QPD], [UCOL-08]),
 ;          so x >= -5 and the CP lies 12 to 45 days after the first worker.
 ;          Worked example (dates chosen by hand): eusocialPhaseDate 120, queenProductionDate 130: x = 10,
 ;          y = 22.5, CP = round 142.5 = 143. queenProductionDate 180: x = 60, y = 57.5, round 177.5 = 178,
 ;          178 - 120 = 58 > 45, so CP = 165.
 ;          Checked for Go: a fused multiply-add (Go may fuse 0.7 * x + 15.5 on arm64) gives the same CP for
 ;          x = -5 to 59.
 let compDate NotSetHigh
 let x queenProductionDate - eusocialPhaseDate   ; range: ca; -5..40 i.e. y ca. 12 - 43.5
 let y 0.7 * x + 15.5   ; from Duchateau & Velthuis 1988, Fig. 6
 let latestCPafter_d 45
 set compDate round (eusocialPhaseDate + y)
 if compDate - eusocialPhaseDate > latestCPafter_d
    [ set compDate eusocialPhaseDate + latestCPafter_d ]
 report compDate
end

; *******************************************************************************

; ===============================================================================
; [UCOL] UpdateColoniesProc
; Called by: UpdateMorning_Proc [MORN-10], every morning after the emergence of queens [MORN-07]
; Context:   observer
; Purpose:   per colony: range lists, deaths of whole colonies (after the competition point, empty energy store,
;            no adults left), statistics (allEggs ... larvaWorkerRatio), start of the eusocial phase, switch point,
;            competition point, death of an empty colony. On 1 January dead colonies are removed.
; Translate: yes. GUI parts (heading, label) and the patch counters nMalesProduced, nQueensProduced, nColonies
;            (never read) are not translated.
; ===============================================================================
to UpdateColoniesProc
  ; per colony, steps [UCOL-01] to [UCOL-11] in this order.
  ; ORDER of the colonies: irrelevant for the state. A colony only reads and changes itself and the bees
  ;   with its colonyID. Shared are only sums (TotalBeesEverDied, ColonyDeaths..., patch counters), the
  ;   removal from ActiveBeesSortedList in DieProc [DIE-01], and the random numbers of [UCOL-08].
  ; ORDER within a colony: MATTERS. The deaths [UCOL-02] to [UCOL-04] come before the statistics
  ;   [UCOL-06], and [UCOL-02] therefore reads the brood counts of the PREVIOUS morning (finding 37, see
  ;   trans/netlogo-findings.md#finding-37).
  ask colonies
  [
    let whoCol who
    let countBroodMort_NA 0 ;count number of brood dying through no adults left
    let countBroodMort_ES 0 ;count number of brood dying through energy stores being empty
    ; [UCOL-01] rebuild the lists of foodsources in flower and in range [FRNG] if any foodsource started or stopped
    ;           flowering today ([UFS-02]). On other days nothing in flower changes, so the lists stay valid.
    if FoodsourcesInFlowerUpdate? = true
      [ FoodsourcesInFlowerAndRangeProc ]   ; updated, if some foodsources started or stopped flowering today
    ; [UCOL-02] after the competition point (ticks > competitionPointDate) and without brood: all workers and
    ;           queens (mother queen, young queens still in the nest [GO-12], Psithyrus queen [PSI-03]) with this
    ;           colonyID and adultAge > 10 die. Still younger workers and queens die on the first morning when reaching
    ;           adultAge > 10. Males are never killed here (they keep the colony alive, finding 38, see
    ;           trans/netlogo-findings.md#finding-38).
    ;           allEggs, allLarvae, allPupae: the values of the PREVIOUS morning, they are recomputed only in
    ;           [UCOL-06] (finding 37, see trans/netlogo-findings.md#finding-37).
    ;           ORDER: irrelevant, each bee dies independently.
    if ticks > competitionPointDate ; death of colony after competition point
       and allEggs + allLarvae + allPupae = 0
       [
         ask bees with [ colonyID = whoCol and adultAge > 10 and (caste = "worker"  or caste = "queen")];  as males are outside the colony they are killed separately in UpdateSeasonalEventsProc
           [ DieProc "Colony death after CP!"]
       ]
    ; [UCOL-03] energy store empty (<= 0): ALL bees with this colonyID die, also brood and males. The brood is
    ;           counted for broodDeathsEnergyStores. The store becomes negative through feeding and incubation, or
    ;           0 through a badger [GO-17]. The colony itself dies in [UCOL-11] of the same morning.
    if energyStore_kJ <= 0
      [
        ask bees with [ colonyID = whoCol ]
        [
          if brood? = TRUE [set countBroodMort_ES countBRoodMort_ES + number]
          DieProc "Colony's energy store depleted!"
        ]
      ]
    ; [UCOL-04] no adult bee with this colonyID left (adult = brood? false, males included): all brood dies,
    ;           counted for broodDeathsNoAdults. Adult males therefore keep the brood alive (finding 38, see
    ;           trans/netlogo-findings.md#finding-38).
    if (sum [ number ] of bees with [ colonyID = whoCol and brood? = false ] = 0)
       [ ask bees with [ colonyID = whoCol ]
         [
           if brood? = TRUE [set countBroodMort_NA countBroodMort_NA + number]
           DieProc "No adult bees left!"
         ]
       ]
    ; [UCOL-05] brood death counters (for the egg accounting check [CHK-04]). summedIncubationToday_kJ: incubation
    ;           of the new day starts at 0 (read by StimNursingREP, step 5).
    set broodDeathsNoAdults       broodDeathsNoAdults + countBroodMort_NA
    set broodDeathsEnergyStores   broodDeathsEnergyStores + countBRoodMort_ES
    set summedIncubationToday_kJ  0

    ; [UCOL-06] statistics over the bees with this colonyID, after the deaths above. All sums of number.
    ;           allAdultQueens, allAdultActiveQueens, allAdultMales: brood? = false instead of stage = "adult",
    ;           the same bees ([DEV]). larvaWorkerRatio = allLarvae / allAdultWorkers, NotSetHigh without workers.
    ;           These values stay until the next morning. Procedures during the day (stimuli, incubation, egg
    ;           laying) and at the end of the day ([QPD], [UCOL-02] of the next day) read them.
    ;           Read by model procedures: allEggs, allLarvae, allPupae, allAdults, allAdultWorkers,
    ;           larvaWorkerRatio. Only output: allAdultQueens, allAdultMales (summed in [CHK-02]), colonysize,
    ;           colonyWeight_mg. SIMPLIFY: allAdultActiveQueens is never read.
    ; STATS:
    set allEggs sum [ number ] of bees with [ colonyID = whoCol and stage = "egg" ]
    set allLarvae sum [ number ] of bees with [ colonyID = whoCol and stage = "larva" ]
    set allPupae sum [ number ] of bees with [ colonyID = whoCol and stage = "pupa" ]
    set allAdults sum [ number ] of bees with [ colonyID = whoCol and stage = "adult" ]
    set allAdultWorkers sum [ number ] of bees with [ colonyID = whoCol and caste = "worker" and stage = "adult" ]
    set allAdultQueens sum [ number ] of bees with [ colonyID = whoCol and caste = "queen" and brood? = false ]
    set allAdultActiveQueens sum [ number ] of bees with [ colonyID = whoCol and caste = "queen" and activity != "hibernate" and brood? = false ]
    set allAdultMales sum [ number ] of bees with [ colonyID = whoCol and caste = "male" and brood? = false ]
    set colonysize sum [ number ] of bees with [ colonyID = whoCol ]
    ifelse allAdultWorkers > 0
      [ set larvaWorkerRatio allLarvae / allAdultWorkers ]
      [ set larvaWorkerRatio NotSetHigh ]
    set colonyWeight_mg sum [number * weight_mg] of bees with [ colonyID = whoCol ]

    ; [UCOL-07] eusocial phase: starts on the first morning with an adult worker, set only once
    ; determine eusocial phase (starts with emergence of first worker):
    if eusocialPhaseDate = NotSetHigh and allAdultWorkers > 0
      [ set eusocialPhaseDate ticks ]

    ; [UCOL-08] switch point (from then on the queen lays only haploid, i.e. male, eggs, EgglayingProc): in the
    ;           eusocial phase and with larvaWorkerRatio < LarvaWorkerRatioTH (3), the colony switches with
    ;           probability DailySwitchProbability (0.13) per day, set only once ([PAR-03]).
    ;           One random-float per colony and day while the condition holds. <= instead of < has no effect.
    ;           ORDER: irrelevant, one independent draw per colony.
    ; determine SWITCH POINT:
    if switchPointDate = NotSetHigh  ; i.e. the colony/queen hasn't switched to lay haploid eggs
    [
      if eusocialPhaseDate < NotSetHigh  ; i.e. colony is now in the eusocial phase
      and larvaWorkerRatio < LarvaWorkerRatioTH
      [
        if random-float 1 <= DailySwitchProbability   ; DailySwitchProbability affects the sex ratio: increasing it results in more males, decreasing it in more queens
        [ set switchPointDate ticks ]
      ]
    ]

    ; [UCOL-09] competition point [CPD], set once as soon as eusocialPhaseDate and queenProductionDate are set.
    ;           queenProductionDate is set at the end of a day [QPD], so the CP is set the next morning.
    ;           heading 180: GUI only.
    ; determine COMPETITION POINT and TERMINATE colony:
    if competitionPointDate = NotSetHigh
         and eusocialPhaseDate    < NotSetHigh
         and queenProductionDate  < NotSetHigh
    [ set competitionPointDate CompetitionPointDateREP ]
    if ticks >= competitionPointDate [ set heading 180 ] ; colony symbol is turned on its head after CP

    ; [UCOL-10] label: GUI only. queenright? becomes false when no mated queen with this colonyID is left, and
    ;           never true again. SIMPLIFY: queenright? is never read by a model procedure.
    ; LABELS & SIGNS:
    set label colonysize
    if count bees with [ colonyID = whoCol and caste = "queen" and mated? = true ] = 0
      [ set queenright? false ]

    ; [UCOL-11] no bee with this colonyID left (adults, brood and males): the colony dies [DIE-02].
    ;           ColonyDeathsEndSeason (Day >= seasonStop of the species, 305 for all species in
    ;           netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, column seasonStop) or ColonyDeathsNoBees: for the colony
    ;           check [CHK-04]. The patch counters nMalesProduced, nQueensProduced, nColonies are never read
    ;           (not translated).
    ;           Otherwise colonyAge + 1. SIMPLIFY: colonyAge is never read.
    ;           A colony whose bees all died in [UCOL-03] or [UCOL-04] dies here on the same morning.
    ;           A colony whose last bees die later in the day (e.g. [GO-17], [GO-15]) dies the next morning.
    ifelse count bees with [ colonyID = whoCol ] = 0
      [
        ; to diplay the production of reproductives on the map..
        let malesHere totalMalesProduced   ; ... the numer of adult males..
        let queensHere totalQueensProduced  ; .. and adult queens ever produced by this dying colony..
        ask patch-here
         [
           set nMalesProduced nMalesProduced + malesHere     ; .. is added to the total neumber of males..
           set nQueensProduced nQueensProduced + queensHere  ; and queens ever produced here at this Netlogo patch
           set nColonies nColonies + 1      ; ..and the total colonies here
         ]
        let endSeasonDate [seasonStop] of onespecies speciesIDcolony
        ifelse day >= EndSeasonDate
          [ set ColonyDeathsEndSeason  ColonyDeathsEndSeason + 1 ]
          [ set ColonyDeathsNoBees     ColonyDeathsNoBees + 1 ]
        DieProc "Colony: No adults or brood left in this colony!"    ; colony dies, as no bees are left
      ]
      [
        set colonyAge colonyAge + 1
      ]
  ]
  ; [UCOL-12] on 1 January the dead colonies are removed (not via DieProc), unless KeepDeadColonies?. It is TRUE
  ;           in netlogo/_SYSTEM_Parameters.csv and netlogo/_SYSTEM_Example_Farm_Parameters.csv (column
  ;           KeepDeadColonies?), so by default the dead colonies of all years are kept. Only the egg accounting
  ;           check [CHK-04] reads dead colonies. In Go dead colonies are recorded at death (decision E in
  ;           trans/data-model.md). The record list is cleared here, so it holds the same colonies as deadCols.
  if KeepDeadColonies? = false and Day = 1 [ ask DeadCols [ die ] ]  ; dead colonies can be removed from the simulation with the new year
end

; *******************************************************************************

; ===============================================================================
; [WMOR] WintermortalityProbREP
; Called by: EmergenceNewQueensProc [EMER-03]
; Context:   bee (a queen emerging from hibernation)
; Purpose:   probability to SURVIVE the winter (despite the name): 0.64 / (1 + e^(-22 * (relative weight - 0.32))),
;            relative weight = (weight - min) / (max - min) of the queen weights of the species. At most 0.64.
;            The curve was fitted to B. terrestris and is used for all species (finding 33, see
;            trans/netlogo-findings.md#finding-33). A relative weight outside [0, 1] is an assertion.
; Translate: yes
; ===============================================================================
to-report WintermortalityProbREP
  ; Winter survival (survivalProb) is calculated from Beekman et al 1998 (Entomologia Experimentalis et Applicata 89: 207–214, 1998)
  ; Fig. 1B: survival prob. is calculated from proportion of survivors to survivors + non-survivors. Using the relative weight rather than the absolute weight, we fitted a sigmoid curve (survivalProb) to the left site only,
  ; as the low surv. prob. of heavy queens is an artefact of the treatment:
  ; "One would expect that queens with the highest weight will survive diapause. It is therefore surprising that the initial weight distribution of dead queens exceeds that of the surviving queens (Figure 1B and 1C).
  ; However, in 1993 the average initial weight of the queens was highest and in this period the most severe diapause regimes (6 or 8 months) were started. Since the majority of the queens that were given a treatment
  ; with a length of 6 or 8 months died, the initial weight distribution of dead queens exceeds that of the surviving queens."

 let minWeightSpecies_mg [ devWeight_Q_PupationMin_mg ] of oneSpecies speciesID ; the min. weight of a queen for this species
 let maxWeightSpecies_mg [ devWeight_Q_PupationMax_mg ] of oneSpecies speciesID ; the max. weight of a queen for this species
 let myRelativeWeight (weight_mg - minWeightSpecies_mg) / (maxWeightSpecies_mg - minWeightSpecies_mg) ; the relative weight of this queen
 if myRelativeWeight < 0 or myRelativeWeight > 1 [ AssertionProc "Wrong weight! (WintermortalityProbREP)"  ]
 let survivalProb 0.64 / (1 + e ^ (-22 * (myRelativeWeight - 0.32))) ; survival probability of B. terrestris, based on Beekman et al. 1998, with bees' weight relative to the min/max weights in this data set
 report survivalProb
end

; *******************************************************************************

; ===============================================================================
; [EMER] EmergenceNewQueensProc
; Called by: UpdateMorning_Proc, every morning (also at ticks = 0 in Setup, where no queen emerges)
; Context:   observer
; Purpose:   queens whose emergence day is today leave hibernation (a cohort is split into single queens),
;            may die over winter, and every queen without a colony searches a nest site. Queens that found one
;            today build a colony (CreateColoniesProc).
; Translate: yes
; ===============================================================================
to EmergenceNewQueensProc
  ; new queens emerge from hibernation and found new colonies (note: most queens will still be represented as cohorts here!)
  ; Winter survival (survivalProb) is calculated from Beekman et al 1998 (Entomologia Experimentalis et Applicata 89: 207–214, 1998)
  ; Fig. 1B: survival prob. is calculated from proportion of survivors to survivors + non-survivors. Fitted a sigmoid curve to the left site only, as the low surv. prob. of heavy queens
  ; is an artefact of the treatment:
  ; "One would expect that queens with the highest weight will survive diapause. It is therefore surprising that the initial weight distribution of dead queens exceeds that of the surviving queens (Figure 1B and 1C).
  ; However, in 1993 the average initial weight of the queens was highest and in this period the most severe diapause regimes (6 or 8 months) were started. Since the majority of the queens that were given a treatment
  ; with a length of 6 or 8 months died, the initial weight distribution of dead queens exceeds that of the surviving queens."

  ;cohorts split into individuals before being challenged for over-winter survival
  ; [EMER-01] emergence: all bees with emergingDate = ticks (ticks, not Day: the date is absolute).
  ;           activity "emerging", thresholds as before the first workers [THR].
  ;           A cohort of number n is split: number 1, and hatch creates n - 1 copies. The copies are IDENTICAL
  ;           (weight, alleles, spermatheca, emergingDate, ...) and also have number 1 (finding 32, see
  ;           trans/netlogo-findings.md#finding-32). The copies are not part of this ask, the agentset is fixed.
  ;           ORDER: irrelevant for the state. Only the who numbers of the copies follow the random order of ask.
  ask bees with [emergingDate = ticks]
  [
    ; EMERGING:
    if caste != "queen" [ show "WARNING! Something else than a queen emerged from hibernation! (1)" ]
    set activity "emerging"
    ; thresholds are updated:
    set thEgglaying ThresholdLevelREP "eggLaying" "QueenInitiationPhase"
    set thForagingNectar ThresholdLevelREP "nectarForaging" "QueenInitiationPhase"
    set thForagingPollen ThresholdLevelREP "pollenForaging" "QueenInitiationPhase"
    set thNursing ThresholdLevelREP "nursing" "QueenInitiationPhase"

    ; HATCHING INDIVIDUALS:
    ; cohort based queens become individuals:
    let hatchlings number - 1 ; for cohort based queens: bee needs to be "cloned" cohortsize - 1 times!
    set number 1        ; new queens are individuals now (not cohorts)
    hatch hatchlings    ; the "clones" of the originally cohort-based queenagent are created
  ]
  ; [EMER-02] all emerging queens incl. the copies. ORDER: irrelevant, each queen only changes herself.
  ask bees with [activity = "emerging"]
  [
    if caste != "queen" [ show "WARNING! Something else than a queen emerged from hibernation! (2)" ]

    ; [EMER-03] if WinterMortality?: the queen dies if random-float 1 > survival probability [WMOR].
    ;           DieProc ends this queen's block (die, finding 28, see trans/netlogo-findings.md#finding-28).
    ;           Survivors: activity "resting", colonyID -1. show/hide-turtle: GUI only.
    ; WINTER MORTALITY:
    ; Queen has a risk of dying over winter:
    if WinterMortality? = true and random-float 1 > WintermortalityProbREP
      [ DieProc "winter mortality"]

    ; AFTER SURVIVAL:
    set activity "resting"
    set colonyID -1   ; queens haven't found a nest site yet nor started a colony
    ifelse ShowQueens? = true
      [show-turtle]
      [hide-turtle]
  ]
  ; create new colonies for freshly emerged queens:
  ; [EMER-04] every queen without a colony that is not hibernating searches a nest site: the queens emerged today
  ;           and those that have not found one on earlier days.
  ;           Social species: NestSitesSearchingProc [NEST]. Psithyrus: PsithyrusNestSearchProc [PSI].
  ;           A species without any nest site: the queen dies.
  ;           ORDER: irrelevant for social species, the queens choose nest sites independently (no check whether a
  ;           site is taken). For Psithyrus the order decides which cuckoo bee may kill a host queen first [PSI-03].
  ;           hide-turtle: GUI only.
  if count bees with [ caste = "queen" and colonyID = -1 and activity != "hibernate" ] > 0 ; i.e. (relatively) newly emerged queens (though might have emerged a few days ago)
  [
    ; queens without a colony search for nest sites
    ask bees with [ caste = "queen" and colonyID = -1 and activity != "hibernate" ]
    [
      ifelse count [nestsiteFoodsourceList] of onespecies speciesID > 0 ;check that the habitat contains suitable foodsources for this species to nest in
      [
        ifelse speciesName != "Psithyrus"
          [ NestSitesSearchingProc  ]  ; social BB
          [ PsithyrusNestSearchProc ]  ; cuckoo BB
       if ShowSearchingQueens? = false [hide-turtle]
      ]
      [
        DieProc (word "no suitable foodsources for nesting exist for " speciesname) ; kill off bees with no chance of finding a nest site
      ]
    ]
    ; [EMER-05] queens that found a nest site today (activity "nestConstruction") build colonies [CCOL].
    ;           Afterwards no queen may still be in "nestConstruction" (message only).
    ; if successful, they build a new nest:
    if count bees with [ activity = "nestConstruction" ] > 0
     [ CreateColoniesProc ]
    if count bees with [ activity = "nestConstruction" ] > 0
     [ show "That's weird - no constructions here, please!" ]
  ]
end

; *******************************************************************************

to DrawCohortsProc
 ask colonies
 [
   let whoCol who  ; saves colony ID
   if count bees with [ colonyID = whoCol and shape = "halfline" ] > 0
   [
     let currentAge 0
     let maxAge 1 + [ broodAge + adultage ] of
                max-one-of bees with [ colonyID = whoCol and shape = "halfline" ] [ broodAge + adultage ]
     repeat maxAge
     [
       let cohortSize sum [number] of Bees
                      with [ broodAge + adultage = currentAge
                      and  colonyID = whoCol
                      and shape = "halfline" ] ; i.e. not the mother queen
       ask bees with [ broodAge + adultage = currentAge
                and colonyID = whoCol
                and shape = "halfline" ]
          [ set size cohortSize * CohortSymbolSize ]
       set currentAge currentAge + 1
     ]
   ]
 ]
end

; *******************************************************************************

; ===============================================================================
; [FEED] FeedLarvaeProc
; Called by: Go [GO-13], every evening after QueensLeavingNestProc and before QueenProductionDateProc
; Context:   observer
; Purpose:   per colony, the larvae grow by a share of their largest possible gain [WGAIN]. The share is set by
;            the store (pollen or energy) that is emptier relative to its ideal size (Liebig's law of the minimum).
;            The colony pays the pollen and the energy to assimilate it.
; Translate: yes
; ===============================================================================
to FeedLarvaeProc  ; determines how much nectar and pollen is fed to larvae in each colony,
    ; calculates the resulting weight gain of the larvae and updates the colony stores

; ORDER of the colonies: irrelevant, each colony only feeds its own larvae from its own stores.
ask colonies
 [

  let myColony who

  ; [FEED-01] relative stores: pollenStore_g / idealPollenStore_g and energyStore_kJ / idealEnergyStore_kJ, each
  ;           limited to 0 to 1 (median of 0, 1 and the value). Both 0 if an ideal store is 0: no feeding.
  ;           The ideal stores are set by the foraging stimuli whenever a bee of the colony chooses a task
  ;           (StimForagingPollenREP, StimForagingNectarREP, step 5), from today's need [NEED-01]. A new colony has
  ;           ideal stores 0 until a bee decides to forage [CCOL-04].
  ;           growthLimitingFactor = the smaller of the two.
  ;           Worked example (stores chosen by hand): a pollen store of 0.3 g relative to an ideal store of 0.6 g gives 
  ;           0.5, while an energy store of 20 kJ relative to an ideal store of 10 kJ gives 2, which is capped at 1. 
  ;           The growth-limiting factor is therefore 0.5, because pollen is the limiting resource.
  ; RELATIVE AMOUNTS TO BE FED:
  ; Calculate amount of NP to be fed to larvae relative to the amount they require for maximum growth
  let relativePollenToBeFed 0 ; may be updated below
  let relativeEnergyToBeFed 0

  ; This will be set based on how large the stores are relative to the ideal stores (these have already been filled through foraging today)
  ; Both stores must be greater than 0, as pollen and nectar are both required for growth
  if idealPollenStore_g * idealEnergyStore_kJ > 0   ; i.e. if both > 0
  [
    set relativePollenToBeFed pollenStore_g / idealPollenStore_g
    set relativeEnergyToBeFed energyStore_kJ / idealEnergyStore_kJ

    ; set values to be bound by 0 1. Added bound by 0 because values can be lower if the energyStore is negative (this is okay, because
    ; the colony will die at the start of the next tick). Negative values lead to energy being taken from the larvae and added back to the store.
    set relativePollenToBeFed median (list 0 1 relativePollenToBeFed) ; input of the median command needs to be a list..
    set relativeEnergyToBeFed median (list 0 1 relativeEnergyToBeFed) ; ..picks the "middle" of the three values, i.e. usually relativePollen/EnergyToBeFed

  ]

  ; So set the growth limiting factor as the lowest of either relativeEnergy or relativePollen
  ; based on Liebig's law of the minimum, larval growth is assumed to be limited by only one factor:
  let growthLimitingFactor relativePollenToBeFed
  if relativeEnergyToBeFed < relativePollenToBeFed  ; amount of nectar fed is adjusted to the amount of pollen fed
    [ set growthLimitingFactor relativeEnergyToBeFed ]


  ; [FEED-02] per larva (cohort): pollen = factor * gain [WGAIN] / pollenToBodymassFactor (mg, for ONE larva),
  ;           weight + pollen * pollenToBodymassFactor. The colony pays number * pollen.
  ;           The cap compares the pollen of one larva with the whole store, and the store is only reduced after
  ;           the loop. With today's ideal store (at least 5 times today's need, StimForagingPollenREP) a colony feeds
  ;           at most a fifth of its pollen store, so the cap does not bind.
  ;           ORDER: irrelevant, the store does not change within the loop, each larva changes only itself.
  ;           Assertions: the weight must not become negative or decrease.
  ; ACTUAL FEEDING OF EACH INDIVIDUAL LARVA:
  let totalPollenFedToday_g 0  ; sums up the total amount of pollen a colony feeds to the larvae
  ask bees with [ stage = "larva" and colonyID = myColony ]
  [
    ; Calculate pollen gained based on conversion to max weight gain adjusted by limiting factor
    ; amount of pollen fed to a single larva (no "number" here as it refers to amount an individual larva gets)
    let pollenReceivedToday_mg growthLimitingFactor * ((MaxWeightGainToday_mg_REP who) / ([pollenToBodymassFactor] of OneSpecies speciesID))
    if pollenReceivedToday_mg > [ pollenStore_g ] of colony myColony * 1000  ; to avoid negative pollen stores
    [
      set pollenReceivedToday_mg [ pollenStore_g ] of colony myColony * 1000
      if pollenReceivedToday_mg < 0 [ set pollenReceivedToday_mg 0 ] ; in case of negative pollen stores, larvae are not fed at all!
     ]

    ; Update the larva's weight
    let oldWeight_mg weight_mg
    set weight_mg weight_mg + pollenReceivedToday_mg * [pollenToBodymassFactor] of OneSpecies speciesID
    if weight_mg < 0 [ AssertionProc "BUG in FeedPOLLENProc" ]
    if weight_mg < oldWeight_mg [ AssertionProc "BUG in FeedPOLLENProc: WeightLoss" ]
    ; Update the total pollen to be taken from the store by the number of indivuals in the cohort
    set totalPollenFedToday_g totalPollenFedToday_g + (number * pollenReceivedToday_mg / 1000)      ; multiplied by "number" here as it refers to the total costs for the colony
  ]

  ; [FEED-03] the colony pays: pollen store - total pollen, energy store - total pollen * 6.2 kJ/g ([PAR-03]).
  ;           A negative pollen store gives only a message. A negative energy store kills the colony the next
  ;           morning [UCOL-03].
  ;           NOTE: larvae are fed AFTER the day's foraging and before DevelopmentProc. A larva that hatches tonight
  ;           [DEVE-01] is fed for the first time tomorrow evening.
  ; Update the total energy required to assimilate the pollen consumed
  let totalEnergyFedToday_kJ totalPollenFedToday_g * EnergyRequiredForPollenAssimilation_kJ_per_g

  ; REMOVING RESOURCES FROM THE STORES:
  set pollenStore_g pollenStore_g - totalPollenFedToday_g
  if pollenStore_g < 0  [ type "negative pollen store! Ticks: " show ticks ]
  set energyStore_kJ energyStore_kJ - totalEnergyFedToday_kJ  ; negative energy store doesn't matter as it results in the death of the colony the next morning (in UpdateColoniesProc)
]
end

;;; *******************************************************************************

; ===============================================================================
; [DET] DetectionProbREP
; Called by: Foraging_searchingProc [SRCH-02], once per masterpatch in the colony's list
; Context:   bee (the searching forager). patchWho: a masterpatch, xcol ycol: her colony's position.
; Purpose:   probability that a searching bee finds this flower patch on one search flight. It decreases
;            exponentially with the distance from the colony to the edge of the flower patch (BEESCOUT, Becher et
;            al. 2016).
; Translate: yes
; ===============================================================================
to-report DetectionProbREP [ patchWho xcol ycol ]
  ; [DET-01] relevant distance = distance colony - centre of the masterpatch [m] (util.Distance, no wrapping) -
  ;          radius_m of the flower patch, at least 0. detProb = e ^ (Lambda_detectProb * relevant distance).
  ;          A colony inside the flower patch finds it with probability 1.
  ;          Worked example: Lambda_detectProb = -0.005 in netlogo/_SYSTEM_Example_Farm_Parameters.csv. Edge 100 m
  ;          away: e ^ -0.5 = 0.607. Edge 758 m away: 0.0226.
  ;          In Go: math.Pow(math.E, x) like NetLogo's "e ^ x", not math.Exp (the last digits can differ).
  ; [DET-02] 0 if the edge is farther than ForagingRangeMax_m (758 m, [PAR-03]). Never the case for the patches in
  ;          the colony's list: they have their CENTRE within the range [PRNG-01], so the edge is closer.
  ;          SIMPLIFY: the check is not needed for these callers.
  ; [DET-03] rounded to 10 decimals (precision, as in [FSRC-02]).
  let dist_m 0
  let patchRadius_m -999
  ; calculation of the distance between Foodsource and Colony:
  ask foodsource patchWho
    [
      set dist_m (distancexy xcol ycol) / SCALING_NLpatches/m  ; distancexy: in NetLogo gridcells
      set patchRadius_m radius_m
     ]
  ; calculation of the detection probability, based on the distance (see BEESCOUT model, Becher et al. 2016, Ecological Modelling):
  let relevantDistance_m dist_m - patchRadius_m ; the "relevant" distance is the distance to the edge of the field, i.e. dist_m (=centre) - patchRadius_m
  if relevantDistance_m < 0 [ set relevantDistance_m 0 ] ; no negative distances!
  let detProb e ^ (Lambda_detectProb * relevantDistance_m)
  if relevantDistance_m > ForagingRangeMax_m
     [ set detProb 0 ] ; patch is beyond the colonies foraging range
  report precision detProb 10
end

; *******************************************************************************


; ===============================================================================     ===============================================================================     ===============================================================================
; *******************************************************************************     *******************************************************************************     *******************************************************************************
; #####     FORAGING MODULE     #####     FORAGING MODULE     #####     #########     #####     FORAGING MODULE     #####     FORAGING MODULE     #####     #########     #####     FORAGING MODULE     #####     FORAGING MODULE     #####     #########
; *******************************************************************************     *******************************************************************************     *******************************************************************************
; ===============================================================================     ===============================================================================     ===============================================================================


; ===============================================================================
; [FOR] ForagingProc
; Called by: ActivityProc [ACT-05], when the activity is "pollenForaging" or "nectarForaging"
; Context:   bee (a worker or a founding queen, or a cohort of number workers that forages as one "squadron")
; Purpose:   one complete foraging trip: search a flower patch if the bee knows none, collect, pay the costs in
;            time, energy and mortality, choose the patch for the next trip, unload.
; Translate: yes
; ===============================================================================
to ForagingProc
 ; [FOR-01] TotalForagingTripsToday + number: output only (reset every morning [CHK-02]). Also failed searches count.
 ; [FOR-02] the bee becomes a pollen or a nectar forager for this trip, and takes the foodsource she chose for this
 ;          forage at the end of her last trip of this type [PCH-05].
 ; [FOR-03] activity: "searching" without a foodsource, otherwise "collectPollen" or "collectNectar".
 ; [FOR-04] then the four parts, each acts only on the activities it is meant for:
 ;          [SRCH] searching -> collect... or returningEmpty
 ;          [COLL] collect... -> bringing... or returningEmpty
 ;          [COST] returningEmpty, or bringing... -> expForaging...: time, energy, mortality, then [PCH]
 ;                 (expForaging... may become returningUnhappy...)
 ;          [UNLD] expForaging... or returningUnhappy... -> load into the colony stores
 ;          A bee that dies in [COST] does not reach [PCH] and [UNLD] (finding 28, see
 ;          trans/netlogo-findings.md#finding-28): her load is lost, but the flower patch has already lost it
 ;          [COLL-01], [COLL-02], and the colony has paid the flight [COST-01], [COST-02].
 ;          activityList: GUI log, not translated.
 ; [FOR-05] assertion: no load left after unloading.
 set TotalForagingTripsToday TotalForagingTripsToday + number
 ifelse activity = "pollenForaging" ; if bee decided to collect pollen..
  [
     set pollenForager? true        ; .. it becomes a pollen forager..
     set currentFoodsource pollensourceToGoTo
  ]
  [
     set pollenForager? false       ; or otherwise a nectar forager
     set currentFoodsource nectarsourceToGoTo
  ]

 ifelse currentFoodsource < 0 ; i.e. currentFoodsource  does not refer to an existing food source
  [
     set activity "searching"
     set activityList lput "S" activityList
   ]
  [
     ifelse pollenForager? = true
       [
         set activity "collectPollen"
         set activityList lput "cP" activityList
       ]
       [
         set activity "collectNectar"
         set activityList lput "cN" activityList
       ]
  ]

 Foraging_searchingProc    ; unexperienced foragers search new flower patch
 set activityList lput (word "(" currentFoodsource ")"  ) activityList ; add foodsource to activityList after search
 Foraging_collectNectarPollenProc  ; succesful scouts and experienced Foragers gather nectar
 Foraging_costs&choiceProc  ; energy costs for flights and trip duration
 Foraging_unloadingProc  ; ..and unload their crop & increase colony's honey store

 if (pollenLoadSquadron_g + nectarLoadSquadron_kJ) > 0
    [ AssertionProc "Bee carries pollen or nectar after unloading! (ForagingProc)"]
end

; *******************************************************************************

; ===============================================================================
; [SORT] Foraging_SortKnownPatchesListREP
; Called by: Foraging_searchingProc [SRCH-03], after a new masterpatch was put in front of the list
; Context:   bee
; Purpose:   the bee's list of known masterpatches without duplicates, sorted by distance to her colony.
; Translate: yes
; ===============================================================================
to-report Foraging_SortKnownPatchesListREP [ knownPatchesList ]
; removes duplicates in list and sorts it  by distances of masterpatches and the bee's colony
 ; [SORT-01] remove-duplicates keeps the first occurrence. sort-by is stable: of two masterpatches at the same
 ;           distance, the one that comes first stays first (the newly found one, if it was put in front).
 ;           Distances in NetLogo patch units, no wrapping (util.Distance). No random numbers.
 let newList []
 set knownPatchesList remove-duplicates knownPatchesList  ; duplicates are removed from the list
 ask Colony colonyID ; this is the colony of the scouting bee
   [ set newList sort-by [distance (Foodsource  ?1) < distance (Foodsource ?2)] knownPatchesList ] ; division by SCALING_NLpatches/m is not necessary here!
 report newList
end

; *******************************************************************************

; ===============================================================================
; [SRCH] Foraging_searchingProc
; Called by: ForagingProc [FOR-04]
; Context:   bee
; Purpose:   a forager without a foodsource searches: she may detect flower patches of her colony's list, takes the
;            best layer of the last one detected and remembers the patch.
; Translate: yes
; ===============================================================================
to Foraging_searchingProc
 ; foragers with activity = "searching" may find a food source, other foragers (activity: collect nectar or pollen) don't do anything here
  ; [SRCH-01] only for activity "searching". The candidates are the colony's masterpatches with at least one layer
  ;           of this forage in flower, within the foraging range [FRNG] (updated on days on which flowering
  ;           starts or stops, [UCOL-01]). Only masterpatches, so a flower patch with many flower species is not
  ;           detected more often.
  if activity = "searching"
  [
    let chosenMasterpatch -1 ; bee hasn't found a food source yet
    let myMasterpatchesWithFoodList []
    let xcol NotSetHigh  ; saves the location of the bee's colony to determine the detection probability
    let ycol NotSetHigh
    let pollenFor false
    if pollenForager? = true [ set pollenFor true ]
    ask colony colonyID
    [
      set xcol xcor
      set ycol ycor

      ifelse pollenFor = true
        [ set myMasterpatchesWithFoodList masterpatchesWithPollenlayersInFlowerAndRangeList ]  ; only masterpatches are considered, otherwise, detection prob. would increase with the number of flowerspecies at a patch!
        [ set myMasterpatchesWithFoodList masterpatchesWithNectarlayersInFlowerAndRangeList ]
    ]

    ; [SRCH-02] ONE random draw per candidate, in random order (shuffle), against its detection probability [DET].
    ;           The LAST detected candidate is chosen. Given the set of detected patches, every one of them is chosen
    ;           with the same probability. ORDER: matters only through the random numbers, go-Bumble-BEEHAVE shuffles as well.
    foreach shuffle myMasterpatchesWithFoodList ; shuffled only once, not every time a new item is addressed!
    [
      if random-float 1 <  DetectionProbREP ? xcol ycol  ; all items in list are addressed, hence chosenMasterpatch may be set several times - only last patch detected is the patch chosen!
      [ set chosenMasterpatch ? ]            ; this is a masterpatch that has at least 1 layer currently providing the forage the bee is searching for
    ]

    ; [SRCH-03] found: currentFoodsource = the best layer of the patch [BLYR]. If one exists, the masterpatch goes in
    ;           front of the known list of this forage, the list is cleaned and sorted [SORT], and the bee collects.
    ;           If no layer has forage left (emptied by other bees earlier today): returningEmpty.
    ;           Not found: returningEmpty.
    ;           NOTE: [BLYR] looks at all layers on the same NetLogo patch cell, which can belong to another flower
    ;           patch (finding 15, see trans/netlogo-findings.md#finding-15).
    ; [SRCH-04] assertion: the bee is no longer searching.
    ifelse chosenMasterpatch >= 0  ; if the bee has found a patch:
    [
      set currentFoodsource Foraging_bestLayerREP chosenMasterpatch  ; the bees new food source is then the best layer at that patch (based on handling time) (only sources actually providing the food the bee is after are considered)
      ifelse currentFoodsource >= 0
      [
        ifelse pollenForager? = true
        [
          set knownMasterpatchesPollenList fput chosenMasterpatch knownMasterpatchesPollenList ; food source is added to the list of known pollen patches
          set knownMasterpatchesPollenList Foraging_SortKnownPatchesListREP knownMasterpatchesPollenList  ; the list is now sorted again by distances, with duplicates being removed
          set activity "collectPollen"
          set activityList lput "cP" activityList
        ]
        [
          set knownMasterpatchesNectarList fput chosenMasterpatch knownMasterpatchesNectarList  ; food source is added to the bees' list of known nectar patches
          set knownMasterpatchesNectarList Foraging_SortKnownPatchesListREP knownMasterpatchesNectarList ; the bees' list is now sorted again by distance, with duplicates being removed
          set activity "collectNectar"
          set activityList lput "cN" activityList
        ]
      ]
      [
        ; bee found a patch but with 0 nectar or pollen (because this foodsource was visited by bees and depleted earlier today)
        set activity "returningEmpty"
        set activityList lput "rE0" activityList
      ]
    ]
    [
      ; otherwise, if bee does not find a patch:
        set activity "returningEmpty"
        set activityList lput "rE" activityList
    ]
  ]
  if activity =  "searching" [ AssertionProc "Bee is still searching! (Foraging_searchingProc)"  ]
end

; *******************************************************************************

; ===============================================================================
; [COLL] Foraging_collectNectarPollenProc
; Called by: ForagingProc [FOR-04]
; Context:   bee
; Purpose:   the forager (cohort) takes a full load from her foodsource, or what is left of it.
; Translate: yes
; ===============================================================================
to Foraging_collectNectarPollenProc
; [COLL-01] pollen: load = min (pollenPellets_g * number, pollen_g of the foodsource), activity "bringingPollen", the
;           foodsource loses the load, cumulPollenVisits + number. Foodsource without pollen: returningEmpty.
; [COLL-02] nectar: removed = min (cropvolume_myl * number, nectar_myl of the foodsource), load = removed *
;           EnergySucrose_kJ/mymol (0.00582, [PAR-03]) * nectarConcentration_mol/l [kJ], activity "bringingNectar",
;           the foodsource loses the nectar, cumulNectarVisits + number. Without nectar: returningEmpty.
;           Worked example (bee chosen by hand): a worker of 100 mg of B_terrestris (netlogo/_SYSTEM_BumbleSpecies_UK_01.csv)
;           has cropvolume_myl = min (173, 100 * 0.402) = 40.2 [LOAD]. At American_willowherb (netlogo/_SYSTEM_Flowerspecies.csv,
;           concentration_mol/l = 1.34): 40.2 * 0.00582 * 1.34 = 0.3135 kJ.
;           A cohort takes number loads at once, so it can empty a foodsource in one trip.
;           At most one of the two blocks runs: after the pollen block the activity is no longer collectNectar.
;           SIMPLIFY: "expForagingP" and "expForagingN" are never the activity here, because ForagingProc sets
;           "collect..." or "searching" before [FOR-03].
; foragers with activity = "collectPollen" or activity = "expForagingP" OR activity = "collectNectar" or activity = "expForagingN" can gather food from a food source. No other bees are addressed
  if activity = "collectPollen" or activity = "expForagingP"
  [
    ; amount of pollen that can be collected by the forager squadron
    ; does patch still have any pollen?:
    ifelse [ pollen_g ] of Foodsource currentFoodsource > 0
      [ ; the forager will then be bringing pollen:
        set pollenLoadSquadron_g min list ; takes the smaller value of an ad hoc created list with two items: 1st: max. pollen bee (cohort) can carry, 2nd: pollen left at patch.
          (pollenPellets_g * number)   ; 1st item: max. pollen a bee (cohort) can carry
          ([ pollen_g ] of Foodsource currentFoodsource)   ; 2nd item: max. pollen bee (cohort) can carry
        set activity "bringingPollen"
        set activityList lput "P" activityList
        ; amount of pollen at the patch is reduced
        let memoNumber number
        let memoPollenLoad pollenLoadSquadron_g
        ask foodsource currentFoodsource
          [
            set pollen_g pollen_g - memoPollenLoad
            set cumulPollenVisits cumulPollenVisits + memoNumber ; all pollen visits at patch, ever
          ]
      ]
      [
        set activity "returningEmpty"
        set activityList lput "Ep" activityList
      ]
   ]

  if activity = "collectNectar" or activity = "expForagingN"
  [
    ; does patch still have any nectar?:
    ifelse [ nectar_myl ] of Foodsource currentFoodsource > 0
      [ ; the forager will then be bringing nectar:
        let nectarRemoved min list  ; takes the smaller value of an ad hoc created list
                                    ; with two items: 1st: max. nectar a bee (cohort) can carry, 2nd: nectar left at patch.
          (cropvolume_myl * number)                              ; 1st item: max. nectar a bee (cohort) can carry
          ([ nectar_myl ] of Foodsource currentFoodsource)      ; 2nd item: max. pollen bee (cohort) can carry

        set nectarLoadSquadron_kJ nectarRemoved * EnergySucrose_kJ/mymol * [ nectarConcentration_mol/l ] of Foodsource currentFoodsource
          ; set the nectar energy load with the amount removed

        set activity "bringingNectar"
        set activityList lput "N" activityList
        ; amount of nectar at the patch is reduced:
        let memoNumber number
        ask foodsource currentFoodsource
         [
           set nectar_myl nectar_myl - NectarRemoved
           set cumulNectarVisits cumulNectarVisits + memoNumber  ; all nectar visits at patch, ever
         ]
      ]
      [
        ; if NECTAR foodsource is EMPTY:
        set activity "returningEmpty"
        set activityList lput "En" activityList  ; "Empty nectar"
      ]
   ]
end

; *******************************************************************************

; ===============================================================================
; [PROB] ProboscisLengthREP
; Called by: CreateInitialQueensProc [IQUE-09], Development_PupaeProc
; Context:   bee
; Purpose:   proboscis (glossa) length, linear in the bee's weight between proboscis_min_mm at the minimum WORKER
;            weight (devWeightPupationMin_mg) and proboscis_max_mm at the maximum QUEEN weight
;            (devWeight_Q_PupationMax_mg). One line for all castes (finding 34, see
;            trans/netlogo-findings.md#finding-34). A weight outside this range is an assertion.
; Translate: yes
; ===============================================================================
to-report ProboscisLengthREP
  let minWeight_mg [ devWeightPupationMin_mg ] of oneSpecies speciesID
  let maxWeight_mg [ devWeight_Q_PupationMax_mg ] of oneSpecies speciesID
  let minLength_mm [ proboscis_min_mm ] of oneSpecies speciesID
  let maxLength_mm [ proboscis_max_mm ] of oneSpecies speciesID
  let slope (maxLength_mm - minLength_mm) / (maxWeight_mg - minWeight_mg)
  let proboscisLength_mm minLength_mm + (weight_mg - minWeight_mg) * slope
  if weight_mg < minWeight_mg or weight_mg > maxWeight_mg [ AssertionProc ("Wrong bee weight in ProboscisLengthREP Min") ]
  report proboscisLength_mm
end

; *******************************************************************************

; ===============================================================================
; [HAND] HandlingTime_s_REP
; Called by: Foraging_bestLayerREP [BLYR-02], [BLYR-03], Foraging_costs&choiceProc [COST-02]
; Context:   bee (the forager; her weight, glossa and crop are those of ONE bee, not of the cohort)
; Purpose:   time [s] to collect one full load at a foodsource (layer). Grows when the foodsource is depleted.
;            At most 3600 s.
; Translate: yes
; ===============================================================================
to-report HandlingTime_s_REP [ myPatch pollenPatch? ]; called by bee
; [HAND-01] nectar (Harder 1983): fillingLevel = nectar_myl / nectarMax_myl (0 if nectarMax_myl = 0).
;           Ta = 0.3 + 0.04 * corolla depth C, Ti = log10 (V + 1) / log10 (num / den + 1) with V = nectar per
;           flower [microlitres], num = 0.3 * W^0.3333 * glossa G (W in g), den = base^-0.4 - 0.3 * Ta and base =
;           1.41 - C / G, at least 0.001 (corolla much deeper than the glossa).
;           Per flower: (interFlowerTime_s + Ta) / fillingLevel + Ti, or 3600 s if fillingLevel = 0.
;           Flowers needed: cropvolume_myl / V if V < cropvolume_myl, else 1.
;           Worked example (bee chosen by hand): worker of 100 mg of B_terrestris: glossa 7.072 mm [PROB],
;           cropvolume_myl 40.2 [LOAD]. American_willowherb in netlogo/_SYSTEM_Flowerspecies.csv
;           (nectar_ml/flower = 0.00035, i.e. V = 0.35, corollaDepth_mm = 3.5, intFlowerTime_s = 0.6): Ta = 0.44 s,
;           Ti = 0.407 s, 114.9 flowers. Full foodsource: (0.6 + 0.44) / 1 + 0.407 = 1.447 s per flower, 166.2 s.
;           Half full: 285.7 s. Alsike_clover (corolla 10 mm, deeper than 1.41 * 7.072): base = 0.001, 655.1 s.
; [HAND-02] pollen: fillingLevel = pollen_g / pollenMax_g (0 if pollenMax_g = 0). interFlowerTime_s * 58 flowers /
;           fillingLevel + 257.4 s (Raine & Chittka 2007), or 3600 s if fillingLevel = 0. Independent of the bee.
;           Worked example: intFlowerTime_s = 0.6 (American_willowherb): full 0.6 * 58 / 1 + 257.4 = 292.2 s, half
;           full 327 s.
; [HAND-03] at most 3600 s (maxHandlingTime_s).
; calculates the time [s] to gather of full load of nectar or pollen
; for nectar: based on Harder 1983: Oecologia 57:274-280

 let maxHandlingTime_s 60 * 60 ; approx. max. from Ings et al. 2006, Fig. 1; Journal of Applied Ecology, 43,940–948; also comparable to data from Fig. 6 in Stelzer et al 2010, PloS One, 5(3), e9559
 let handlingTime_s -999
 let fillingLevel 0 ; minFillingLevel  ; amount of food (nectar or pollen) currently at the patch relative to its max. value for today, calculated below

 ifelse pollenPatch? = false
 ; NECTAR FORAGING:
 [
  ask foodsource myPatch
   [
     if nectarMax_myl > 0
      [ set fillingLevel  nectar_myl / nectarMax_myl ]
   ]

  ; Harder 1983, Fig. 4:
  let W_beeWeight_g weight_mg / 1000
  let G_lengthGlossa_mm glossaLength_mm ; mm
  let C_CorollaDepth_mm [ corollaDepth_mm ] of Foodsource myPatch
  let V_nectarVolume_myl [ nectarFlowerVolume_myl ] of Foodsource myPatch
  let Ta_accessTime_s 0.3 + 0.04 * C_CorollaDepth_mm ; time to access a flower
  let numerator log (V_nectarVolume_myl + 1) 10
  let num 0.3 * W_beeWeight_g ^ 0.3333 * G_lengthGlossa_mm
  let base (1.41 - C_CorollaDepth_mm / G_lengthGlossa_mm)
  if base < 0.001 [ set base 0.001 ]   ; as 0 ^ -0.4 is not valid (in calculation of local variable den, see below)
  let den (base ^ -0.4) - 0.3 * Ta_accessTime_s
  let denominator log (num / den + 1) 10
  let Ti_ingestionTime_s numerator / denominator

  let handlingTimePerFlower_s maxHandlingTime_s  ; handling time set to maximal value..
  if fillingLevel > 0  ; avoid division by 0     ; .. unless there is nectar available, then it is recalculated
                                                 ; (if the new value is lager than maxHandlingTime_s, it will be set back to maxHandlingTime_s at the end of this procedure)
  [
    set handlingTimePerFlower_s (
                                 (
                                   [ interFlowerTime_s ] of Foodsource myPatch     ; the time to travel to the next flower
                                   + Ta_accessTime_s                               ; + the time to test whether it contains nectar
                                  )
                                 / fillingLevel                ; divided by the filling level to account for depletion of the patch
                                )
                                + Ti_ingestionTime_s                               ; + time to actually load the nectar, once a filled flower is found
  ]
  let flowersVisited 1  ; at least one flower has to be visited..
  if V_nectarVolume_myl < cropvolume_myl [ set flowersVisited (cropvolume_myl / V_nectarVolume_myl) ]   ; but ususally more than one flower is needed
  set handlingTime_s handlingTimePerFlower_s * flowersVisited   ; the time to find a flower and empty it is then multiplied by the number of flowers, needed to fill the crop

 ] ; end if nectar forager

 ; POLLEN FORAGING:
 [

  let timeInFlowers_s 257.4  ; time  bee spents in flower(s) to collect 1 pollen load, derived (for poppy flowers) from Raine & Chittka 2007, Tab. 1, "Number of flowers visited" times "Mean flower handling time/ s" (mean of all three bouts)
  let flowersNeededForPollenLoad 58  ; Raine & Chittka 2007, Tab. 1 "Number of flowers visited" (mean of all 3 bouts)
  ask foodsource myPatch    ; get the filling level for this foodsource:
   [
     ifelse pollenMax_g > 0
      [ set fillingLevel  pollen_g / pollenMax_g ]
      [ set fillingLevel  0 ] ; (this should actually never be the case)
   ]

  ifelse fillingLevel > 0
  [
    set handlingTime_s [ interFlowerTime_s ] of Foodsource myPatch     ; the time to travel to the next flower
                           * flowersNeededForPollenLoad                ; times the number of flowers needed to be visited
                           / fillingLevel                ; divided by the filling level to account for depletion of the patch
                        + timeInFlowers_s                               ; + time to actually collect the pollen, once a flower with pollen is found
  ]
  [ set handlingTime_s  maxHandlingTime_s ]
 ] ; end: if pollen forager
 if handlingTime_s > maxHandlingTime_s [ set handlingTime_s maxHandlingTime_s ]
 report handlingTime_s
end


; *******************************************************************************

; ===============================================================================
; [BLYR] Foraging_bestLayerREP
; Called by: Foraging_searchingProc [SRCH-03], Foraging_PatchChoiceProc [PCH-04], [PCH-05]
; Context:   bee
; Purpose:   the best layer (flower species) among the foodsources on the same NetLogo patch cell as
;            myCurrentFoodsource that still have the bee's forage. -1 if none has any.
; Translate: yes
; ===============================================================================
to-report Foraging_bestLayerREP [ myCurrentFoodsource ]
; reports most profitable foodsource ("layer") within the currently used flower patch, based on minimal handling time
; [BLYR-01] candidates: layersInPatchList of myCurrentFoodsource, in who order. It holds all foodsources on the same
;           NetLogo patch cell, possibly of another flower patch (finding 15, see trans/netlogo-findings.md#finding-15).
;           distance colony - myCurrentFoodsource [m], the same for all candidates.
; [BLYR-02] pollen forager: among the layers with pollen_g > 0, the one with the shortest handling time [HAND].
;           Strict "<": of equal times the first in the list wins.
; [BLYR-03] nectar forager: among the layers with nectar_myl > 0, the one with the highest energetic efficiency
;           eef = (gain - cost) / cost. cost = (2 * distance + handling time * flightVelocity * EnergyFactorOnFlower
;           (0.3, [PAR-03])) * flightCosts_kJ/m/mg * weight_mg * number. gain = cropvolume_myl * EnergySucrose_kJ/mymol
;           * concentration. Strict ">": of equal values the first wins.
;           NOTE: the cost is for the whole cohort (number), the gain for ONE bee. The choice does not change: eef + 1 =
;           gain / cost, and number divides all candidates alike.
;           ORDER: the list order matters only for ties. No random numbers.

 let memoBestHandlingtime notSetHigh
 let memoBestEEF notSetLow
 let memoBestPatch -1
 let myBeeID who
 let distanceColonyFoodpatch_m 0  ;; distance (same for all layers!) will be set now:
 ask colony colonyID
  [
    set distanceColonyFoodpatch_m ; distance between the colony and the food patch
        distance (Foodsource myCurrentFoodsource) ; the distance in NetLogo patches
        / SCALING_NLpatches/m  ; div. by scaling => distance in m
  ]

 foreach [ layersInPatchList ]  of foodsource myCurrentFoodsource  ; for each foodsource of the bees 'layergroup', the handling time is calculated
  [
     let currentLayer ?
     if pollenforager? = true and [ pollen_g ]  of foodsource currentLayer > 0  ; only patches that actually provide pollen are considered
     [
       ask bee myBeeID
       [
         ; handling time is determined:
         let handlingTime_s HandlingTime_s_REP currentLayer pollenforager?
         if handlingTime_s < memoBestHandlingtime  ; and if it is the shortest so far..
         [
           set memoBestPatch currentLayer    ; the ID of this foodsource..
           set memoBestHandlingtime handlingTime_s   ; and the handling time are saved
         ]
      ]
     ]

     if pollenforager? = false and [ nectar_myl ] of foodsource currentLayer > 0  ; only patches that actually provide nectar are considered
     [
      ask bee myBeeID
      [
        ; handling time is determined:
        let handlingTime_s HandlingTime_s_REP currentLayer pollenforager?
        let energyCostsThisLayer_kJ  ; energy needed to exploit this layer:
           (

             2 * distanceColonyFoodpatch_m ; bees fly to and return from food patch
                ; plus distances they fly within the patch, but reduced by rests on flowers:
             + handlingTime_s
                * [ flightVelocity_m/s ] of OneSpecies speciesID  ; [s] * [m/s] = [m]
                * EnergyFactorOnFlower
            )
            * [ flightCosts_kJ/m/mg ] of OneSpecies speciesID * weight_mg   ; flight costs (kJ) per m, dependent on the bees' weight
            * number  ; [m] * [kJ/m/mg] * [mg] => [kJ]
        ; energy gained when exploiting this layer:
        let energyGainThisLayer_kJ cropvolume_myl
                                * EnergySucrose_kJ/mymol ; [ul] * [kJ/umol] => [kJ/mol * l]
                                * [ nectarConcentration_mol/l ] of Foodsource currentLayer ; [kJ/mol * l] * [mol/l] => [kJ]
        ; energetic efficiency of exploiting this layer:
        let eef (energyGainThisLayer_kJ - energyCostsThisLayer_kJ) / energyCostsThisLayer_kJ

        if eef > memoBestEEF    ; if it is the energetically best so far...
        [
          set memoBestPatch currentLayer            ; the ID of this foodsource..
          set memoBestEEF eef                       ; and the energetic efficiency are saved
        ]
      ]
     ]
   ]
 report memoBestPatch ; this might be negative, if no foodsource was found!
end

; *******************************************************************************

; ===============================================================================
; [PCH] Foraging_PatchChoiceProc
; Called by: Foraging_costs&choiceProc [COST-03], at the end of every trip of a surviving forager
; Context:   bee. currentTripDuration_s: duration of this trip without unloading [COST-03].
; Purpose:   the forager decides where to go on her next trip of this forage: same foodsource, the best layer of
;            the same patch, another known patch, or a new search (Wiegmann et al. 2003).
; Translate: yes
; ===============================================================================
to Foraging_PatchChoiceProc [ currentTripDuration_s ]
; [PCH-01] expectation and known list of this forage (nectar or pollen).
; [PCH-02] returningEmpty: she always goes to another patch (gotoNewLayergroup? true), myCurrentPatchPosition
;          stays -1, and her expectation does not change.
; [PCH-03] successful trip: position of her masterpatch in the known list (assertion if it is not in the list,
;          finding 15, see trans/netlogo-findings.md#finding-15; then -1).
;          unhappyProb = (trip duration - expectation) / trip duration, at least 0. Unhappy if random-float 1 <
;          0.1 + unhappyProb. New expectation = (expectation + trip duration) / 2.
;          NOTE: a novice has the expectation 0, so unhappyProb = 1 and she is ALWAYS unhappy after her first
;          successful trip of a forage (the comment in the code says "likely").
;          Worked example (times chosen by hand): expectation 300 s, trip 400 s: unhappyProb 0.25, unhappy with
;          probability 0.35, new expectation 350 s.
; [PCH-04] unhappy: activity returningUnhappyP or returningUnhappyN (she still unloads [UNLD]). If her foodsource is
;          already the best layer of the patch [BLYR], she goes to another patch. Otherwise she takes the best layer,
;          which is -1 if no layer has forage left (then she searches next time).
; [PCH-05] another patch: with probability 0.9 a random position from -1 to myCurrentPatchPosition - 1 (random
;          (myCurrentPatchPosition + 1) - 1, i.e. a closer patch, or -1), otherwise myCurrentPatchPosition + 1 (the
;          next farther one). A position outside the list means a new search (-1), otherwise the best layer of that
;          patch [BLYR] (-1 if it has no forage left).
;          After returningEmpty, myCurrentPatchPosition = -1 and "random 0" is 0 in NetLogo, so the position is -1
;          and she searches; in the other 10 % the position is 0, the closest known patch (a new search if she
;          knows none).
;          In Go: NetLogo's "random 0" gives 0, rand.IntN(0) panics. util.RandomInt needs this case.
;          Then pollensourceToGoTo or nectarsourceToGoTo = currentFoodsource, read at the start of the next trip of
;          this forage [FOR-02].
; determines if bees are still happy with their current food source (based on the duration of the trip). If not, they will either switch to the best layer/flowerspecies at the
; current patch or - if they already forage at the best layer/flowerspecies, they will switch to another patch/'layergroup' they know or search for a new one
; (note: expectation_Nectar/PollenTrip_s is 0 for a novice forager, hence they are likely to search new patches until they get more experienced)
; Ref: Wiegmann et al 2003, Physiology & Behavior 79 (2003) 561– 566

 let preferenceClosePatchesProb 0.9 ; heuristically determined to result in highest numbers of hibernating queens
 let happy? true ; defines whether or not a bee is still happy with her current food source
 let gotoNewLayergroup? false ; whether or not the bee is going to exploit a different flower patch
 let bestLayer -1 ; ID (who) of best food source in the current flower patch. As long as the bee is happy, it doesn't matter which foodsource is the best layer
 let myExpectation_s expectation_NectarTrip_s ; expectation of a bee about the duration of the trip
 let myKnownMasterpatchesList knownMasterpatchesNectarList
 let searchProbBase 0.1

 if pollenforager? = true ; some changes if a bee is a pollen forager and not a nectar forager
  [
    set myExpectation_s expectation_PollenTrip_s
    set myKnownMasterpatchesList knownMasterpatchesPollenList
  ]
 let myMasterpatchID -1
 let myCurrentPatchPosition -1

; the longer a trip takes in comparison to a bees' expectation, the higher is the probability to become unhappy. Expectations are then recalculated as the mean of the duration of current trip and the previous expectation
 ifelse activity = "returningEmpty"
   [ set gotoNewLayergroup? true] ;     unsuccessful bees always search for a new flower patch/'layergroup'
   [
     set myMasterpatchID [ masterpatchID ] of foodsource currentFoodsource
     if position myMasterpatchID myKnownMasterpatchesList = false [ AssertionProc ("No number for myMasterpatchID (Foraging_PatchChoiceProc) Possible reason: 2 flower patches (masterpatches, not just layers) at same location?") ]
     ; the "position" (in the list) of the currently used 'layergroup' in the myKnownMasterpatchesList:
     set myCurrentPatchPosition position myMasterpatchID myKnownMasterpatchesList ; NeLogo command "position": "On a list, reports the first position of item in list, or false if it does not appear."
     if myCurrentPatchPosition  = false [ set myCurrentPatchPosition -1 ] ; to avoid an error if myMasterpatchID is not part of the myKnownMasterpatchesList

     ; determine whether or not a bee becomes unhappy with her current foodsource:
     let unhappyProb (currentTripDuration_s - myExpectation_s) / currentTripDuration_s
       ;  bee compares her expectations on trip duration with the acutal duration
     if unhappyProb < 0 [ set unhappyProb 0 ] ; no negative probability
     ; the probability to search a new patch then depends on searchProbBase
     ; and her degree of unhappiness:
     if random-float 1 < (searchProbBase + unhappyProb) [ set happy? false ]
     let newExpectation (myExpectation_s + currentTripDuration_s) / 2 ; new expectation take duration of current and previous trips into account
     ; new expectation take duration of current and previous trips into account
     ifelse pollenforager? = true
      [ set expectation_PollenTrip_s newExpectation ]   ; as expectations for pollen trips
      [ set expectation_NectarTrip_s newExpectation ]   ; .. or for nectar trips
   ]

 if happy? = false
    [
      set activityList lput ":(" activityList   ; unhappy smiley added to activityList
      ifelse pollenforager? = true                         ; splitting returningUnhappy into two types
        [ set activity "returningUnhappyP" ]
        [ set activity "returningUnhappyN" ]
      set bestLayer Foraging_bestLayerREP currentFoodsource
      ifelse bestLayer = currentFoodsource
        [ set gotoNewLayergroup? true ] ; if bee is already foraging from the best layer, it will search for a completely now patch/'layergroup'
        [ set currentFoodsource bestLayer ]    ; .. otherwise it will stay at the current patch but switch to the best foodsource/flowerspecies here
    ]

 if gotoNewLayergroup? = true
   [
     set activityList lput "..." activityList
     let newPatchPosition -999
     ifelse random-float 1 < preferenceClosePatchesProb  ; the new patch has a similar distance to the colony as the old patch, but patches closer to the colony are preferred
       [ set newPatchPosition random (myCurrentPatchPosition + 1) - 1 ]  ; a random position < current position, includ. 0 and -1 (-1 results in search of a new 'layergroup'. Prob. decreases, the more patches are known)
       [ set newPatchPosition myCurrentPatchPosition + 1 ]
     ifelse newPatchPosition < 0 or newPatchPosition >= length myKnownMasterpatchesList
       [
         set currentFoodsource -1    ; bees will search for a completely new foodsource/'layergroup'
       ]
       [ set currentFoodsource Foraging_bestLayerREP item newPatchPosition myKnownMasterpatchesList ] ; bee goes to a patch ('layergroup') it already knows and chooses the best foodsource (layer) there
   ]
  ifelse pollenforager? = true
    [ set pollensourceToGoTo currentFoodsource ] ; the (new) current foodsource will be used for the next pollen foraging trip
    [ set nectarsourceToGoTo currentFoodsource ] ; the (new) current foodsource will be used for the next nectar foraging trip
end

; *******************************************************************************

; ===============================================================================
; [COST] Foraging_costs&choiceProc
; Called by: ForagingProc [FOR-04]
; Context:   bee
; Purpose:   costs of the trip in time, energy (paid by the colony) and mortality, then the choice of the next
;            foodsource [PCH].
; Translate: yes
; ===============================================================================
to Foraging_costs&choiceProc ; costs in time, energy and mortality
; [COST-01] returningEmpty (search without success, or foodsource empty): the colony pays searchLength_m *
;           flightCosts_kJ/m/mg * number * weight_mg, the trip takes searchLength_m / flightVelocity_m/s.
;           Death with 1 - (1 - MortalityForager_per_s * ForagingMortalityFactor) ^ trip duration [PAR-04].
;           DieProc ends her code (finding 28, see trans/netlogo-findings.md#finding-28).
;           Worked example from netlogo/_SYSTEM_BumbleSpecies_UK_01.csv, row B_terrestris (searchLength_m = 2500,
;           flightVelocity_m/s = 5), a worker of 100 mg, flightCosts_kJ/m/mg = 488.6 / 5 / 10^9 [SPEC-05],
;           ForagingMortalityModel "high" (1e-05 per s) and ForagingMortalityFactor 1 in
;           netlogo/_SYSTEM_Example_Farm_Parameters.csv: 0.0244 kJ, 500 s, death with probability 0.0050.
;           Speed and search length come from the colony's species, the flight costs from the bee's species (the
;           same species: Psithyrus does not forage, [ACT-04]).
; [COST-02] bringingNectar or bringingPollen: activity expForagingN or expForagingP. Handling time [HAND] of her
;           foodsource. The colony pays (2 * distance + handling time * flightVelocity * EnergyFactorOnFlower) *
;           flightCosts_kJ/m/mg * weight_mg * number, the trip takes 2 * distance / flightVelocity + handling time.
;           Death as in [COST-01].
;           NOTE: the handling time is computed AFTER the bee has taken her load [COLL]. If her load emptied the
;           foodsource, the filling level is 0 and the handling time is the maximum of 3600 s (finding 47, see
;           trans/netlogo-findings.md#finding-47).
;           Worked example (distance chosen by hand): worker of 100 mg, pollen foodsource 300 m away, handling time
;           292.2 s [HAND-02]: trip 2 * 300 / 5 + 292.2 = 412.2 s, (600 + 292.2 * 5 * 0.3) * 488.6 / 5 / 10^9 * 100 =
;           0.0101 kJ, death with probability 0.0041.
; [COST-03] assertion: the trip took time. Then [PCH] with the trip duration (personalTime_s now minus before the
;           trip, without unloading).
; first bees with activity = "returningEmpty" and then bees with  activity = "bringingNectar" or activity = "bringingPollen" are addressed to calculate time and energy spent on the trip;
; finally Foraging_PatchChoiceProc is called, as the future patch/flowerspecies choice is based on the time spent on the trip.

 let persTimeSave personalTime_s ; the current time
 let saveNumber number           ; number of individuals, this cohort/forager agent represents
 let saveWeight_mg weight_mg     ; save variable for weight of individual/s
 let saveFlightCosts_kJ/m/mg  [ flightCosts_kJ/m/mg ] of OneSpecies speciesID   ;FlightCosts set as the same for all foragers

 ; Test for errors
 if not member? caste ["worker" "queen"] [ AssertionProc (word stage " " caste " " who " shouldn't be foraging (Foraging_costs&timeProc)")]
 if saveFlightCosts_kJ/m/mg < 0 [ AssertionProc "saveFlightCosts local variable not set (Foraging_costs&timeProc)"]

; EMPTY BEES:
 if activity = "returningEmpty"
  [
    ; nectar store in the colony is reduced to reflect the energy consumed during the trip:
    let tripDuration_s 0
    ask Colony colonyID
    [
       set energyStore_kJ energyStore_kJ - ( [ searchLength_m ] of OneSpecies speciesIDcolony * saveFlightCosts_kJ/m/mg * saveNumber * saveWeight_mg )
       set tripDuration_s [ searchLength_m ] of OneSpecies speciesIDcolony / [ flightVelocity_m/s ] of OneSpecies speciesIDcolony
    ]
    set personalTime_s personalTime_s + tripDuration_s  ; some time has passed..
    ; a Bee dies during the foraging trip, unless she survives every single second:
    let survivalChance (1 - MortalityForager_per_s * ForagingMortalityFactor) ; probability to survive a single second of the foraging trip
                        ^ tripDuration_s        ; ... to survive EACH second of the trip
    let mortalityRisk 1 - survivalChance   ; risk to die = 1 - probability to survive
    if random-float 1 < mortalityRisk [ DieProc "foraging: empty" ]   ; does bee die?
  ]

; SUCCESSFUL FORAGERS:
 ; energy consumption of successful foragers:
 let handlingTime_s 0
 if activity = "bringingNectar" or activity = "bringingPollen"
  [
    if activity = "bringingNectar"
      [
        set handlingTime_s HandlingTime_s_REP currentFoodsource pollenForager?
        set activity "expForagingN"
        set activityList lput "Xn" activityList
      ]
    if activity = "bringingPollen"
      [
        set handlingTime_s HandlingTime_s_REP currentFoodsource pollenForager?
        set activity "expForagingP"
        set activityList lput "Xp" activityList
      ]
    let memoPatch currentFoodsource
    let tripDuration_s 0
    ask Colony colonyID
    [
      set energyStore_kJ energyStore_kJ -
           (
             2 * distance (Foodsource memoPatch) / SCALING_NLpatches/m ; bees have to fly to the patch and back, distance [NLpatches] / Scaling = [m]
                ; plus distances they fly within the patch, but reduced by rests on flowers
             + handlingTime_s
               * [ flightVelocity_m/s ] of OneSpecies speciesIDcolony * EnergyFactorOnFlower    ; [kJ] = [m * kJ/m + kJ/m * s * m/s]
            )
            * saveFlightCosts_kJ/m/mg * saveWeight_mg  ; flight costs (kJ) per m, dependent on the bees' weight
            * saveNumber                               ; multiplied by number of bees in the cohort
       set tripDuration_s (2 * distance (Foodsource memoPatch) / SCALING_NLpatches/m  / [ flightVelocity_m/s ] of OneSpecies speciesIDcolony) + handlingTime_s
    ]
    set personalTime_s personalTime_s + tripDuration_s    ; some time has passed..
    let survivalChance (1 - MortalityForager_per_s * ForagingMortalityFactor) ; probability to survive a single second of the foraging trip
                                                      ; ForagingMortalityFactor (set on GUI): allows to easliy modify foraging mortality
                        ^ tripDuration_s        ; ... to survive EACH second of the trip
    let mortalityRisk 1 - survivalChance   ; risk to die = 1 - probability to survive
    if random-float 1 < mortalityRisk [  DieProc "foraging: N or P forager" ]
    set activityList lput (word "HT:" precision handlingTime_s 1) activityList
  ]

  if personalTime_s - persTimeSave <= 0 [ AssertionProc "No time - or negative time - passed for this bee! (Foraging_costs&timeProc)" ]
  Foraging_PatchChoiceProc personalTime_s - persTimeSave ; the bee makes a choice about where to forage next, based on the trip duration
end

; *******************************************************************************

; ===============================================================================
; [UNLD] Foraging_unloadingProc
; Called by: ForagingProc [FOR-04]
; Context:   bee
; Purpose:   a successful forager puts her load into the colony stores.
; Translate: yes
; ===============================================================================
to Foraging_unloadingProc
  ; [UNLD-01] expForaging... or returningUnhappy...: energyStore_kJ + nectar load, pollenStore_g + pollen load, loads 0,
  ;           personalTime_s + timeUnloading of her species (165 s for B_terrestris in
  ;           netlogo/_SYSTEM_BumbleSpecies_UK_01.csv). Unloading is not part of the trip duration in [PCH].
  ;           Other activities (returningEmpty): assertion if she carries anything.
  ; successful foragers (irrespective whether they are happy or not) unload their nectar or pollen load
  ifelse activity = "expForagingN" or activity = "expForagingP" or activity = "returningUnhappyN" or activity = "returningUnhappyP"
  [
    let nectarIncrease nectarLoadSquadron_kJ
    let pollenIncrease pollenLoadSquadron_g

    ask Colony colonyID    ; load is added to the colony's stores:
    [
     set energyStore_kJ energyStore_kJ + nectarIncrease
     set pollenStore_g pollenStore_g + pollenIncrease
    ]
    ifelse activity = "expForagingN" or activity = "returningUnhappyN"
      [  set activityList lput (word "N+:" precision nectarIncrease 2) activityList ]
      [  set activityList lput (word "P+:" precision pollenIncrease 4) activityList ]
    set nectarLoadSquadron_kJ 0
    set pollenLoadSquadron_g 0
    set personalTime_s personalTime_s + [ timeUnloading ] of OneSpecies speciesID
  ]
  [ ; make sure bees with other activities don't carry nectar or pollen:
    if nectarLoadSquadron_kJ + pollenLoadSquadron_g > 0
      [ AssertionProc "Bee did not unload nectar or pollen in Foraging_unloadingProc!" ]
  ]
end

; *******************************************************************************

; ===============================================================================
; [AREA] TotalMapAreaREP
; Called by: OutputDailyProc [OUT-02], once
; Context:   observer
; Purpose:   area [km2] of the box around all foodsources (centre +- radius), limited to the world. Output only.
; Translate: yes (cheap), output only. SIMPLIFY: not needed for the model.
; ===============================================================================
to-report TotalMapAreaREP
 ; [AREA-01] max-one-of / min-one-of choose randomly among ties, but inside the with-local-randomness of
 ;           OutputDailyProc, and the coordinates of tied foodsources are equal anyway.

 let topSource max-one-of foodsources [ycor]
 let bottomSource min-one-of foodsources [ycor]
 let rightSource max-one-of foodsources [xcor]
 let leftSource min-one-of foodsources [xcor]

 let topCor [ycor] of topSource + ([radius_m]  of topSource * Scaling_NLpatches/m)
 let bottomCor [ycor] of bottomSource - ([radius_m]  of bottomSource * Scaling_NLpatches/m)
 let rightCor [xcor] of rightSource + ([radius_m]  of rightSource * Scaling_NLpatches/m)
 let leftCor [xcor] of leftSource - ([radius_m]  of leftSource * Scaling_NLpatches/m)

 if topCor > max-pycor [ set topCor max-pycor ]
 if bottomCor < min-pycor [ set bottomCor min-pycor ]
 if rightCor > max-pxcor [ set rightCor max-pxcor ]
 if leftCor < min-pxcor [ set leftCor min-pxcor ]

 let area_m2  ((topCor - bottomCor) * (rightCor - leftCor)) / (Scaling_NLpatches/m ^ 2)
 report area_m2 / (1000 * 1000) ; report real area of map in km2
end

; *******************************************************************************

; ===============================================================================
; [OUT] OutputDailyProc
; Called by: Go [GO-18] every evening, SetupWithoutClearingProc [INIT-12] once
; Context:   observer
; Purpose:   daily totals, plots and weather signs. with-local-randomness and random-seed ticks: nothing here
;            changes the random numbers of the model.
; Translate: partly: the totals; plots and signs are GUI only.
; ===============================================================================
to OutputDailyProc
 ; [OUT-01] totals. Read by the model: TotalHibernatingQueens, TotalQueens and TotalMales (next morning in
 ;          [SEAS-02], TotalHibernatingQueens also in [SEAS-03]). TotalQueens and TotalMales count all stages,
 ;          TotalHibernatingQueens all bees with activity "hibernate" (only queens hibernate).
 ;          Output only: TotalIBMColonies, TotalMatedQueens, TotalUnmatedQueens, TotalColonies, TotalBeeAgents,
 ;          TotalActiveBees (length of the queue after the loop), the mean weights (0 without such bees).
 ; [OUT-02] TotalMapArea_km2 once [AREA], then ColonyDensity_km2 every day: output only.
 ; [OUT-03] GUI ONLY, not translated: plots (PlottingProc) and weather signs.
 with-local-randomness    ; allows changing/switching off plots without changing the sequence of random numbers
 [
  random-seed ticks       ; local random seed, only valid within this procedure
  set TotalIBMColonies       count colonies with [ cohortBased? = false ]
  set TotalQueens            sum [ number ] of bees with [ caste = "queen" ]
  set TotalMatedQueens       sum [ number ] of bees with [ caste = "queen" and mated? = true ]
  set TotalUnmatedQueens     sum [ number ] of bees with [ caste = "queen" and mated? = false ]
  set TotalHibernatingQueens sum [ number ] of bees with [ activity = "hibernate"]
  set TotalColonies          count colonies
  set TotalBeeAgents         count bees
  set TotalMales             sum [ number ] of bees with [ caste = "male" ]
  set TotalActiveBees        length ActiveBeesSortedList
  ifelse count bees with [brood? = false and caste = "worker"] > 0
    [ set MeanWorkerWeight_mg   mean [ weight_mg ] of bees with [brood? = false and caste = "worker"] ]
    [ set MeanWorkerWeight_mg   0 ]
  ifelse count bees with [brood? = false and caste = "queen"] > 0
    [ set MeanQueenWeight_mg   mean [ weight_mg ] of bees with [brood? = false and caste = "queen"] ]
    [ set MeanQueenWeight_mg   0 ]
  ifelse count bees with [brood? = false] > 0
    [ set MeanAdultWeight_mg   mean [ weight_mg ] of bees with [brood? = false] ]
    [ set MeanAdultWeight_mg   0 ]

  if TotalMapArea_km2 = 0 and count foodsources > 0 [ set TotalMapArea_km2 TotalMapAreaREP ]
  if TotalMapArea_km2 > 0 [ set ColonyDensity_km2      TotalColonies / TotalMapArea_km2 ]

  if ShowPlots?  = true
  [
    PlottingProc "plot 1" GenericPlot1  ; PlottingProc is called repeatedly.. NOTE: some input is hidden behind this plot!

    ;; REMOVE SEMICOLON TO ADD MORE PLOTS:
    ; PlottingProc "plot 2" GenericPlot2
    ; PlottingProc "plot 3" GenericPlot3
    ; PlottingProc "plot 4" GenericPlot4
    ; PlottingProc "plot 5" GenericPlot5
  ]

  if ShowWeather? = true
  [
    ask Signs with [ shape = "sun"]
    [
      ifelse DailyForagingPeriod_s > 0
        [ show-turtle set label precision (DailyForagingPeriod_s / 3600) 1 ]
        [ hide-turtle set label " " ]
    ]   ; "sun" sign is shown, whenever there is an opportunity to forage

    ask Signs with [ shape = "cloud"]
    [
      ifelse DailyForagingPeriod_s < (4 * 3600)
        [ show-turtle ]
        [ hide-turtle ]
    ]   ; "cloud" sign is shown, whenever there is less than 4 hrs of foraging possible
  ]
 ]
end

; *******************************************************************************

to PlottingProc [ plotname plotChoice ]
  ;; NOTE: processes here still running with "local randomness" (see OutputDailyProc)
  set-current-plot plotname
  if plotChoice = "Foodsources sizes (histogram)"
    [
      set-plot-x-range 0 10
      create-temporary-plot-pen "N  "
      set-plot-pen-mode 1 ; 1: bars
      set-plot-pen-color black
      set-plot-pen-interval 1
      histogram [ size ] of Foodsources
    ]

  if plotChoice = "Matrilines (histogram)" ; NOTE: this plot does NOT correct for "number" (cohort size), hence IBM colonies will be overrepresented!
    [
      set-plot-x-range 0 140
      create-temporary-plot-pen "mtGene"
      set-plot-pen-mode 1 ; 1: bars
      set-plot-pen-color black
      set-plot-pen-interval 0.1
      histogram [ mtDNA ] of bees with [ caste = "queen" ]
    ]

  if plotChoice = "Genepool (histogram)" ; NOTE: this plot does NOT correct for "number" (cohort size), hence IBM colonies will be overrepresented!
    [
      let genepool []
      ask bees with [ caste = "queen" ]
       [
         foreach allelesList
           [ set genepool fput ? genepool ]
         foreach spermathecaList
           [ set genepool fput ? genepool ]
       ]
      set-plot-x-range 0 140
      create-temporary-plot-pen "alleles"
      set-plot-pen-mode 1 ; 1: bars
      set-plot-pen-color black
      set-plot-pen-interval 0.1
      histogram genepool ;
    ]

  if plotChoice = "Colony sizes (histogram)" and count Colonies > 0 ; NOTE: this plot does NOT correct for "number" (cohort size), hence IBM colonies will be overrepresented!
    [
      if (max [colonysize] of Colonies > 0)
      [
        set-plot-x-range 0 10
        set-plot-x-range  0 max [colonysize] of Colonies
        create-temporary-plot-pen "N  "
        set-plot-pen-mode 1 ; 1: bars
        set-plot-pen-color black
        set-plot-pen-interval 20
        histogram [ colonysize ] of Colonies
      ]
    ]

   if plotChoice = "Bee weights [mg] (histogram)"  ; NOTE: this plot does NOT correct for "number" (cohort size), hence IBM colonies will be overrepresented!
    [
      create-temporary-plot-pen "queens"
      set-plot-pen-color red
      set-plot-x-range  0 1500
      set-plot-y-range  0 40
      set-plot-pen-mode 1 ; 1: bars
      set-plot-pen-interval 50
      histogram [ weight_mg ] of bees with [brood? = false and caste = "queen"]

      create-temporary-plot-pen "workers"
      set-plot-pen-color black
      set-plot-pen-mode 1 ; 1: bars
      set-plot-pen-interval 50
      histogram [ weight_mg ] of bees with [brood? = false and caste = "worker"]

      create-temporary-plot-pen "males"
      set-plot-pen-color green
      set-plot-pen-mode 1 ; 1: bars
      set-plot-pen-interval 50
      histogram [ weight_mg ] of bees with [brood? = false and caste = "male"]
    ]


  if plotChoice = "Number of colonies"
   [
     set-plot-x-range 0 10
     create-temporary-plot-pen "# colonies"
     plotxy ticks count Colonies
   ]

   if plotChoice = "Number of adult queens"
   [
     set-plot-x-range 0 10
     create-temporary-plot-pen "# queens"
     plotxy ticks TotalAdultQueens
   ]


  if plotChoice = "Number of colonies for different species"
    [
      let col 5
      set-plot-x-range 0 10
      foreach SpeciesList
      [
        create-temporary-plot-pen ?
        set-plot-pen-color col
        plotxy ticks count colonies with [speciesNameColony = ? ]
        set col col + 10
      ]

    ]

  if plotChoice = "Foraging period max. [hrs]"
    [
     set-plot-x-range 0 10
     create-temporary-plot-pen "max. foraging"
     plotxy ticks DailyForagingPeriod_s / 3600
    ]

  if plotChoice = "Foraging trips daily"
  [
   ; set-plot-x-range 0 10
    create-temporary-plot-pen "N trips total"
    plotxy ticks TotalForagingTripsToday
  ]

  if plotChoice = "Food available"
    [
    ; set-plot-x-range 0 10
     create-temporary-plot-pen "Nectar_l"
       set-plot-pen-color yellow
       plotxy ticks NectarAvailableTotalToday_l
     create-temporary-plot-pen "Pollen_kg"
       set-plot-pen-color red
       plotxy ticks PollenAvailableTotalToday_kg
    ]

  if plotChoice = "Total adults"
  [
    set-plot-x-range 0 10
    create-temporary-plot-pen "Adults"
    plotxy ticks TotalAdults
  ]

  if plotChoice = "Species total adults"
    [
      let col 5
      set-plot-x-range 0 10
      foreach SpeciesList
      [
        create-temporary-plot-pen ?
        set-plot-pen-color col
        plotxy ticks sum [ number ] of  bees with [ speciesName = ? and brood? = false ] ;; and colonyID > 0 ]
        set col col + 10
      ]
    ]

  if plotChoice = "Species total adult queens"
    [
      let col 5
      set-plot-x-range 0 10
      foreach SpeciesList
      [
        create-temporary-plot-pen ?
        set-plot-pen-color col
        plotxy ticks sum [ number ] of  bees with [ speciesName = ? and brood? = false and caste = "queen" ]
        set col col + 10
      ]
    ]


   if plotChoice = "Species hibernating queens"
    [
      let col 5
      set-plot-x-range 0 10
      foreach SpeciesList
      [
        create-temporary-plot-pen ?
        set-plot-pen-color col
        plotxy ticks sum [ number ] of  bees with [ speciesName = ? and brood? = false and caste = "queen"  and activity = "hibernate"  ]
        set col col + 10
      ]
    ]

  if plotChoice = "Hibernating queens"
  [
    set-plot-x-range 0 10
    create-temporary-plot-pen  "N  "
    plotxy ticks sum [ number ] of bees with [ activity = "hibernate"]
  ]

  if plotChoice = "Total eggs"
    [
     set-plot-x-range 0 10
     create-temporary-plot-pen "N"
     ifelse ShowInspectedColony? = true
          [
            ifelse count colonies with [ who = InspectTurtle ] = 1
              [ plotxy ticks [allEggs] of Colony InspectTurtle]
              [ clear-plot ]
           ]
          [ plotxy ticks (TotalEggs) ]
    ]

  if plotChoice = "Stores: nectar [ml] & pollen [g]"  ; and count Colonies > 0
    [
     set-plot-x-range 0 10
     create-temporary-plot-pen "nectar"
     set-plot-pen-color yellow

     ifelse count Colonies = 0
       [ plotxy ticks 0 ]
       [
         ifelse ShowInspectedColony? = true
         [
           ifelse count colonies with [ who = InspectTurtle ] = 1
             [ plotxy ticks [energyStore_kJ] of Colony InspectTurtle / EnergyHoney_kJ/ml ]
             [ clear-plot ]
         ]
         [ plotxy ticks (mean [ energyStore_kJ ] of Colonies) / EnergyHoney_kJ/ml ]

       ]
     create-temporary-plot-pen "pollen"
     set-plot-pen-color orange
     ifelse count Colonies = 0
       [ plotxy ticks 0 ]
       [
         ifelse ShowInspectedColony? = true
         [
           ifelse count colonies with [ who = InspectTurtle ] = 1
            [ plotxy ticks [pollenStore_g] of Colony InspectTurtle ]
            [ clear-plot ]
         ]
         [ plotxy ticks (mean [ pollenStore_g ] of Colonies) ]
       ]
    ]

  if plotChoice = "Colony structures"
  [
   ifelse ShowInspectedColony? = true
   [
     ifelse count colonies with [ who = InspectTurtle ] = 1
     [
        set-plot-x-range 0 10
        create-temporary-plot-pen "Eggs"
          set-plot-pen-color blue
          plotxy ticks [allEggs] of Colony InspectTurtle
        create-temporary-plot-pen "Larvae"
          set-plot-pen-color yellow
          plotxy ticks [allLarvae] of Colony InspectTurtle
        create-temporary-plot-pen "Pupae"
          set-plot-pen-color brown
          plotxy ticks [allPupae] of Colony InspectTurtle
        create-temporary-plot-pen "Workers"
          set-plot-pen-color black
          plotxy ticks [allAdultWorkers] of Colony InspectTurtle
        create-temporary-plot-pen "Males"
          set-plot-pen-color green
          plotxy ticks [allAdultMales] of Colony InspectTurtle
        create-temporary-plot-pen "Queens"
          set-plot-pen-color red
          plotxy ticks [allAdultQueens] of Colony InspectTurtle
     ]
     [ clear-plot ]  ; plot is cleared after the previous 'inspected colony' has died
  ]

   [  ; if  ShowInspectedColony? = FALSE:
     set-plot-x-range 0 10
        create-temporary-plot-pen "Eggs"
          set-plot-pen-color blue
          plotxy ticks TotalEggs
        create-temporary-plot-pen "Larvae"
          set-plot-pen-color yellow
          plotxy ticks TotalLarvae
        create-temporary-plot-pen "Pupae"
          set-plot-pen-color brown
          plotxy ticks TotalPupae
        create-temporary-plot-pen "Workers"
          set-plot-pen-color orange
          plotxy ticks TotalAdultWorkers
        create-temporary-plot-pen "Males"
          set-plot-pen-color green
          plotxy ticks TotalAdultMales
        create-temporary-plot-pen "Queens"
          set-plot-pen-color black
          plotxy ticks TotalAdultQueens
     ]
    ]

  if plotChoice = "Switchpoints"
  [
    set-plot-x-range 0 50
    create-temporary-plot-pen "SP"
    set-plot-pen-color black
    set-plot-pen-mode  1
    histogram [ switchPointDate - eusocialPhaseDate ] of Colonies with [ eusocialPhaseDate + switchPointDate < NotSetHigh ]
  ]

  if plotChoice = "Sex ratio"
  [
    set-plot-y-range 0 2
    create-temporary-plot-pen "M:Q"
    set-plot-pen-color black
    set-plot-pen-mode  0

    if TotalAdultQueens > 0
    [
      plot TotalAdultMales / TotalAdultQueens
    ]
  ]

  if plotChoice = "Tongue lengths workers (histogram)"
  [
    set-plot-x-range 0 20
    create-temporary-plot-pen "tongue"
    set-plot-pen-color black
    set-plot-pen-mode  1

    histogram [ glossaLength_mm ] of bees with [ caste = "worker" and stage = "adult"]
  ]

  if plotChoice = "Tongue lengths queens (histogram)"
  [
    set-plot-x-range 0 20
    create-temporary-plot-pen "tongue"
    set-plot-pen-color black
    set-plot-pen-mode  1

    histogram [ glossaLength_mm ] of bees with [ caste = "queen" and stage = "adult"]
  ]

  if plotChoice = "Biomass (dw) [kg]"
  [
    set-plot-x-range 0 10
    ;set-plot-y-range 0 0.1
    create-temporary-plot-pen  "biomass"
    plotxy ticks sum [weight_mg] of bees * mean [number] of bees / 1000000 / 2.64   ; 2.64: derived from Sage 1982, Tab. 1: mean wet:dry weight for diptera/hymenoptera for lengths of 2 - 22mm (see SB_Submodels.xlsx
  ]

  if plotChoice = "Biomass (dw) [kg] / AbundanceBoost" and TotalBeeAgents > 0
  [
    set-plot-x-range 0 10
    ;set-plot-y-range 0 1
    create-temporary-plot-pen  "biomass"
    plotxy ticks (sum [weight_mg] of bees * mean [number] of bees / 1000000 / 2.64)  / AbundanceBoost ; 2.64: derived from Sage 1982, Tab. 1: mean wet:dry weight for diptera/hymenoptera for lengths of 2 - 22mm (see SB_Submodels.xlsx
  ]

  if plotChoice = "Age distributions bee agents (histogram)"  ; NOTE: this plot does NOT correct for "number" (cohort size), hence IBM colonies will be overrepresented!
   [
     create-temporary-plot-pen "adults"
     set-plot-pen-color black
     set-plot-x-range  0 500
     set-plot-y-range  0 40
     set-plot-pen-mode 1 ; 1: bars
     set-plot-pen-interval 20
     histogram [ adultAge ] of bees with [brood? = false ]

     create-temporary-plot-pen "brood"
     set-plot-pen-color orange
     set-plot-pen-mode 1 ; 1: bars
     set-plot-pen-interval 20
     histogram [ broodAge ] of bees with [brood? = true ]
   ]

end

; ********************************************************************************************************************************************************************************

; ===============================================================================
; [DATE] DateREP
; Called by: UpdateMorning_Proc
; Context:   observer
; Purpose:   date string for the interface, e.g. "1  January 1". Every year has 365 days.
;            The global Date is only shown in the interface, no model procedure reads it.
; Translate: no (display only). Note: Day is computed separately in UpdateMorning_Proc.
; ===============================================================================
to-report DateREP
  let month-names (list "January" "February" "March" "April" "May" "June" "July" "August" "September" "October" "November" "December")
  let days-in-months (list 31 28 31 30 31 30 31 31 30 31 30 31)
  let year floor (ticks / 365.01) + 1
  if ticks = 0 [ set year 0 ]
  let month 0
  let dayOfYear remainder ticks 365
  if dayOfYear = 0 [ set dayOfYear 365 ]
  let dayOfMonth 0
  let sumDaysInMonths 0
  while [ sumDaysInMonths < dayOfYear ]
  [
    set month month + 1
    set sumDaysInMonths sumDaysInMonths + item (month - 1) days-in-months
    set dayOfMonth dayOfYear - sumDaysInMonths + item (month - 1) days-in-months
  ]
  let result ""
  if month > 0
    [ set result (word dayOfMonth "  " (item (month - 1) month-names) " " year )]
  report result
end

; *******************************************************************************

; ===============================================================================
; [FPER] Foraging_periodREP
; Called by: UpdateMorning_Proc, only if Day > 0
; Context:   observer
; Purpose:   length of today's foraging period [s], from the parameter Weather. Result goes to DailyForagingPeriod_s.
;            Foraging is possible from Sunrise_s (8:00) to Sunrise_s + DailyForagingPeriod_s (see StimForaging...REP).
; Translate: yes
; ===============================================================================
to-report Foraging_periodREP
  ; [FPER-01] default -1 if Weather matches none of the options below
  let foragingPeriod_s -1
  let foragingHoursList [ ]
  ; [FPER-02] Weather = "foragingHoursExample": daily foraging hours for one year, item (Day - 1).
  ;           NOTE: the list has 366 items, not 365. Item 42 is ".5" right after a "0" (probably meant as "0.5"),
  ;           Compared to the probably intended list, day 42 gets 0 instead of 0.5 and from day 43 on each day
  ;           gets the value intended for the previous day. Item 366 is never read.
  ;           Keep the list exactly as it is for an identical model.
  let foragingHoursExample [ 0  3.1  0  0  0  1.5  0  0.1  0  0  1.7  1.6  0  0  0  0  0  0  0  0  1.5  5  0  3.2  0  0  0  0.2  0  0  0  0.1  0.9  5.9  3.5  6.9  1.3  7.7  2.3  4.6  2.2  0 .5 9.2  0  8  3.2 4.1  0  9  9.1  7.3  5.7  4.9  0  12.1  6.5  7.9  7.9  11.1  2.8  0  2.8  6  5.7  0  4  10.1  2.9  10.1  0  11.4  6.3  9.9  4.4  7.5  8  12.3  8.7  10.3  3.7  11.3  13.2  14  4.2  7.7  8.2  7.2  9.2  5  13.1  10.5  3.5  11.1  13.6  6.2  8.4  7.8  8.5  9.8  6.5  4.1  10.8  12.5  15.1  10.1  4.3  7  9.4  8.9  7.5  7.8  6.6  11.4  12.1  12.4  11.9  10.1  14.7  7.8  13.1  3.3  16.6  14.8  17.9  5.7  0.2  2.9  10  14.7  16.2  15.8  5.3  5.8  2.5  6  15.2  1.3  13.1  11.2  2  12.9  9.7  2.1  17.3  5.7  8.5  13.1  18.5  1.7  6.7  13.8  0.5  0.8  15.7  4.9  11.4  11.9  3.8  11.7  7.1  21.2  17.7  1.8  12.3  15.7  16.9  16.8  9.9  3.6  20.4  13  5.1  0.6  11.7  2.1  4.7  13.9  13.8  1.4  0.3  18.4  14.8  12.8  3.7  13.5  4.7  0.3  5.5  4  17.5  1.7  0.3  14.9  12.4  11.6  8.5  4.5  11.1  16  13.2  13.8  0.7  7.1  14.3  3.4  2.2  5.6  10.6  3.4  15.5  15.6  12.8  15  14  5.9  15.5  9.1  2  1  3.2  9.3  3  3.1  14  10.2  1  9.7  8.8  3.8  1.9  11.9  9.3  6.5  6.6  8.4  4.3  7.2  1.5  11.4  10.4  13.5  1.2  6  4.4  13.5  12.4  8  9.3  5.9  0.9  6.8  5.9  9.1  10.5  6  7.9  2.3  0.8  0  7.9  11  1.3  8.7  6.5  6.6  7.6  0  0  9.4  7.1  6.4  4  6.6  0  2.7  0  0  7.8  0  8.7  0.3  2  4.8  1.8  0.9  0  0  7.2  5.8  6.5  0  1.1  0  0  0.7  6.3  1.3  0  5.5  1.4  2.8  0  0  0  4  0  1.4  5.1  0  0  2.1  0  0.5  0  1  0  0  2.3  0  0  0  1.4  0.6  0  0  0  0  0.8  0  0  1  0.9  0  0  0  0  0  0  2.3  0  0  1.9  1.4  0  0  0  1.5  0  0  0  1  1.9  0  0  3.4  0  0  1  0  0  0  0  0  0  1.6 ]
  if Weather = "foragingHoursExample"
    [
      set foragingHoursList foragingHoursExample
      set foragingPeriod_s (item (day - 1) foragingHoursList) * 3600
    ]
  ; [FPER-03] Weather = "Constant N hrs": N hours every day. Allowed N: 24, 20, 16, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1.
  ;           Default in _SYSTEM_Parameters.csv: "Constant 8 hrs"
  if Weather = "Constant 24 hrs" [ set foragingPeriod_s 24 * 3600 ]
  if Weather = "Constant 20 hrs" [ set foragingPeriod_s 20 * 3600 ]
  if Weather = "Constant 16 hrs" [ set foragingPeriod_s 16 * 3600 ]
  if Weather = "Constant 12 hrs" [ set foragingPeriod_s 12 * 3600 ]
  if Weather = "Constant 11 hrs" [ set foragingPeriod_s 11 * 3600 ]
  if Weather = "Constant 10 hrs" [ set foragingPeriod_s 10 * 3600 ]
  if Weather = "Constant 9 hrs" [ set foragingPeriod_s 9 * 3600 ]
  if Weather = "Constant 8 hrs" [ set foragingPeriod_s 8 * 3600 ]
  if Weather = "Constant 7 hrs" [ set foragingPeriod_s 7 * 3600 ]
  if Weather = "Constant 6 hrs" [ set foragingPeriod_s 6 * 3600 ]
  if Weather = "Constant 5 hrs" [ set foragingPeriod_s 5 * 3600 ]
  if Weather = "Constant 4 hrs" [ set foragingPeriod_s 4 * 3600 ]
  if Weather = "Constant 3 hrs" [ set foragingPeriod_s 3 * 3600 ]
  if Weather = "Constant 2 hrs" [ set foragingPeriod_s 2 * 3600 ]
  if Weather = "Constant 1 hrs" [ set foragingPeriod_s 1 * 3600 ]
  report foragingPeriod_s
end

; *******************************************************************************

to CreateSignsProc
  create-signs 1  ; Weather symbol: Sun
  [
    setxy max-pxcor - 6 max-pycor - 16
    set shape "sun"
    set size 11
    set color 44.2
    hide-turtle
  ]

  create-Signs 1  ; Weather symbol: Cloud
  [
    setxy max-pxcor - 10 max-pycor - 17
    set shape "cloud"
    set size 11
    set color grey - 2
    hide-turtle
  ]

  create-Signs 1  ;  Symbol for FIND-Button
  [
    set color red
    set shape "circletarget"
    set size 30
    hide-turtle
  ]

  create-brushSigns 1  ;  Symbol for brush sign
  [

    ifelse CircularBrush? = true
      [ set shape "circle" ]
      [ set shape "square" ]
    hide-turtle
  ]

end


; **************************************************************************************
; ======   BUTTONS   ===   BUTTONS   ===   BUTTONS   ===   BUTTONS   ===   BUTTONS   ===
; **************************************************************************************


;;to ActivityListButtonProc
;;type "day: " type day print " (species caste colony bee age activities) "
;;
;;; foragers sorted by "colonyID" and then by "who"
;;foreach sort-on [ speciesID * 1000000000000000 + colonyID * 10000000 + who ]  bees with [ stage = "adult" and colonyID >=  0]
;;  [ ask ?
;;     [
;;       type speciesName type " "
;;       if caste = "worker"  [ type "W" type " " ]
;;       if caste = "queen" and mated? = true [ type "Q" type " " ]
;;       if caste = "queen" and mated? = false [ type "q" type " " ]
;;       if caste = "male" and mated? = false [ type "M" type " " ]
;;       type colonyID type " "
;;       type who type " "
;;       type adultAge type " "
;;       print activityList ] ]
;;end


; *******************************************************************************


to VersionTestProc ; to test whether the model was changed
 let expectedValue 37618 ; (37618: 2023-05-16)   ; (28690: 2020-07-15)  ; (46703: 2020-06-03) ; (29447:  2020-01-28)  ;  12485: 2018-07-27
 set GenericPlot1 "Number of colonies for different species" ; not really needs setting, as output runs with "local randomness"
 set MyMap "_SYSTEM_Sussex1.png"
 set MyParametersFile "_SYSTEM_Parameters.csv"
 set ProjectsOwnParameterFile? false
 ClearProc
 set RAND_SEED 1
 random-seed RAND_SEED
 if ProjectsOwnParameterFile? = true
  [
    set MyParametersFile (word remove "_SYSTEM_" MyMap)  ; the parameter file of this project has the same name as the map used, but make sure, system files cannot be overwritten
    set MyParametersFile (word remove ".png" MyParametersFile)  ; MyMap is an image file but MyParametersFile is not - delete extension!
    set MyParametersFile (word MyParametersFile "_Parameters.csv") ; identifier for parameter file and correct extension
  ]
 PanelSettingProc
 ReadAllParametersProc
 set BeeSpeciesInitialQueensList [ ["B_hortorum" 20] ["B_hypnorum" 20] ["B_lapidarius" 20] ["B_pascuorum" 20] ["B_pratorum" 20] ["B_terrestris" 100] ["Psithyrus" 20] ]
 set N_Badgers 5
 ParametersProc
 CreateFoodsourcesProc
 CreateSpeciesProc
 CreateBadgersProc
 CreateInitialQueensProc
 UpdateMorning_Proc
 CreateSignsProc
 OutputDailyProc
 if ShowGrid? = true
  [
    ask patches with [ remainder pxcor round (Gridsize * Scaling_NLpatches/m) = 0 ] [ set pcolor black ]
    ask patches with [ remainder pycor round (Gridsize * Scaling_NLpatches/m) = 0 ] [ set pcolor black ]
    ask patch 290 5 [ set  plabel-color black set plabel word Gridsize " m" ]
  ]
 repeat 2 * 365
  [
    Go
    if AssertionViolated = true
     [
       ask patches [ set pcolor red ]
       stop
      ]
  ]
 set ProjectsOwnParameterFile? true ; *MB RC* back to dafeult setting of ProjectsOwnParameterFile?
 let testValue TotalBeesEverProduced + TotalHibernatingQueens + TotalMales + TotalAdultWorkers + TotalFoodSources

 ifelse testValue = expectedValue
  [ user-message (word "No deviation detected from the official Beesteward (2020) version (Test value: " expectedValue ")") ]
  [
    type testValue type "    Difference: " print testValue - expectedValue
    user-message "CHANGES MADE TO THE MODEL OR INPUT FILES!"
  ]

end

; *******************************************************************************






;;;======================================================================================================================================================================================================================================================================
;;;::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

;;;   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT -   BEESCOUT ;;;

;;;::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
;;;======================================================================================================================================================================================================================================================================



to BS_ColourCorrectionsMapProc
  ask patches
  [
    set originalColor pcolor  ;; the color of the (grid) patch in the original file
    set plabel-color black
    set flowerPatchID -1
    if remainder pcolor 10 < Black_th [ set pcolor black ]
    if remainder pcolor 10 > White_th [ set pcolor white ]
  ]

  ask habitats
  [
    let memoColorID habitatColourID
    let memoColorMin colourRangeMin
    let memoColorMax colourRangeMax

    ask patches with [ pcolor >= memoColorMin and pcolor <= memoColorMax and (pcolor != BorderColor)]
      [ set pcolor memoColorID ]
  ]
  ask patches [ set patchColor pcolor ]
end

; *******************************************************************************

to ButtonLoadExistingMapProc ; only called by button!
   user-message "Choose one of the maps you have created (image '.png' file)"
   let myChosenMap user-file  ; reports the complete path - however, only the filename is required!


   show myChosenMap

   if myChosenMap != false   ; 2019-10-14 (*SOLITARY*)
   [
     set myChosenMap reverse myChosenMap ;; as position resports only the first (and not the last) occurrence, string is reversed, e.g. gnp.mraF_elpmaxE\DRAWETS_EEB\:C
     let cutHere position "\\" myChosenMap  ; this is the filename + extension, but reversed
     if cutHere = false [ set cutHere position "/" myChosenMap ] ; *MB RC* FOR MAC USERS (example: "/Users/ABC/Desktop/Beemodel/MyMap.png")
     set myChosenMap substring myChosenMap 4 cutHere   ; reversed filename without extension, ; e.g. mraF_elpmaxE
     set myChosenMap reverse myChosenMap ; this is the actual filename
     set myChosenMap remove "_Foodsources" myChosenMap ; in case a foodsource (txt) file was chosen
     set myChosenMap remove "_Parameters" myChosenMap ; in case a parameter (csv) file was chosen
     set MyParametersFile (word myChosenMap "_Parameters.csv")
     set MyMap (word myChosenMap ".png")
     Setup
   ]
end

; *******************************************************************************

;;to ButtonDefineFarmareaProc ; Currently not in use
;;  ask foodsources
;;  [
;;    ifelse pcolor = black
;;     [
;;       set farmland? true
;;       set MyFarmlandPatches (word MyFarmlandPatches " " who " ")
;;     ]
;;     [ set farmland? false ]
;;  ]
;;  ask patches with [ pcolor = black ]
;;  [
;;    set pcolor pcolorSave
;;  ]
;;end

; *******************************************************************************

to ButtonUseCurrentMapProc
  let myName (word remove ".png" MyMap)
  let prelimName user-input "Set a new name for your map (or leave blank to overwrite): "
  if prelimName != "" [ set myName prelimName ]
  set myName (word remove "_SYSTEM_" myName)  ; make sure, system files cannot be overwritten!
  set MyMap (word myName ".png")
  ask turtles [ hide-turtle ] ; we don't want to see bee etc. on the map!
  export-view (word myName ".png")  ; image file of the map is created
  SaveLoadSettingsProc "Save!" "" ; settings are saved
  BS_ImportNewMapProc FALSE  ; FALSE: no user input required
end

; *******************************************************************************

to BS_ImportNewMapProc [ userInput? ]
  let readFromTextFile? false
  clear-all
  stop-inspecting-dead-agents
  reset-ticks
  if RAND_SEED != 0 [ random-seed RAND_SEED ]

  ReadAllParametersProc

  if user-yes-or-no? "Select a new habitat input file for this map? (If uncertain, press 'No')"
   [ set HabitatsFile FilenameREP true ]  ; true: filename has extension already added

  CreateHabitatsProc

  set BorderColor 125.12345678987654 ; a unique color most likely not occuring on the map (~magenta)
  set OutputWordResult ""
  ask patches [ set pcolor BorderColor ] ; pcolor set to a unique color, to determine the borders of the map, after the map has been loaded
  set PatchColoursList []

  foreach sort habitats
  [
    ask ? [ if habitatSwitchedOn? [ set PatchColoursList lput habitatColourID PatchColoursList ] ]
  ]
  ifelse userInput? = true
    [
      ifelse  user-yes-or-no? "Load scan/image file? (click 'No' to load a text file)"
      [
        set MyMap FilenameREP true
        import-pcolors MyMap
       ]
      [
        set readFromTextFile? true
        BS_ReadMapFromTextProc ; import-pcolors takes place in this procedure
      ]
    ]
    [ import-pcolors MyMap ] ; (i.e. if userInput? = false)

  if readFromTextFile? = false [ BS_Dialogue_ScalingProc ]
  BS_ColourCorrectionsMapProc
  BS_AnalyseProc

  ask patches [set pcolor grey ]
  ask patches with [  member? patchColor PatchColoursList = true] [ set pcolor patchColor ]
  SaveLoadSettingsProc "Save!" ""  ; create new Parameter file
  BS_WriteBumbleBeehaveOutProc userInput?
  Setup

end

; *******************************************************************************

to-report DataFromTextMapREP
  ; used when map is read in from TextMap with the new, GIS compatible format, result is the relevant number in the data line
  let dataline file-read-line
  let datalineRev reverse dataline
  let firstBlankPosition position " " datalineRev
  let resultRev substring datalineRev 0 firstBlankPosition ; incl. position 0, excludes position 3
  set datalineRev remove " " resultRev
  let result read-from-string reverse datalineRev
  report result
end

; *******************************************************************************

to BS_ReadMapFromTextProc
  let textFileToOpen FilenameREP false
  set MyMap (word textFileToOpen ".png")
  file-open (word textFileToOpen ".txt")
  set GIS_ncols DataFromTextMapREP
  set GIS_nrows DataFromTextMapREP
  set GIS_xllcorner DataFromTextMapREP
  set GIS_yllcorner DataFromTextMapREP
  set BS_Scaling_m/NLpatches DataFromTextMapREP
  set GIS_NoDataValue DataFromTextMapREP
  let leftMargin (max-pxcor - GIS_ncols) / 2
  let bottomMargin (max-pycor - GIS_nrows) / 2
  foreach sort patches
  [
    ask ?
    [
      if (pxcor >= leftMargin and pxcor < GIS_ncols + leftMargin) and (pycor >= bottomMargin and pycor < GIS_nrows + bottomMargin) and file-at-end? = false
      [
        set pcolor file-read
      ]
    ]
  ]
  file-close
  ask patches
    [
      set originalColor pcolor  ;; the color of the (grid) patch in the original file
      set plabel-color black
      set flowerPatchID -1
      set patchColor pcolor  ;; saves the color after rounding
     ]
end

; *******************************************************************************

to BS_Dialogue_ScalingProc
 set BS_Scaling_m/NLpatches 1 / Scaling_NLpatches/m  ; scaling in BEESCOUT is 1 / scaling in Bumble-BEEHAVE
 let distance_NLpatches 0
 let p1 nobody
 let p2 nobody
 let memoColorP1 0
 let memoColorP2 0

 let userChoice1 user-one-of "Choose a method to define the scaling of your map"
 [
   "Scaling is already defined - no changes needed"
   "Direct Input"
   "Distance left - right side"
   "Distance top - bottom"
   "Distance any two points"

 ]

 if userChoice1 = "Distance left - right side" [ set distance_NLpatches max-pxcor - min-pxcor ]
 if userChoice1 = "Distance top - bottom" [ set distance_NLpatches max-pycor - min-pycor ]
 if userChoice1 = "Distance any two points"
 [
   let userHappy? false
   let pointColor red
   user-message "Please select now two reference points of known distance via two mouse clicks (make sure speed-slider is set to 'normal speed')"

   while [ userHappy? = false ]
   [
     while [ p1 = nobody ]
     [
       if mouse-down?
        [
          set p1 patch mouse-xcor mouse-ycor
          ask p1
          [
           set memoColorP1 pcolor
           set pcolor pointColor
          ]
         ]
        display
     ]
    wait 0.5
    while [ p2 = nobody ]
     [
       if mouse-down?
        [
          set p2 patch mouse-xcor mouse-ycor
          ask p2 ; patch mouse-xcor mouse-ycor
          [
           set memoColorP2 pcolor
           set pcolor pointColor
          ]
         ]
        display
     ]

     let userChoiceHappiness user-one-of "Are you happy with your reference points?"
     [
      "Yes - continue"
      "No - do it again"
      "No - do it again with different point colors"
     ]

    if userChoiceHappiness = "Yes - continue" [ set userHappy? true ]
    if userChoiceHappiness = "No - do it again" or userChoiceHappiness = "No - do it again with different point colors"
    [

      ask p1 [ set pcolor memoColorP1 ]
      ask p2 [ set pcolor memoColorP2 ]
      set p1 nobody
      set p2 nobody
      set memoColorP1 0
      set memoColorP2 0
      display
    ]
    if userChoiceHappiness = "No - do it again with different point colors"
    [
      set pointColor read-from-string user-one-of "Choose the colour of your reference points:"
      [
        "Black"
        "White"
        "Grey"
        "Blue"
        "Green"
        "Yellow"
        "Red"
        "Green"
      ]
    ]
  ] ; while user unhappy
  ask p1 [ set distance_NLpatches distance p2 ]
 ]  ; "Distance any two points"

 if userChoice1 != "Scaling is already defined - no changes needed" and userChoice1 != "Direct Input"
   [ set BS_ScaleDistance_m read-from-string user-input "Real distance [m] is (e.g. 150): " ]

 if userChoice1 = "Distance any two points"
 [
   ask p1 [ set pcolor memoColorP1 ]
   ask p2 [ set pcolor memoColorP2 ]
 ]
 if userChoice1 != "Scaling is already defined - no changes needed" and userChoice1 != "Direct Input"
   [ set BS_Scaling_m/NLpatches BS_ScaleDistance_m / distance_NLpatches ] ;; real distance [m] divided by distance of grid points

 if userChoice1 = "Direct Input"
   [ set BS_Scaling_m/NLpatches read-from-string user-input "Scaling is [m/grid cell] (e.g. 25): " ]
end

; *******************************************************************************

to BS_AnalyseProc

  ask turtles with [ breed != habitats ]  [ die ]
  ask turtles [ hide-turtle ]

  let currentColor 0
  let currentPatchID -1
  let flowerPatchCounter 0
  set Repetitions round (MaxPatchRadius_m / BS_Scaling_m/NLpatches)    ; # of repetition depends on the scale of the landscape

  foreach sort patches
  [
    ask ?   ;; determines flowerpatches: same-coloured (nlogo-)patches with ID -1 are searched, it gets a new ID and all connected (nlogo-)patches with the same colour get the same ID
    [
      if member? patchColor PatchColoursList
      [
        if flowerPatchID < 0 ;; if patch is not identified yet (flowerPatchID is patches-own variable, set to -1 in BS_ColourCorrectionsMapProc)
        [
          set flowerPatchID flowerPatchCounter
          set currentColor patchcolor ;; colour of the flower patch is the colour of the "firstPatchOfFlowerpatch"
          set firstPatchOfFlowerpatch true
          set currentPatchID flowerPatchID

          let search-patches patches in-radius Repetitions
          repeat Repetitions
          [
           ask search-patches with [(patchcolor = currentColor) and (flowerPatchID = currentPatchID)] ;; connected (nlogo-)patches around the firstPatchOfFlowerpatch are searched defined as part of this flower patch
            [
              ask neighbors with [(patchcolor = currentColor) and (flowerPatchID = -1)]
                [ set flowerPatchID currentPatchID ]
             ]
          ]
          set flowerPatchCounter flowerPatchCounter + 1
        ]
      ]
      set pcolorSave pcolor ; ***GTD*** for BBCT_WriteGridcellstoPatchesProc so we know pcolor of grid cells 2023-08-29
      set pcolor lime  ; to show progress of map analysis
   ]
   display
  ]
  if WriteGridcellsToPatchesLink? = true [ BBCT_WriteGridcellsToPatchesProc ]  ; ***MB*** BBCT 2022-02-25

  ask patches with [ flowerPatchID >= 0 ] [ set flowerPatchID flowerPatchID + count turtles ] ; in the original BEESCOUT model, all turtles were cleared at the beginning of
  ; this procedure, now, habitat-turtles are not cleared, hence flowerPatchID needs to be increased by the number of (habitat) turtles

  set Npatches currentPatchID + 1  ; as 1st patch has id 0
  BS_CreatePatchStatisticsProc  ;; creates "patchStatistics" (turtles) to store data of the flower patches   ; CALL A PROCEDURE
  BS_DetermineSizeProc                              ; CALL A PROCEDURE

end

; *******************************************************************************

to BS_CreatePatchStatisticsProc
  let currentXcor 0
  let currentYcor 0
  let currentWho 0
  let currentColor 0

  create-PatchStatistics Npatches ; Npatches is set in BS_AnalyseProc and equals the number of identified food patches
     [
       set size 2
       set shape "circle"
       set currentWho Who
       set patchInfo "no info"
       ; define the patch location by calculating the mean x and y-coordinates
       ; of the grdicells (Netlogo patches) that are part of this food patch:
       set xcor mean [ pxcor ] of patches with [ flowerPatchID = currentWho ]
       set ycor mean [ pycor ] of patches with [ flowerPatchID = currentWho ]
       set currentColor patchcolor
       if currentWho != flowerPatchID ; i.e. if calculated location is outside of the
                                      ; actual food patch area:

         [
           ask min-one-of patches with [ flowerPatchID = currentWho ] [distance myself]
           [
             set currentXcor pxcor
             set currentYcor pycor
             set currentColor patchcolor
           ]
           setxy currentXcor currentYcor
         ]
       set color currentColor - 1
       set label-color white
       set label who
       let memoFlowerSpeciesList []
       let memoPatchType -1
       let patchcolorMemo patchcolor

       ask habitats with [ habitatColourID = patchcolorMemo and habitatSwitchedOn? = true ]
       [
         set memoFlowerSpeciesList flowerspecieslist
         set memoPatchType habitatType ; NOTE: this flowerspecieslist is the habitats-own variable
       ]
       set patchType memoPatchType
       set flowerSpeciesList memoFlowerSpeciesList    ; NOTE: here, flowerspecieslist is a patchstatistics-own variable
     ]
end

; *******************************************************************************

to BS_DetermineSizeProc
 let currentWho 0
 foreach sort patchStatistics
 [
  ask ?
  [
   set currentWho Who
   set areaPx (count patches with [flowerPatchID = currentWho])
   set areaSqm round(areaPx * BS_Scaling_m/NLpatches * BS_Scaling_m/NLpatches)
   set perimeter_m BS_PerimeterREP
   ]
 ]
end


; *******************************************************************************

to-report BS_PerimeterREP
 let whoPatch who
 let borderCells 0

 ask patches with [  flowerPatchID = whoPatch ]
 [
   let pcolorMemo patchcolor
   if count neighbors with [ patchcolor != pcolorMemo ] > 0
     [ set borderCells borderCells + 1 ]
 ]
  set perimeter_m borderCells * BS_Scaling_m/NLpatches
  report perimeter_m
end

; *******************************************************************************

to CreateHabitatsProc

 set AllCSOList AllCSOListREP ; *MB RC*
 set FlowerSpeciesList_AllCSOsList [] ; *MB RC*
 set Patchtype_CSOsList [] ; *MB RC*
 ifelse file-exists? HabitatsFile ; _SYSTEM_Habitats.csv (defined in Parameter.csv)
 [
  set HabitatDataCSV csv:from-file HabitatsFile   ; read file & save data; the csv file contains information about which habitat types are represented by which colour and the relative abundance of flower species
  let headerList item 0 HabitatDataCSV   ; the header of the csv table is saved in headerList:  ["habitatColourID" "colourRangeMin" "colourRangeMax" "habitatSwitchedOn?" "habitatType" "ONLY FLOWER DATA BEYOND THIS COLUMN!" "Alsike_clover" "Bugle" ...]
  let firstColumnWithFlowerspecies -999 ; *MB RC*
  carefully ; *MB RC* with or without exclamation mark in habitat input file (as it may cause problems)
  [ set firstColumnWithFlowerspecies (position  "ONLY FLOWER DATA BEYOND THIS COLUMN!" headerList) + 1 ] ; the column of the first plant species (probably Alsike_clover)
  [ set firstColumnWithFlowerspecies (position  "ONLY FLOWER DATA BEYOND THIS COLUMN" headerList) + 1 ]

  foreach but-first HabitatDataCSV ; goes through all 'lines' (except of header) in ordered way
   [
     let currentFlowerList []
     let myHabitatType "none"
     let column 0
     let nameOfCurrentList first ?
     create-habitats 1
     [
       set habitatColourID item (position  "habitatColourID" headerList) ? ; searches for "habitatColourID" in the header to identify the column,
       set colourRangeMin item (position  "colourRangeMin" headerList) ?
       set colourRangeMax item (position  "colourRangeMax" headerList) ?
       set habitatType item (position  "habitatType" headerList) ?
       set habitatSwitchedOn? item (position  "habitatSwitchedOn?" headerList) ?
       foreach ? ; goes through all 'columns' of this 'line' to collect data to populate flowerspecieslist:
       [
         let content ? ; the content of a single 'cell'
         if column >= firstColumnWithFlowerspecies and content > 0
         [
           set content precision content 3  ; content here represents the relative abundance of a flower species in the current habitat type
           let speciesNameString (word "[" "\"" item column  headerList "\"" )
           set currentFlowerList lput (word speciesNameString " " content "]") currentFlowerList
         ]
         set column column + 1
        ]
       set flowerspecieslist currentFlowerList
       carefully ; *MB RC* to avoid error message for non CSO habitats, as habitatColourID is a number in that case
       [
         if member? "FlowerSpeciesList_" nameOfCurrentList ; *MB RC* if current habitat describes a CSO
         [
           set FlowerSpeciesList_AllCSOsList lput currentFlowerList FlowerSpeciesList_AllCSOsList
           if habitatType != "undefined" [ set Patchtype_CSOsList lput (word "\"" habitatType "\"") Patchtype_CSOsList] ; habitatType e.g. "Legume"
           ;type "currentFlowerList: " show currentFlowerList
         ]
       ]
       []
   ] ; end CREATE HABITATS
  ]  ; end "foreach but-first HabitatDataCSV"
 ]   ; end if(else) file-exists?
 [ ; ELSE: if file doesn't exist:
     user-message (word "The specified HabitatsFile file cannot be loaded: " HabitatsFile)
  ]
end

;;; *******************************************************************************

; ===============================================================================
; [CSO] AllCSOlistREP
; Called by: ParametersProc [PAR-06]
; Context:   observer
; Purpose:   names of the stewardship options (CSO). These are the habitatType values of all rows in the
;            HabitatsFile whose habitatColourID contains "FlowerSpeciesList_".
;            For _SYSTEM_Habitats.csv: ["Legume" "Margin" "newCSO_Legume" "BirdBumble_Margin" "GameCover_Plot" "Plot"].
;            CreateLayersProc uses the list to recognise entries like ["Margin"] in a flowerSpeciesList.
; Translate: yes. The HabitatsFile is therefore needed for a simulation run, not only for map processing.
; ===============================================================================
to-report AllCSOlistREP  ; *MB RC* NEW Reporter-procedure!
 let resultList []
 ; [CSO-01] read the whole HabitatsFile (also stored in the global HabitatDataCSV)
 ifelse file-exists? HabitatsFile ; _SYSTEM_Habitats.csv (defined in Parameter.csv)
 [
  set HabitatDataCSV csv:from-file HabitatsFile   ; read file & save data; the csv file contains information about which habitat types are represented by which colour and the relative abundance of flower species
  let headerList item 0 HabitatDataCSV   ; the header of the csv table is saved in headerList:  ["habitatColourID" "colourRangeMin" "colourRangeMax" "habitatSwitchedOn?" "habitatType" "ONLY FLOWER DATA BEYOND THIS COLUMN!" "Alsike_clover" "Bugle" ...]
  ; [CSO-02] keep rows whose habitatColourID is a string containing "FlowerSpeciesList_", in file order.
  ;          Numeric IDs make member? fail, "carefully" skips these rows silently.
  foreach but-first HabitatDataCSV ; goes through all 'lines' (except of header) in ordered way
  [
    let colID item (position  "habitatColourID" headerList) ?
    carefully ; to avoid error message for non CSO habitats, as habitatColourID is a number in that case
    [ if member? "FlowerSpeciesList_" colID [ set resultList lput item (position  "habitatType" headerList) ? resultList ]]
    [] ; no action required
  ]
 ]
 [ ; ELSE: if file doesn't exist:
   user-message (word "The specified HabitatsFile file cannot be loaded: " HabitatsFile)
 ]
 report resultList
end

;;; *******************************************************************************

to BS_WriteBumbleBeehaveOutProc [ userInput? ]
 let userName ""
 ifelse userInput? = true
  [
    let userNamePrelim user-input (word "Name of your map: " remove "_SYSTEM_" substring MyMap 0 (length MyMap - 4) ".png" " (leave blank to not change name or insert new name (no extension, no quotation marks)): ")
    if length userNamePrelim > 4 and item (length userNamePrelim - 4) userNamePrelim = "."  ; item (length userNamePrelim - 4) defines the position of the dot, as file extension is 3 characters long
      [ set userNamePrelim substring userNamePrelim 0 (length userNamePrelim - 4)] ; removes file extensions
    ifelse userNamePrelim = ""
      [ set userName substring MyMap 0 (length MyMap - 4)]
      [ set userName userNamePrelim ]
   ]
  [ set userName remove ".png" MyMap ]
 set userName (word remove "_SYSTEM_" userName)  ; to make sure that system files are not overwritten!
 set FoodsourcesFile (word userName "_Foodsources.txt")
 set MyMap (word userName ".png") ; the name of the png image file that is going to be created
 ask turtles [ hide-turtle ]   ; we don't want to see bees etc. on the map!
 export-view (word userName ".png") ; here, the actual map image is created
 if file-exists? FoodsourcesFile [ file-delete FoodsourcesFile ] ; new file will be created - delete the old first!
 file-open FoodsourcesFile ; file-open creates a new file, if it doesn't exist yet!
 file-print BS_Scaling_m/NLpatches  ; 1. line: only one value, the scaling
 file-print count patchStatistics   ; 2. line: only one value, tnumber of food patches
 ;; NOTE: file format was modified for Beestew, NEW: perimeter_m REMOVED:  quantityPollen_g proteinPollenProp quantityNectar_l concentration_mol/l startDay stopDay corollaDepth_mm nectarFlowerVolume_myl intFlowerTime_s
 ;; file-print "id patchType patchColour xcor ycor size_sqm quantityPollen_g proteinPollenProp quantityNectar_l concentration_mol/l startDay stopDay corollaDepth_mm nectarFlowerVolume_myl intFlowerTime_s flowerSpeciesList perimeter_m info"
 file-print "id patchType patchColour xcor ycor size_sqm flowerSpeciesList perimeter_m info" ; 3. line: header
 foreach sort patchStatistics
 [
   ask ?   ; now the actual data for each food patch are written in the file:
   [
     file-type (who - count habitats) file-type " "  ; number of habitat-turtles subtracted, to make sure, ID listed in foodsource text file is identical to "who" of that foodsource
     file-type "\""
     file-type patchType
     file-type "\""
     file-type " "
     file-type color + 1 file-type " "
     file-type precision xcor 3 file-type " "
     file-type precision ycor 3 file-type " "
     file-type precision areaSqm 1 file-type " "
     file-type flowerSpeciesList  file-type " "
     file-type perimeter_m  file-type " "
     file-write patchInfo ; printed as string i.e. with " "
     file-print (" ")
   ]
 ]
 file-close
end

; *******************************************************************************

to DrawProc
 let finished? false ; set to true, when the mouse pointer leaves the map
 let startTime timer
 while [ finished? = false ] ; this loop is continuously run while the mouse pointer remains on the map
 [
   let clickedXcor mouse-xcor  ; current position of the mouse
   let clickedYcor mouse-ycor
   ask turtles with [ breed != brushSigns ] [ hide-turtle ]  ; hide all bees etc.
   ask brushSigns
       [
         setxy mouse-xcor mouse-ycor  ; brush is located at the location of the mouse
         set size BrushSize      ; brush sign gets the right size
         ifelse CircularBrush? = true  ; brush shaoe either circular or square
           [ set shape "circleline2" ] ; "circle"
           [ set shape "squareline" ] ; "square"
         show-turtle ; brush becomes visible
         if SetColour != "Restore"
          [ set color read-from-string SetColour ]
         display
       ]
   if mouse-down?  ; the user starts drawing!
   [
     let currentColor grey
     if SetColour != "Restore" ; SetColour is chosen by user (button 3), "Restore" erases unsaved drawings
       [ set currentColor read-from-string SetColour ]
     ifelse CircularBrush? = true
       [ ; circular brush
          ask patches with [ distancexy (round clickedXcor) (round clickedYcor) <= (BrushSize / 2) ]
            [
              ifelse SetColour = "Restore"
               [ set pcolor pcolorSave ]   ; erasing
               [ set pcolor currentColor ] ; drawing
             ]
       ]
       [ ; square brush
          ask patches with [ (pxcor >= clickedXcor - (BrushSize / 2) and pxcor <= clickedXcor + (BrushSize / 2))
                              and (pycor >= clickedYcor - (BrushSize / 2) and pycor <= clickedYcor + (BrushSize / 2)) ]
                             [
                               ifelse SetColour = "Restore"
                                [ set pcolor pcolorSave ]   ; erasing
                                [ set pcolor currentColor ] ; drawing
                             ]
       ]
   ]
   ifelse CircularBrush? = true  ; calculate area covered by brush size
       [ set  BrushArea_ha (pi * ((BrushSize / Scaling_NLpatches/m) / 2) ^ 2) / 10000 ] ; circular brush
       [ set  BrushArea_ha (BrushSize / Scaling_NLpatches/m) ^ 2 / 10000 ] ; square brush
   ask brushSigns [ if mouse-inside? = false [ hide-turtle ] ] ; make sure brush is hidden, once "Modifying" is finished
   if mouse-inside? = false and timer - startTime > 2 ; user has 2s to move the mouse inside the map at the beginning. Moving it out again end "Drawing"
     [ if mouse-inside? = false [ set finished? true ] ]
 ] ; end of "while"
end

; *******************************************************************************

to SaveLoadSettingsProc [ SaveOrLoad? suffix ]  ; SaveOrLoad? can be: "SaveOrLoad!" "Save!" "Load!"
                                                ; suffix: either "" or set by user to specify map swith CSO, e.g. "Margins" (see StewardshipOptionsUpdateFoodsourcesProc)
 let choice ""
 if SaveOrLoad? = "SaveOrLoad!"
   [ set choice user-one-of "Do you want to save the current setting for this particular map? Or would you like to import the setting from another map?" ["Save current setting" "Import from another map/Parameters file"]]
 if SaveOrLoad? = "Load!"[ set choice "Import from another map/Parameters file" ]
 if SaveOrLoad? = "Save!"[ set choice "Save current setting" ]
 if choice = "Save current setting"
 [
   let header ""
   ifelse file-exists? "_SYSTEM_Parameters.csv"
     [
       file-open "_SYSTEM_Parameters.csv"
       set header csv:from-row file-read-line
       file-close
     ]
     [ user-message "Can't find input file '_SYSTEM_Parameters.csv'" ]

   let parameterValues [] ; this will create line 2 in the parameter file (e.g.
   foreach header ; header is a list of all parameters that are defined in the parameter file
                  ; i.e. AbundanceBoost  BeeSpeciesInitialQueensListAsString  Backgroundcolour...
    [
     let nextCommand (word "set MyValue " ? ) ; problem here ? refers to a string but my actually represent either a string or a number
     run nextCommand ; runs a command, e.g. set MaxHibernatingQueens 10000
     ifelse is-string? MyValue = true  ;  if string, "" need to be added:            (MyValue: global, as "run" cannot access local variable)
       [ set parameterValues lput (word "\"" MyValue "\"") parameterValues ]
       [ set parameterValues lput MyValue parameterValues ]
    ]
   let newParametersList []
   set newParametersList lput header newParametersList
   set newParametersList lput parameterValues newParametersList

   if behaviorspace-run-number = 0  ; if run via BehaviorSpace then behaviorspace-run-number is > 0 and MyParametersFile is not renamed here! This is important, as a specific
                                    ; parameter file needs to be created for each BehavSpace run (see SetupBehaviorSpace)
   [
     set MyParametersFile (word remove "_SYSTEM_" MyMap)  ; make sure, system files cannot be overwritten!
     if item (length MyParametersFile - 4) MyParametersFile = "." [ set MyParametersFile substring MyParametersFile 0 (length MyParametersFile - 4)] ; removes file extensions
     set MyParametersFile (word remove suffix MyParametersFile)
     set MyParametersFile (word MyParametersFile suffix "_Parameters.csv")
   ]
   csv:to-file MyParametersFile newParametersList
  ]

 if choice = "Import from another map/Parameters file"  ; imports the parameter file (but not the map) from another project
 [
   let myChosenParameterfile user-file  ; reports the complete path - however, only the filename is required!
   ifelse member? "_Parameters.csv" myChosenParameterfile  ; the chosen file is a parameter file
     [
       set myChosenParameterfile reverse myChosenParameterfile ;; as position resports only the first (and not the last) occurrence, string is reversed
       let cutHere position "\\" myChosenParameterfile  ; this is the filename + extension, but reversed
       if cutHere = false [ set cutHere position "/" myChosenParameterfile ] ; *MB RC* FOR MAC USERS (example: "/Users/ABC/Desktop/Beemodel/MyMap.png")
       set myChosenParameterfile substring myChosenParameterfile 0 cutHere   ; reversed filename without extension
       set myChosenParameterfile reverse myChosenParameterfile ; this is the actual filename
     ]
     [
       ; the chosen file is not a parameter file but a map or foodsources file
       set myChosenParameterfile reverse myChosenParameterfile ;; as position resports only the first (and not the last) occurrence, string is reversed
       let cutHere position "\\" myChosenParameterfile  ; this is the filename + extension, but reversed
       if cutHere = false [ set cutHere position "/" myChosenParameterfile ] ; *MB RC* FOR MAC USERS (example: "/Users/ABC/Desktop/Beemodel/MyMap.png")
       set myChosenParameterfile substring myChosenParameterfile 4 cutHere   ; reversed filename without extension
       set myChosenParameterfile reverse myChosenParameterfile ; this is the actual filename
       set myChosenParameterfile remove "_Foodsources" myChosenParameterfile ; this is the correct map name
       set myChosenParameterfile (word myChosenParameterfile suffix "_Parameters.csv")
     ]

   ; myChosenParameterfile has now the correct parameter file name
   ifelse file-exists? myChosenParameterfile
    [
      let memoOwnParameterfile? ProjectsOwnParameterFile?
      set ProjectsOwnParameterFile? false ; needs to be false to load a different parameters file
      set MyParametersFile myChosenParameterfile
      user-message (word "Load this parameter file: " MyParametersFile)
      ReadAllParametersProc ; the new parameter settings are loaded
      Setup
      set ProjectsOwnParameterFile? memoOwnParameterfile?
    ]
    [ user-message "No Parameter file is linked to the chosen map!" ]
 ]
end

; *******************************************************************************

to ButtonDisplayButtonsProc
 let buttonLabelsAndCommandsList
 [
   ["DISPLAY OPTIONS" "" ]
   [ "ShowCohorts" "set ShowCohorts? " ]
   [ "ShowDeadCols" "set ShowDeadCols? " ]
   [ "ShowFoodsources" "set ShowFoodsources? " ]
   [ "ShowGrid" "set ShowGrid? " ]
   [ "ShowInspectedColony" "set ShowInspectedColony? " ]
   [ "ShowMasterpatchesOnly" "set ShowMasterpatchesOnly? " ]
   [ "ShowNests" "set ShowNests? " ]
   [ "ShowPlots" "set ShowPlots? " ]
   [ "ShowQueens" "set ShowQueens? " ]
   [ "ShowSearchingQueens" "set ShowSearchingQueens? " ]
   [ "ShowWeather" "set ShowWeather? " ]
  ]
 VirtualButtonsProc buttonLabelsAndCommandsList
end

; *******************************************************************************

to ButtonAdvancedSetupOptionsProc
 let buttonLabelsAndCommandsList
 [
   ["ADVANCVED SETUP OPTIONS" "" ]
   [ "KeepDeadColonies" "set KeepDeadColonies? " ]
   [ "MergeHedges" "set MergeHedges? " ]
   [ "MinSizeFoodSources" "set MinSizeFoodSources? " ]
   [ "RemoveEmptyFoodSources" "set RemoveEmptyFoodSources? " ]
   [ "SexLocus" "set SexLocus? " ]
   [ "StopExtinct" "set StopExtinct? " ]
   [ "UnlimitedMales" "set UnlimitedMales? " ]
  ]
 VirtualButtonsProc buttonLabelsAndCommandsList
end

; *******************************************************************************

to-report  BS_SwitchValueButtonREP [ command ]
 set command remove "set " command
 if command = "" [ set command "false" ]
 set command (word "set SwitchOn " command)  ; run cannot set local variables to a new value!
 run command
 report SwitchOn
end

; *******************************************************************************

to VirtualButtonsProc [ buttonLabelsAndCommandsList ]
 ask patches [ set pcolor 9 ]
 ask turtles [ hide-turtle ]
 let buttonXinit min-pxcor + 60
 let buttonYinit max-pycor - 16
 let buttonX buttonXinit
 let buttonY buttonYinit
 let labelXshift -10
 let labelYshift -2
 let buttonsYdistance 8
 let buttonsXdistance 20
 let headerShift_x 20
 let leave? false
 let save? false
 let apply? false

 foreach buttonLabelsAndCommandsList
 [
   create-buttons 1 ; the BUTTON
    [
      setxy buttonX buttonY
      set size 7
      set color 7
      set myLabel item 0 ?
      set myCommand item 1 ?
      set exitButton? false
      set headerButton? false
      if myCommand = ""
       [ set headerButton? true
         hide-turtle ]
      set on? BS_SwitchValueButtonREP myCommand
      ifelse on? = true
        [ set shape "switchButtonOn" ]
        [ set shape "switchButtonOff" ]
    ]
  create-buttonLabels 1  ; the LABEL
    [
      setxy buttonX + labelXshift buttonY + labelYshift
      set shape "invisible"
      set color grey
      set size 0.1
      set label-color black
      set label item 0 ?
      if item 1 ? = ""
      [ set xcor xcor + headerShift_x ]
    ]
  set buttonY buttonY -  buttonsYdistance
  if buttonY < 1.5 * buttonsYdistance
  [
    set buttonX buttonX + labelXshift
    set buttonY buttonYinit
  ]
 ]
    create-buttons 1 ; the APPLY & SAVE BUTTON
    [
      setxy max-pxcor - 20 max-pycor - 20
      set shape "circle"
      set size 12
      set color green
      set myLabel "APPLY & SAVE"
      set exitButton? true
      set on? false
    ]

  create-buttonLabels 1  ; the LABEL
    [
      setxy (max-pxcor - 20 + labelXshift) (max-pycor - 20 + labelYshift)
      set shape "invisible"
      set color grey
      set size 0.1
      set label-color black
      set label "APPLY & SAVE"
    ]

   create-buttons 1 ; the APPLY BUTTON
    [
      setxy max-pxcor - 20 max-pycor - 40
      set shape "circle"
      set size 12
      set color green
      set myLabel "APPLY"
      set exitButton? true
      set on? false
    ]
  create-buttonLabels 1  ; the LABEL
    [
      setxy (max-pxcor - 20 + labelXshift) (max-pycor - 40 + labelYshift)
      set shape "invisible"
      set color grey
      set size 0.1
      set label-color black
      set label "APPLY"
    ]

  create-buttons 1 ; the CANCEL BUTTON
    [
      setxy max-pxcor - 20 max-pycor - 60
      set shape "circle"
      set size 12
      set color red
      set myLabel "CANCEL"
      set exitButton? true
      set on? false
    ]
  create-buttonLabels 1  ; the LABEL
    [
      setxy (max-pxcor - 20 + labelXshift) (max-pycor - 60 + labelYshift)
      set shape "invisible"
      set color grey
      set size 0.1
      set label-color black
      set label "CANCEL"
    ]

  while [ leave? = false ]
  [
    if mouse-down?
    [
      let chosenButton nobody
      ask patch mouse-xcor mouse-ycor
       [
         if count buttons with [ distance myself < (buttonsYdistance / 2) ] > 0
           [ set chosenButton [who] of one-of buttons with [ distance myself < (buttonsYdistance / 2) ] ]
        ]
      if chosenButton != nobody
      [
        ask button chosenButton
        [
         ifelse on? = false
         [ set on? true set shape "switchButtonOn" ]
         [ set on? false set shape "switchButtonOff" ]
        ]
        display
        wait 0.2
      ]
    ]

    ask buttons with [ myLabel = "APPLY & SAVE" ]
     [
       if on? = true
        [
          set leave? true
          set save? true
         ]
     ]

    ask buttons with [ myLabel = "APPLY" ]
     [
       if on? = true
        [
          set leave? true
          set apply? true
         ]
     ]

    ask buttons with [ myLabel = "CANCEL" ]
     [
       if on? = true
        [
          set leave? true
          set save? false
         ]
     ]
  ]  ; while leave? false

  if save? = true or apply? = true
  [
    let commandList []
    foreach sort-on [ who ] buttons
    [ ask ?
      [
        ifelse on? = true
          [
            if myCommand != "" and myCommand != 0
             [
               set myCommand (word myCommand "true")
               set commandList lput myCommand commandList
             ]
          ]
          [
            if myCommand != "" and myCommand != 0
            [
              set myCommand (word myCommand "false")
              set commandList lput myCommand commandList
            ]
          ]
      ]
    ]
    foreach commandList [ run ? ]
  ]
  ask buttons [ die ]
  ask buttonLabels [ die ]
  UpdateViewProc
  if save? = true [ SaveLoadSettingsProc "Save!" ""]
end

; *******************************************************************************

to UpdateViewProc
  ask deadCols [ set color white set size 1 set label "" ]
  ask foodsources [ set color colorMemo ]
  ask Colonies [ set label ColonySize ]
  ifelse showFoodSources?
   [
     ifelse showMasterPatchesOnly?
      [
        ask Foodsources with [masterPatch?] [show-turtle]
        ask Foodsources with [not masterPatch?] [hide-turtle]
      ]
      [ ask Foodsources [show-turtle]]
   ]
   [ ask foodsources [hide-turtle]]
  ifelse showSearchingQueens?
   [ ask bees with [ caste = "queen" and colonyID = -1 and activity != "hibernate" ] [show-turtle]]
   [ ask bees with [ caste = "queen" and colonyID = -1 and activity != "hibernate" ] [hide-turtle]]
  ifelse showCohorts?
   [ ask bees with [ shape = "halfline" ] [show-turtle]]
   [ ask bees with [ shape = "halfline" ] [hide-turtle]]
  ifelse showQueens?
   [ ask bees with [ caste = "queen" and mated? = true ] [show-turtle]]
   [ ask bees with [ caste = "queen" and mated? = true ] [hide-turtle]]
  ifelse showNests?
   [ ask colonies [show-turtle] ask storebars [show-turtle]] ; *MB RC*
   [ ask colonies [hide-turtle] ask storebars [hide-turtle]] ; *MB RC*
  ifelse showDeadCols?
   [ ask deadCols [show-turtle]]
   [ ask deadCols [hide-turtle]]
  ask badgers [ show-turtle]
  let labelPatch patch 295 5
  ifelse showGrid?
  [
      ask patches [ set pcolor pcolorSave ]
      ask patches with [ remainder pxcor round (gridsize * Scaling_NLpatches/m) = 0 ] [ set pcolor black ]
      ask patches with [ remainder pycor round (gridsize * Scaling_NLpatches/m) = 0 ] [ set pcolor black ]
      ask labelPatch [ set  plabel-color black set plabel word gridsize " m" ]
  ]
  [
    ask patches [ set pcolor pcolorSave ]
    ask labelPatch [ set plabel ""]
  ]
end

; *******************************************************************************

to ButtonBackgroundImageProc
  user-message "Select an image file to be used as background image"
  set BackgroundImage user-file
  import-pcolors BackgroundImage
  ask patches [ set satelliteColor pcolor ]
end

;;; *******************************************************************************

to-report FilenameREP [ extension? ]
  let path user-file
  set path reverse path ;; as position resports only the first (and not the last) occurrence, string is reversed
  let cutHere1 0
  if extension? = false [ set cutHere1 1 + position "." path ]
  let cutHere2 position "\\" path  ; this is the filename + extension, but reversed
  if cutHere2 = false [ set cutHere2 position "/" path ] ; *MB RC* FOR MAC USERS (example: "/Users/ABC/Desktop/Beemodel/MyMap.png")
  set path substring path cutHere1 cutHere2   ; reversed filename without extension
  let myFilename reverse path ; this is the actual filename
  report myFilename
end

; *******************************************************************************

to ButtonSelectFieldProc
 let finished? false
 ask signs with  [ shape = "circletarget" ]  [ show-turtle ] ; pointer becomes visible
 let startTime timer
 while [ finished? = false ]
 [
   let clickedXcor mouse-xcor  ; updated continuously!
   let clickedYcor mouse-ycor
   ask signs with  [ shape = "circletarget" ]  [ setxy mouse-xcor mouse-ycor ] ; pointer is following the mouse
   if mouse-down?
     [
       ask min-one-of foodsources with [ masterpatch? = true ] [ distancexy clickedXcor clickedYcor] ; closest masterpatch is selected
       [
         ifelse member? who SelectedFieldsList = false  ; if the masterpatch ID of the selected field is not already in the list of selected fields..
         [
           ;if member? "Crop" patchType    ; and the field is a crop
           ifelse member? "Crop" patchType and length flowerspeciesList = 1      ; and the field is a crop without a CSO already applied
           [
             set SelectedFieldsList lput who SelectedFieldsList ; then the masterpatch ID is added to the list of selected fields
             let memoWho who
             ask foodsources with [ masterpatchID = memoWho ]
             [
               ifelse member? ["Plot"] flowerspeciesList or member?  ["Margin"] flowerspeciesList or member? ["Legume"] flowerspeciesList
                [ set shape "csodeselected" ]   ; mark a field to remove the CSO
                [ set shape "csoselected" ]     ; mark a selected field
             ]
             wait 0.2
           ]
           [ user-message "Stewardship options can only be applied to crop fields" ]
         ]
         [ ; if it had been selected already, it is now de-selected!
           set SelectedFieldsList remove who SelectedFieldsList
           let memoWho who
           ask foodsources with [ masterpatchID = memoWho ] [ set shape "circle" ] ; gets back its original shape
           wait 0.2
         ]
       ]
     ]
   if mouse-inside? = false and timer - startTime > 2 ; user has 2s to move the pointer on the map
    [
      ask signs with  [ shape = "circletarget" ] [ hide-turtle ]
      if mouse-inside? = false [ set finished? true ] ; if pointer is moved outside, loop is stopped
    ]
 ]
end

; *******************************************************************************

to ButtonStewardshipOptionsProc
 ; UK Mid-Tier Countryside Stewardship Options: legume: AB15, margin: AB8, plot: AB1
 CreateHabitatsProc ; habitat agents needed to access their data (flower lists/abundances). They will die in the subsequent Setup
 let marginWidth_m 0
 let marginLength_m 0
 let plotArea_m2 0
 let cssArea_m2 0
 let cssFlowerspeciesList []
 let positionCSO position StewardshipOption AllCSOList  ; *MB RC*
 set cssFlowerspeciesList item positionCSO FlowerSpeciesList_AllCSOsList
 if member? "Margin" StewardshipOption ;   *MB RC*
  [
    set marginWidth_m read-from-string user-input "How wide [m] is your margin?"
    set marginLength_m read-from-string user-input "How long [m] is your margin?"
  ]

 ; get the CSO areas:
 if member? "Plot" StewardshipOption
  [
    set plotArea_m2 10000 * read-from-string user-input "Which area [ha] would you like to set aside?"
  ]

 ; apply CSOs to selected fields:
 foreach SelectedFieldsList
 [
   let cssSpeciesList []
   let cssAbundanceList []

   ; get the flower species & abundances:
   foreach cssFlowerspeciesList  ;; ;; goes through all items (item e.g. ["Bugle" 0]) e.g.  ; cssFlowerspeciesList (Plot): [["Alsike_clover" 24.727] ["Bugle" 0] ["Burdock" 0] ["Oilseed_rape" 0] ["Giant_bindweed" 0] ["Common_knapweed" 9.833] ["Greater_knapweed" 0] ["Rosebay_willowherb" 0] ["Marsh_thistle" 0] ["Spear_thistle" 0] ["Hawthorn" 0] ["Foxglove" 0] ["Wild_teasel" 0] ["Vipers_bugloss" 0] ["Ground_ivy" 0] ["Bluebell" 0] ["St_Johns_wort" 0] ["Field_scabious" 0] ["White_dead_nettle" 0] ["Red_dead_nettle" 0] ["Birdsfoot_trefoil" 37.333] ["Selfheal" 3.5] ["Blackthorn" 0] ["Buttercup" 0] ["Dog_rose" 0] ["Bramble" 0] ["Average_Willow" 0] ["Ragwort" 0] ["Hedge_woundwort" 0] ["Comfry" 0] ["Dandelion" 0] ["Red_clover" 3.737] ["White_clover" 0] ["Tufted_vetch" 27.8] ["Common_vetch" 0] ["Crop_Field_beans" 0] ["Crop_Oilseed_rape" 0] ["Crop_Maize" 0]]
   [
     let nextItem read-from-string ? ; e.g. the item ["Common_vetch" 1] is made into the list [Common_vetch 1], i.e. loses the double quotes
     set cssSpeciesList lput item 0 nextItem cssSpeciesList  ; e.g. [Alsike_clover Common_knapweed Spear_thistle ..]
     set cssAbundanceList lput item 1 nextItem cssAbundanceList  ; e.g. [10 14 10..]
   ]
   ask foodsource ?
   [
     set stewardshipSpeciesList lput StewardshipOption stewardshipSpeciesList ; StewardshipOptions: e.g. "Margin" "Plot" "Legume"
     let i 0
     ; calculate CSO areas:
     if member? "Margin" StewardshipOption ;  *MB RC*
      [ set cssArea_m2 marginWidth_m * marginLength_m ]
     if member? "Plot" StewardshipOption  ;  *MB RC*
      [ set cssArea_m2 plotArea_m2 ]
     if member? "Legume" StewardshipOption  ;  *MB RC*
      [ set cssArea_m2 area_sqm ]
     if cssArea_m2 > area_sqm
     [
       user-message "Area for stewardship options of one or more fields larger than the actual field!"
       set cssArea_m2 area_sqm
     ]

     foreach cssSpeciesList ; e.g. cssSpeciesList: [Alsike_clover Bugle Burdock Oilseed_rape Giant_bindweed Common_knapweed Greater_knapweed Rosebay_willowherb Marsh_thistle Spear_thistle Hawthorn Foxglove Wild_teasel Vipers_bugloss Ground_ivy Bluebell St_Johns_wort Field_scabious White_dead_nettle Red_dead_nettle Birdsfoot_trefoil Selfheal Blackthorn Buttercup Dog_rose Bramble Average_Willow Ragwort Hedge_woundwort Comfry Dandelion Red_clover White_clover Tufted_vetch Common_vetch Crop_Field_beans Crop_Oilseed_rape Crop_Maize]
     [
       let currentAbundance item i cssAbundanceList ; this describes the flower density of margin species in the margin. However, total patch/field area is larger, hence density must be reduced:
       set currentAbundance precision (currentAbundance * (cssArea_m2 / area_sqm)) 3
       set patchInfo (word cssArea_m2)
       set stewardshipSpeciesList lput (word "[" ? " " currentAbundance "]") stewardshipSpeciesList
       set i i + 1
     ]

     ; now the flower abundance in the actual patch needs to be adjusted/reduced:
     let abundanceOld item 1 flowerspecies_relativeAbundanceList ; e.g. [Crop_Field_beans 107.5]
     let abundanceNew precision (abundanceOld * (1 - (cssArea_m2 / area_sqm))) 3
     set flowerspecies_relativeAbundanceList but-last flowerspecies_relativeAbundanceList ; removes last item, i.e. abundance value
     set flowerspecies_relativeAbundanceList lput abundanceNew flowerspecies_relativeAbundanceList ; adds the new abundance value
   ] ; end ask foodsource
 ]
 StewardshipOptionsUpdateFoodsourcesProc TRUE  ; userInput? true
 set SelectedFieldsList []
end

; *******************************************************************************

to StewardshipOptionsUpdateFoodsourcesProc [ userInput? ]
 ; creates a new FoodsourcesFile "x_Foodsources.txt", in which the new stewardship options are taken into account
 ;; UPDATE THE FOODSOURCES INPUT FILE:
 set FoodsourcesFile remove "_SYSTEM_" FoodsourcesFile ; "System" files cannot be overwritten
 let suffix user-input "Optionally: Provide a suffix for this stewardship scenario (e.g. 'margins1') to avoid overwriting of your current files - or just click ok: "
 set MyMap remove "_SYSTEM_" MyMap
 set MyMap remove ".png" MyMap
 ifelse suffix = ""
  [ set MyMap (word MyMap ".png") ]
  [ set MyMap (word MyMap "_" suffix ".png") ]
 ask turtles [ hide-turtle ]
 export-view MyMap ; exports the view to create an image file of the current map.
 file-close ; no file should be open here
 set MyParametersFile remove "_SYSTEM_" MyParametersFile
 set FoodsourcesFile remove "_SYSTEM_" FoodsourcesFile
 set FoodsourcesFile remove "_Foodsources" FoodsourcesFile
 set FoodsourcesFile remove ".txt" FoodsourcesFile
 ifelse suffix = ""
  [ set FoodsourcesFile (word FoodsourcesFile "_Foodsources.txt") ]
  [ set FoodsourcesFile (word FoodsourcesFile "_" suffix "_Foodsources.txt") ]

 ; the old input file is deleted, a new one is created:
 if file-exists? FoodsourcesFile [ file-delete FoodsourcesFile ]
 file-open FoodsourcesFile
 file-print 1 / Scaling_NLpatches/m  ; equivalent to BS_Scaling_m/NLpatches
 file-print count foodsources with [ masterpatch? = true ]
 file-print "id patchType patchColour xcor ycor size_sqm flowerSpeciesList perimeter_m info"


; METHOD: first: address all flowerpatches, write the patch data (like size, location etc.) in the new file, then address all "layers" of that patch
; layers can occur ("occurrence") in the 'Patch' 'Margin' 'Legume', 'Plot' (e.g. occurrence = "Margin")
 foreach sort foodsources with [ masterpatch? = true ]
 [
   ask ?
   [
     file-type who file-type " " ; column 1
     file-type "\""
     file-type patchType         ; column 2
     file-type "\""
     file-type " "
     file-type color + 1 file-type " " ; column 3
     file-type precision xcor 3 file-type " "  ; ; column 4
     file-type precision ycor 3 file-type " "    ; column 5
     file-type precision area_sqm 1 file-type " "  ; column 6

     let memoWho who
     let flowerSpeciesListNew [] ; this is to re-create flowerspeciesList but with protected quotation marks
     let occurrenceList fput "Patch" CSS_OptionsList ; CSS_OptionsList [ e.g. "Margin" "Legume" "Plot" etc. ]
     let added? false
     foreach sort foodsources with [ masterpatchID = memoWho ]  ; all layers of the currently addressed masterpatch are asked..
     [
       ask ?
       [
          foreach occurrenceList   ; .. first asking those originally in the patch and then ordered by the CSO option:  ;  occurrenceList = [Patch Margin Legume Plot etc.]
          [
            if any?  foodsources with [ masterpatchID = memoWho and occurrence = ? and occurrence != "Patch" ] ; adds 'CSO-marker': "Legume" "Plot" or "Margin" to the list to specify that the following flowerspecies are not part of the original field but of the CSO
               [
                 if added? = false ; make sure it is added only once!
                   [ set flowerSpeciesListNew lput (word "[" "\""  ? "\"" "]") flowerSpeciesListNew ]
                 set added? true
               ]

            if occurrence = ?  ; adds the actual flower species and their abundances:
            [
               set flowerSpeciesListNew lput  (word "[" "\"" (item 0 flowerspecies_relativeAbundanceList) "\"" " " (item 1 flowerspecies_relativeAbundanceList) "]"  )  flowerSpeciesListNew
               let i 0
               foreach stewardshipSpeciesList  ; [] or e.g. [plot [Common_knapweed 0.166] [Greater_knapweed 0.166] ...]
               [
                 ifelse member? ? CSS_OptionsList
                 [
                   set flowerSpeciesListNew lput (word "[" "\"" ? "\"]")  flowerSpeciesListNew  ; this adds e.g. "Plot" to flowerSpeciesListNew to indicate that the following flower species are present in the CSO (plot)
                                                                                                ; here: flowerSpeciesListNew e.g. ["[\"Crop_Oilseed_rape\" 556.763]" "[\"plot\"]"]
                   set i i + 1
                 ]
                 [ ; adding protected quotation marks:
                   if length flowerSpeciesList = 1 ; to make sure CSO/blueberry patches are not repeatedly added
                   [
                     let newSpeciesData  item i stewardshipSpeciesList  ; e.g. [MarginBirdsfoot_trefoil 1000]
                     let blankPosition position " " newSpeciesData
                     let newSpecies substring newSpeciesData 1 blankPosition ; position 0 is "[" hence start at position 1
                     let newSpeciesAbundance substring newSpeciesData blankPosition (length newSpeciesData - 1) ; last position is "]" hence -1
                     set flowerSpeciesListNew lput (word "[" "\"" newSpecies "\"" " " newSpeciesAbundance "]")  flowerSpeciesListNew
                     set i i + 1
                   ]
                 ]
               ]
              ] ; end if occurrence
          ] ; end foreach occurrenceList
       ] ; end ask ?
     ] ; end "foreach sort foodsources"
     if length flowerSpeciesList > 1 and member? "Crop" patchType and member? who SelectedFieldsList
       [ set flowerSpeciesListNew  (word "[ [" "\"" (item 0 flowerspecies_relativeAbundanceList) "\"" " " (item 1 flowerspecies_relativeAbundanceList) "] ]") ]
     file-type flowerSpeciesListNew file-type " "  ; ; column 7: flowerSpeciesList
     file-type precision perimeter_m 2 file-type " "        ; column 8  *MB RC* precision 2
     set patchInfo remove "\"" patchInfo ; to avoid accumulation of \
     file-write (word patchInfo) ; ; column 8  ; "no info"  ; printed as string i.e. with " "
     file-print (" ")
   ]
 ]
 file-close

 SaveLoadSettingsProc  "Save!" (word "_" suffix)
 Setup


 if member? "Margin" StewardshipOption
 [
   ask foodsources with [ shape = "fieldmargin" ]
   [
     let memoMasterpatch masterpatchID
     ask foodsources with  [ masterpatchID = memoMasterpatch] [ set shape "fieldmargin" ]
   ]
 ]
 if member? "Plot" StewardshipOption
 [
   ask foodsources with [ shape = "fieldplot" ]
   [
     let memoMasterpatch masterpatchID
     ask foodsources with  [ masterpatchID = memoMasterpatch] [ set shape "fieldplot" ]
   ]
 ]
 if member? "Legume" StewardshipOption
 [
   ask foodsources with [ shape = "fieldlegume" ]
   [
     let memoMasterpatch masterpatchID
     ask foodsources with  [ masterpatchID = memoMasterpatch] [ set shape "fieldlegume" ]
   ]
 ]
end

; *******************************************************************************

to StewardshipAreasProc
 let farmArea_ha read-from-string user-input "What is your total farm area (hectare)?"
 output-print "Total stewardship area: " output-print (word precision CSS_TotalAreaAll_ha 2 " ha (" precision (100 * CSS_TotalAreaAll_ha / farmArea_ha) 1 " % of farm area)") output-print ""
 output-print "Margins: " output-print (word precision CSS_TotalAreaMargin_ha 2 " ha (" precision (100 * CSS_TotalAreaMargin_ha / farmArea_ha) 1 " % of farm area)") output-print ""
 output-print "Legume fields: " output-print (word precision CSS_TotalAreaLegume_ha 2 " ha (" precision (100 * CSS_TotalAreaLegume_ha / farmArea_ha) 1 " % of farm area)") output-print ""
 output-print "Plots: " output-print (word precision CSS_TotalAreaPlot_ha 2 " ha (" precision (100 * CSS_TotalAreaPlot_ha / farmArea_ha) 1 " % of farm area)") output-print ""
end

; *******************************************************************************

to ButtonGenerateOutputProc
  set Report_name ""
  let replicates 20 ; read-from-string user-input "How many replicates would you like to run (e.g. 10)?"
  let timesteps 365 * 5 ; read-from-string user-input "How many days would you like to simulate in each run (e.g. 365)?"
  let reportType user-one-of "Choose whether to run a full simulation (may take several hours) or just a quick estimate on colony numbers?" ["Full simulation" "Resources provided"]
  if reportType = "Resources provided"
  [
    let totalPollenOnMapPerYear_kg 0
    let totalNectarOnMapPerYear_l 0
    ask foodsources
    [
      if stopDay < startDay [ user-message "Foodsource stops flowering before it has even started!" ]
      let pollenAdded_kg pollenMax_g * (stopDay - startDay)  / 1000
      let nectarAdded_l nectarMax_myl * (stopDay - startDay) / (1000 * 1000)
      set totalPollenOnMapPerYear_kg totalPollenOnMapPerYear_kg  + pollenAdded_kg
      set totalNectarOnMapPerYear_l totalNectarOnMapPerYear_l + nectarAdded_l
    ]

    ; Rotheray et al 2017, J Apic Res, Vol. 56, No. 3, 288–299: colonies require 176 g pollen and 1186 g sugar in their lifetime
    let nColonies_pollen_Rotheray totalPollenOnMapPerYear_kg * 1000 / 176
    let totalSugar_kg totalNectarOnMapPerYear_l * 0.342 ; assuming sucrose concentration of 1mol/l and 0.342 kg sucrose per mol
    let nColonies_nectar_Rotheray totalSugar_kg / 1.186
    ifelse nColonies_pollen_Rotheray > nColonies_nectar_Rotheray
     [ user-message (word "Total amount of sugar per year: " round totalSugar_kg "kg. Total amount of pollen per year: " round totalPollenOnMapPerYear_kg "kg. The bee population is limited by lack of nectar! The maximal number of colonies supported is up to ca. "  round nColonies_nectar_Rotheray) ]
     [ user-message (word "Total amount of sugar per year: " round totalSugar_kg "kg. Total amount of pollen per year: " round totalPollenOnMapPerYear_kg "kg. The bee population is limited by lack of pollen! The maximal number of colonies supported is up to ca. "  round nColonies_pollen_Rotheray) ]
  ]

  if reportType = "Full simulation"
  [
    set Report_name (word "_" user-input "What is the name of your results?")
    let reportNameSave Report_name ; Report_name needs to be a global variable to be accessible in CreateFoodsourcesProc, but also local, to not be deleted by Setup!
    if file-exists? ( word Report_name ".csv") [ file-delete ( word Report_name ".csv") ]
    user-message (word "Your results named " Report_name " are about to be created - this may take a while! To speed things up, set the 'slider' to faster and untick the 'view updates' box. The progress of the simulation is shown in the 'Output' window")
    file-open ( word Report_name ".csv")
    file-type "Timestep ," file-type "Colonies ," file-type "Pollinators ," file-type remove ".csv" Report_name file-type " ," file-type replicates file-type " ," file-type timesteps file-print " ,"
    set RAND_SEED 1
    repeat replicates
    [
      Setup
      set Report_name reportNameSave ;  needs to be re-set after "clear-all"
      output-print (word "Progress of the simulation: " precision (100 * (RAND_SEED / replicates)) 1 " %")


      file-open ( word Report_name ".csv")
      repeat timesteps
      [
         Go
         file-type ticks file-type " ," file-type TotalColonies file-type " ," file-print TotalAdultworkers
         if AssertionViolated = true
          [
            ask patches [ set pcolor red ]
            stop
           ]
      ]
      file-close
      set RAND_SEED RAND_SEED + 1
    ]
    user-message (word "Your results named " Report_name " are now finished! Create a report using the My BEE-STEWARD Report.xlsm file")
  ]
end

; *******************************************************************************

to ButtonChooseColourProc
 let textUser "Choose a colour: "  ; informs the user which habitat type (if any) is represented by each colour (only if habitat is already represented on map)
 carefully
    [ set textUser (word textUser " Pink: " [ patchtype ] of one-of foodsources with [ color = Pink - 1 ])]
    [ set textUser (word textUser " Pink: may be undefined")]
 carefully
    [ set textUser (word textUser "; Magenta: " [ patchtype ] of one-of foodsources with [ color = Magenta - 1 ])]
    [ set textUser (word textUser "; Magenta: may be undefined")]
 carefully
    [ set textUser (word textUser "; Brown: " [ patchtype ] of one-of foodsources with [ color = Brown - 1 ])]
    [ set textUser (word textUser "; Brown: may be undefined")]
 carefully
    [ set textUser (word textUser "; Blue: " [ patchtype ] of one-of foodsources with [ color = Blue - 1 ])]
    [ set textUser (word textUser "; Blue: may be undefined")]
 carefully
    [ set textUser (word textUser "; Green: " [ patchtype ] of one-of foodsources with [ color = Green - 1 ])]
    [ set textUser (word textUser "; Green: may be undefined")]
 carefully
    [ set textUser (word textUser "; Yellow: " [ patchtype ] of one-of foodsources with [ color = Yellow - 1 ])]
    [ set textUser (word textUser "; Yellow: may be undefined")]
 carefully
    [ set textUser (word textUser "; Red: " [ patchtype ] of one-of foodsources with [ color = Red - 1 ])]
    [ set textUser (word textUser "; Red: may be undefined")]
 carefully
    [ set textUser (word textUser "; Turquoise: " [ patchtype ] of one-of foodsources with [ color = Turquoise - 1 ])]
    [ set textUser (word textUser "; Turquoise: may be undefined")]
 carefully
    [ set textUser (word textUser "; Violet: " [ patchtype ] of one-of foodsources with [ color = Violet - 1 ])]
    [ set textUser (word textUser "; Violet: may be undefined")]
 set SetColour user-one-of textUser
 [
   "Pink"
   "Magenta"
   "Brown"
   "Blue"
   "Green"
   "Yellow"
   "Red"
   "Turquoise"
   "Violet"
   "Orange"
   "Lime"
   "Cyan"
   "Sky"
   "Grey"
   "Black"
   "White"
   "Restore"
   "Define by number"
 ]
 if SetColour = "Define by number" [ set SetColour user-input "Please define a colour, using the NetLogo colour scheme [0..140[" ]
 set Button1Monitor (word "Choose Colour (" SetColour ")")
 DrawProc
end

; *******************************************************************************

to ButtonDisplayProc [ displayOption ] ; nectarVisits pollenVisits defaultView
  let averageCumulVisits 0
  let displayColor red
  if displayOption = "nectarVisits" or displayOption = "pollenVisits"
  [
    ask foodsources
     [
       show-turtle
       if displayOption = "nectarVisits"
        [
          set averageCumulVisits averageCumulVisits + cumulNectarVisits
          set displayColor yellow
        ]
       if displayOption = "pollenVisits"
        [
          set averageCumulVisits averageCumulVisits + cumulPollenVisits
          set displayColor orange
        ]
      ]
     set averageCumulVisits averageCumulVisits / count foodsources  with [ masterpatch? = true ]
     ask foodsources with [ masterpatch? = true ]
     [
       let myMasterpatch who
       let summedCumulVisits 0 ; all pollen or nectar visits within a layergroup
       ask foodsources with [ masterpatchID = myMasterpatch ]
       [
         if displayOption = "nectarVisits" [ set summedCumulVisits summedCumulVisits + cumulNectarVisits ]
         if displayOption = "pollenVisits" [ set summedCumulVisits summedCumulVisits + cumulPollenVisits ]
       ]
       let displayVisits summedCumulVisits / averageCumulVisits
       ask foodsources with [ masterpatchID = myMasterpatch ]
        [
           set color scale-color displayColor sqrt displayVisits 0 4
           ifelse round (displayVisits * averageCumulVisits) > 1
            [ set label-color 103 set label round (displayVisits * averageCumulVisits) ]
            [ set label-color 103 set label ""  ]
          ]
     ]
  ]
  if displayOption = "defaultView"
  [
    ask deadCols [ set color white set size 1 set label "" ]
    ask foodsources [ set color colorMemo ]
    ask Colonies [ set label ColonySize ]
    ifelse showFoodSources?
    [
       ifelse showMasterPatchesOnly?
       [
         ask Foodsources with [masterPatch?] [show-turtle set label "" ]
         ask Foodsources with [not masterPatch?] [hide-turtle]
       ]
       [ ask Foodsources [st  set label "" ] ]
    ]
    [ ask foodsources [ht] ]

    ifelse showSearchingQueens?
     [ ask bees with [ caste = "queen" and colonyID = -1 and activity != "hibernate" ] [st] ]
     [ ask bees with [ caste = "queen" and colonyID = -1 and activity != "hibernate" ] [ht] ]

    ifelse showCohorts?
     [ ask bees with [ shape = "halfline" ] [st] ]
     [ ask bees with [ shape = "halfline" ] [ht] ]

    ifelse showQueens?
     [ ask bees with [ caste = "queen" and mated? = true ] [st] ]
     [ ask bees with [ caste = "queen" and mated? = true ] [ht] ]

    ifelse showNests?
     [
       ask colonies [st]
       ask storebars [st]  ; *MB RC*
     ]
     [
       ask colonies [ht]
       ask storebars [ht] ; *MB RC*
     ]

    ifelse showDeadCols?
     [ ask deadCols [st] ]
     [ ask deadCols [ht] ]

    ask badgers [ st]

    ifelse showGrid?
    [
        ask patches with [ remainder pxcor round (gridsize * Scaling_NLpatches/m) = 0 ] [ set pcolor black ]
        ask patches with [ remainder pycor round (gridsize * Scaling_NLpatches/m) = 0 ] [ set pcolor black ]
        ask patch 290 5 [ set  plabel-color black set plabel word gridsize " m" ]
    ]
    [
      ask patches [ set pcolor pcolorSave ]
      ask patch 290 5 [ set plabel ""]
    ]
  ]
end

; *******************************************************************************

to ButtonIdentifyProc
 let finished? false
 let displayedInfo ""
 let startTime timer
 ask foodsources with [ masterpatch? = false ] [ hide-turtle ]
 create-signs 1
 [
   set shape "identifier"
   set size 20
   set color black
 ]
 while [ finished? = false ]
 [
   let hoveredXcor mouse-xcor
   let hoveredYcor mouse-ycor
   let turtleID -1
   ask signs with  [ shape = "identifier" ]  [ setxy mouse-xcor mouse-ycor show-turtle ]
   ; ask min-one-of foodsources [ distancexy hoveredXcor hoveredYcor ]
   ask min-one-of turtles with [ shape != "identifier" ] [ distancexy hoveredXcor hoveredYcor ]
    [
      ifelse distancexy hoveredXcor hoveredYcor < 5
      [
        set turtleID who
        if breed = foodsources [ set displayedInfo patchType ]
        if breed = colonies [ set displayedInfo (word shape " colony") ]
        if breed = bees [ set displayedInfo (word speciesName ": " caste " " stage) ]
        if breed = signs [ set displayedInfo shape ]
      ]
      [
        set displayedInfo ""
        set turtleID -1
      ]
    ]
   ask signs with  [ shape = "identifier" ]  [ set label displayedInfo ]
   if mouse-down? = true
   [
     ifelse turtleID >= 0
      [ inspect turtle turtleID ]  ; opens "inspect" window of selected turtle
      [ inspect patch mouse-xcor mouse-ycor ]
   ]
   wait 0.2
   if mouse-inside? = false and timer - startTime > 2
    [
      ask signs with  [ shape = "identifier" ] [ hide-turtle ]
      let outsideTime timer
      let stopOutsideCheck false
        while [ stopOutsideCheck = false ]
        [
          wait 0.5
          if mouse-inside? = true [ set stopOutsideCheck true ]
          if timer - outsideTime > 2
          [
            set stopOutsideCheck true
            set finished? true
          ]
        ]
        ask signs with  [ shape = "identifier" ] [ show-turtle ]
    ]
 ]
 ask signs with  [ shape = "identifier" ]  [ die ]
 ask foodsources [ show-turtle ]
end

; *******************************************************************************

to ButtonBrushSizeProc
  set BrushSize read-from-string user-input "Set brush size (value between 1 - 200)"
  if BrushSize < 1 [ set BrushSize 1 ]
  if BrushSize > 100 [ set BrushSize 200 ]
  ifelse CircularBrush? = true ; recalculate area covered by brush:
   [ set BrushArea_ha (pi * ((BrushSize / Scaling_NLpatches/m) / 2) ^ 2) / 10000 ] ; circular
   [ set BrushArea_ha (BrushSize / Scaling_NLpatches/m) ^ 2 / 10000 ] ; square
  set Button2Monitor (word "Set Brush Size (" BrushSize ") (ca. " precision BrushArea_ha 1 "ha)")
  DrawProc
end

; *******************************************************************************

to ButtonReplaceColoursProc
 let color1 -999
 let color2 -999
 ask turtles [ hide-turtle ]  ; hide bees, colonies etc.
 ask patches [ set pcolorsave pcolor ] ; save the current colour of each grid cell
 ; creates 2 colour scales:



 ; *MB* 2023-08-01 new option to choose the NEW colour:
 ifelse user-yes-or-no? "Choose replacement colour from map? (Otherwise: colour defined via number)"
 [
   ask patches with [ pxcor >= (max-pxcor - 10)]
   [ set pcolor 140 * (pycor / max-pycor)]
   ask patches with [ pxcor <= 10]
   [
    let newColor 140 * (pycor / max-pycor)
    set newColor round (newColor / 10)
    set pcolor (newColor * 10) + 5
   ]
   user-message "Select the NEW colour by clicking on a patch or the colour scale"
   while [ color2 = -999 ]
   [
     if mouse-down?
       [ set color2 [ pcolor ] of patch mouse-xcor mouse-ycor ]
     display
   ]
 ]
 [
   set color2 read-from-string user-input "Number of colour (according to NetLogo colour scheme): "
 ]
 ; End *MB* NEW colour



 ask patches [ set pcolor pcolorsave ] ; colour scales are no longer shown

 let replaceAllPatches? user-yes-or-no? "Click 'Yes' to replace all patches or 'No' to replace only chosen patch, then select a patch by clicking on it."
 let finished? false
 let patchesToBeChecked [] ; grid cells which are neighbours of a grid cell that has its colour changed
 let patchesToBeCheckedUpdate []
 let chosenNLpatch nobody
 while [ finished? = false ]
 [
   if mouse-down? and chosenNLpatch = nobody
   [
     set chosenNLpatch patch mouse-xcor mouse-ycor
     ask chosenNLpatch
     [
       set color1 pcolor ; saves the colour of the chosen grid cell
       set pcolor color2 ; the colour or this grid cell changes
       ask neighbors4 [ set patchesToBeChecked lput self patchesToBeChecked ] ; self reports the asking agent (in contrast to myself, which would report chosenNLpatch)
     ]
    ] ; end mouse-down

  ifelse replaceAllPatches? = true ; if true, all grid cells of the same colour as the chosen one change their colour
  [
    ask patches with [ pcolor = color1 ][ set pcolor color2 ]
    if color1 >= 0 [ set finished? true ] ; initial value of color1: -999
  ]
  [
    foreach patchesToBeChecked ; (true) neighbors are checked (repeatedly) whether they have the same color
    [
      ask ?
      [
        if pcolor = color1
        [
          set pcolor color2 ; neighbours of grid cells of the same colour change now their colour
          ask neighbors4 [ set patchesToBeCheckedUpdate lput self patchesToBeCheckedUpdate ] ; self reports the asking agent (in contrast to myself, which would report chosenNLpatch)
        ]
      ]
    ]
    set patchesToBeChecked patchesToBeCheckedUpdate
    set patchesToBeCheckedUpdate []
    if chosenNLpatch != nobody and patchesToBeChecked = [] ; no moe new neighbours of the same colour - stop the process!
     [ set finished? true ]
  ]
  if color1 = color2
  [
    set finished? true   ; no need to do anything in this case!
    user-message "Identical colours - no changes were made!"
  ]
 ]  ; end WHILE finished? = false
 ask patches [ set plabel "" ]
end

; *******************************************************************************

to ButtonScaleBarProc
 let xpos 1  ; xy location of the left end of the scale bar ("scalebar" is only a...
 let ypos 207 ; .."half line" hence with increasing size it only extends on the right side)
 let targetSize max-pxcor / 2.5 ; 2.5: size 120 i.e. actual length: 60 (as shown line covers only the right side of the turtle)
 let targetLength_m targetSize / SCALING_NLpatches/m / 2
 let divisor (10 ^ (round (log targetLength_m 10))) / 2
 let realBarLength_m divisor * ceiling (targetLength_m / divisor)
 ifelse count signs with [ shape = "scalebar" or shape = "scaledistance"] > 0
  [ ask signs with [ shape = "scalebar" or shape = "scaledistance" ] [ die ] ]
  [
   create-Signs 2
   [
     set color black
     set shape "scalebar"
     set size 2 * SCALING_NLpatches/m * realBarLength_m
     setxy xpos ypos
   ]
   ask one-of signs with [ shape = "scalebar" ]
   [
     set shape "scaledistance"
     set size 1
     setxy xpos + 13 ypos - 4
     set label-color black
     set label (word realBarLength_m " m")
     if realBarLength_m >= 10000
     [ set label (word (realBarLength_m / 1000) " km") ]
   ]
 ] ; else
end

; *******************************************************************************

to ButtonInitialQueensProc
  let queensCommandString ""
  let terrestrisOnly? user-yes-or-no? "Set queens for B. terrestris only?"
  ifelse terrestrisOnly? = true
  [
    let nTerrestris user-input "Initial number of B. terrestris queens: "
    set BeeSpeciesInitialQueensListAsString (word "B_terrestris " nTerrestris)
  ]
  [
    foreach BeeSpeciesDefinedList
    [
      let addThisSpecies? user-yes-or-no? (word "Are there any " ? " queens present?")
      ;let addThisSpecies? user-one-of (word "Are there any " ? " queens present?")  ["yes" "no" "finish"]
      if addThisSpecies? = true
      ;if addThisSpecies? = "yes"
      [
        let queensThisSpecies read-from-string user-input (word "How many " ? " queens are present?")
        set queensCommandString (word queensCommandString ? " " queensThisSpecies " ")
      ]
    ]
    set BeeSpeciesInitialQueensListAsString queensCommandString
  ]
  SaveLoadSettingsProc "Save!" ""
  Setup
end

; *******************************************************************************

to PanelSettingProc
 if Panel = "Modify Maps"
 [
   let notBrushShape "Circular"
   if CircularBrush? = true [ set notBrushShape "Square" ]
   set Button1Monitor (word "Choose Colour (" SetColour ")")
   set Button2Monitor (word "Set Brush Size (" BrushSize ") (ca. " precision BrushArea_ha 1 "ha)")
   set Button3Monitor (word "Switch Brush Shape to " notBrushShape)
   set Button4Monitor "Draw on Map"
   set Button5Monitor "Replace Colours"
   set Button6Monitor "Clear whole Map"
   set Button7Monitor "Update current Map"
 ]

 if Panel = "Stewardship Options"
 [
   set Button1Monitor (word "Select Stewardship Option (" StewardshipOption ")")
   set Button2Monitor "Select Field"
   set Button3Monitor "Apply Stewardship"
   set Button4Monitor "Show Stewardship Areas"
   set Button5Monitor "Define Crop Rotation"
   set Button6Monitor "Unselect all Fields"
   set Button7Monitor "Generate My Report!"
 ]

 if Panel = "Maps and Settings"
 [
   set Button1Monitor  "Load Existing Map"
   set Button2Monitor "Create Map from Scan or load GIS text file"
   set Button3Monitor  "Set Parameter Values"
   set Button4Monitor "Load Setting"
   set Button5Monitor  "Save Setting"
   set Button6Monitor  "Show or hide Scale Bar"
   set Button7Monitor  "Initial Queens"
 ]

 if Panel = "Display Options"
 [
   set Button1Monitor  "Default view"
   set Button2Monitor  "Show Nectar Visits"
   set Button3Monitor  "Show Pollen Visits"
   set Button4Monitor  "Identify!"
   set Button5Monitor  "Show Input Files"
   set Button6Monitor  "Show Parameter Values"
   set Button7Monitor "More Display Options"
 ]

 if Panel = "Advanced Input Options"
 [
   set Button1Monitor  (word "Set Random Seed (" RAND_SEED ")")
   set Button2Monitor  "Advanced Setup Options"
   set Button3Monitor  "Add a Background Image"
   set Button4Monitor  ""
   set Button5Monitor  ""
   set Button6Monitor  ""
   set Button7Monitor "VERSION TEST"
 ]

 if Panel = "My Own Maps"
 [
   set Button1Monitor  (word "Load Map 1 (" MySavedMap1 ")")
   set Button2Monitor  (word "Load Map 2 (" MySavedMap2 ")")
   set Button3Monitor  (word "Load Map 3 (" MySavedMap3 ")")
   set Button4Monitor  (word "Load Map 4 (" MySavedMap4 ")")
   set Button5Monitor  (word "Load Map 5 (" MySavedMap5 ")")
   set Button6Monitor  (word "Load Map 6 (" MySavedMap6 ")")
   set Button7Monitor "Delete one of My Maps"
 ]

 if Panel = ""
 [
   set Button1Monitor  ""
   set Button2Monitor  ""
   set Button3Monitor  ""
   set Button4Monitor  ""
   set Button5Monitor  ""
   set Button6Monitor  ""
   set Button7Monitor ""
 ]
end

; *******************************************************************************

to PanelButtonProc [ buttonNumber ]
 let myButtonCommand ""
 if buttonNumber = 1 [ set myButtonCommand Button1Monitor ]
 if buttonNumber = 2 [ set myButtonCommand Button2Monitor ]
 if buttonNumber = 3 [ set myButtonCommand Button3Monitor ]
 if buttonNumber = 4 [ set myButtonCommand Button4Monitor ]
 if buttonNumber = 5 [ set myButtonCommand Button5Monitor ]
 if buttonNumber = 6 [ set myButtonCommand Button6Monitor ]
 if buttonNumber = 7 [ set myButtonCommand Button7Monitor ]

 ;; ---------------------------------------------------------------------------------------------------------- PANEL: "STEWARDSHIP OPTIONS"

 ;; PANEL: "STEWARDSHIP OPTIONS"

 if myButtonCommand = "Select Field" [ ButtonSelectFieldProc ]

 if member? "Select Stewardship Option" myButtonCommand
   [
     set AllCSOList AllCSOListREP ; *MB RC*
     set StewardshipOption user-one-of "Select a Stewardship Option" AllCSOList ; [ "Legume" "Margin" "Plot" etc. ]  *MB RC*
     set Button1Monitor (word "Select Stewardship Option (" StewardshipOption ")")
   ]

 if myButtonCommand = "Unselect all Fields"
  [
   foreach SelectedFieldsList [ ask foodsources with [ masterpatchID = ? ][ set shape "circle" ] ]
   set SelectedFieldsList []
  ]
 if myButtonCommand = "Apply Stewardship" [ ButtonStewardshipOptionsProc ]
 if myButtonCommand = "Show Stewardship Areas" [ StewardshipAreasProc ]
 if myButtonCommand = "Generate My Report!" [ ButtonGenerateOutputProc ]
 if myButtonCommand = "Define Crop Rotation" [ CropRotationSelectFilesProc ]

 ;; ---------------------------------------------------------------------------------------------------------- PANEL: "MODIFY MAPS"

 ;; PANEL: "MODIFY MAPS"
 if myButtonCommand = "Clear whole Map"
   [
     ask turtles [ hide-turtle ]
     ask patches [ set pcolor grey ]
   ]
 if member? "Choose Colour" myButtonCommand [ ButtonChooseColourProc ] ; use member? command, as "Choose Colour" is only a part of the myButtonCommand
 if myButtonCommand = "Draw on Map" [ DrawProc ]
 if member? "Set Brush Size" myButtonCommand [ ButtonBrushSizeProc ]
 if myButtonCommand = "Update current Map"
  [
    ;; ButtonDefineFarmareaProc  currently not in use
    ButtonUseCurrentMapProc
  ]
 if myButtonCommand = "Switch Brush Shape to Circular"
  [
    set CircularBrush? true
    set Button3Monitor "Switch Brush Shape to Square"
    DrawProc
  ]
 if myButtonCommand = "Switch Brush Shape to Square"
  [
    set CircularBrush? false
    set Button3Monitor "Switch Brush Shape to Circular"
    DrawProc
  ]
 if myButtonCommand = "Replace Colours" [ ButtonReplaceColoursProc ]

 ;; ----------------------------------------------------------------------------------------------------------  PANEL: "MAPS & SETTINGS"

 ;; PANEL: "MAPS & SETTINGS"
 if myButtonCommand = "Load Existing Map" [ ButtonLoadExistingMapProc ]
 if myButtonCommand = "Save Setting" [ SaveLoadSettingsProc "Save!" ""]
 if myButtonCommand = "Load Setting"
   [
     SaveLoadSettingsProc "Load!" ""
     SaveLoadSettingsProc "Save!" ""
    ]
 if myButtonCommand = "Create Map from Scan or load GIS text file"
   [ BS_ImportNewMapProc TRUE ]  ; true: user input required!
 if myButtonCommand = "Show or hide Scale Bar" [ ButtonScaleBarProc ]
 if myButtonCommand = "Initial Queens" [ ButtonInitialQueensProc ]

 ;; ----------------------------------------------------------------------------------------------------------  PANEL: "DISPLAY OPTIONS"

 ;; PANEL: "DISPLAY OPTIONS"
 if myButtonCommand = "Default view" [ ButtonDisplayProc "defaultView" ]
 if myButtonCommand = "Show Nectar Visits" and max [cumulNectarVisits ] of foodsources > 0 [ ButtonDisplayProc "nectarVisits" ]
 if myButtonCommand = "Show Pollen Visits" and max [cumulPollenVisits ] of foodsources > 0 [ ButtonDisplayProc "pollenVisits" ]
 if myButtonCommand = "Identify!" [ ButtonIdentifyProc ]
 if myButtonCommand = "Show Parameter Values"
 [
   foreach AllParametersList
   [
     let parameter remove " " ? ; some parameters have a blank added to the end of their name (why?), which is removed here
     let command (word "set GenericRunCommandValue " parameter)
     run command
     output-print (word parameter ": "  GenericRunCommandValue)
   ]
 ]

 if myButtonCommand = "Show Input Files"
 [
   output-type "FoodsourcesFile: " output-print FoodsourcesFile
   output-type "MyParametersFile: " output-print MyParametersFile
   output-type "HabitatsFile: " output-print HabitatsFile
   output-type "FlowerspeciesFile: " output-print FlowerspeciesFile
   output-type "BeespeciesFile: " output-print BeespeciesFile
   output-type "TextMap: " output-print TextMap
 ]

 if myButtonCommand = "More Display Options" [ ButtonDisplayButtonsProc ]

 ;; ----------------------------------------------------------------------------------------------------------  PANEL: "ADVANCED INPUT OPTIONS"

 ;; PANEL: "ADVANCED INPUT OPTIONS"
 if myButtonCommand = "Advanced Setup Options" [ ButtonAdvancedSetupOptionsProc ]
 if myButtonCommand = "Add a Background Image" [ ButtonBackgroundImageProc ]
 if myButtonCommand = "Set Parameter Values" [ ParametersSetManuallyProc ]
 if member? "Set Random Seed " myButtonCommand
   [
     set RAND_SEED read-from-string user-input "New value for RAND_SEED (if 0: random-seed is not set): "
     set Button1Monitor (word "Set Random Seed (" RAND_SEED ")")
   ]
 if myButtonCommand = "VERSION TEST" [ VersionTestProc ]
 if myButtonCommand = "" [ ]

 ;; ----------------------------------------------------------------------------------------------------------  PANEL: "MY OWN MAPS"

 ;; PANEL: "MY OWN MAPS"
 if myButtonCommand = "Delete one of My Maps"
  [
    let deleteCommand user-one-of "Choose which of your saved maps should be deleted: " [ "Delete My Saved Map 1" "Delete My Saved Map 2" "Delete My Saved Map 3" "Delete My Saved Map 4" "Delete My Saved Map 5" "Delete My Saved Map 6" "Delete ALL My Saved Maps!" ]
    if deleteCommand = "Delete My Saved Map 1" [ set MySavedMap1 "" ]
    if deleteCommand = "Delete My Saved Map 2" [ set MySavedMap2 "" ]
    if deleteCommand = "Delete My Saved Map 3" [ set MySavedMap3 "" ]
    if deleteCommand = "Delete My Saved Map 4" [ set MySavedMap4 "" ]
    if deleteCommand = "Delete My Saved Map 5" [ set MySavedMap5 "" ]
    if deleteCommand = "Delete My Saved Map 6" [ set MySavedMap6 "" ]
    if deleteCommand = "Delete ALL My Saved Maps!"
     [
       set MySavedMap1 ""
       set MySavedMap2 ""
       set MySavedMap3 ""
       set MySavedMap4 ""
       set MySavedMap5 ""
       set MySavedMap6 ""
     ]
    PanelSettingProc
  ]
 if member? "Load Map 1" myButtonCommand
  [
    ifelse MySavedMap1 = ""
     [ set MySavedMap1 MyMap ]
     [ set MyMap MySavedMap1 ]
    Setup
  ]
 if member? "Load Map 2" myButtonCommand
  [
    ifelse MySavedMap2 = ""
     [ set MySavedMap2 MyMap ]
     [ set MyMap MySavedMap2 ]
    Setup
  ]
 if member? "Load Map 3" myButtonCommand
  [
    ifelse MySavedMap3 = ""
     [ set MySavedMap3 MyMap ]
     [ set MyMap MySavedMap3 ]
    Setup
  ]
 if member? "Load Map 4" myButtonCommand
  [
    ifelse MySavedMap4 = ""
     [ set MySavedMap4 MyMap ]
     [ set MyMap MySavedMap4 ]
    Setup
  ]
 if member? "Load Map 5" myButtonCommand
  [
    ifelse MySavedMap5 = ""
     [ set MySavedMap5 MyMap ]
     [ set MyMap MySavedMap5 ]
    Setup
  ]
 if member? "Load Map 6" myButtonCommand
  [
    ifelse MySavedMap6 = ""
     [ set MySavedMap6 MyMap ]
     [ set MyMap MySavedMap6 ]
    Setup
  ]
end


; *******************************************************************************

;;to GISexportDataProc [ data ]  ;; currently not in use
;; ; corners of the (minimal) actual map:
;; let min-x min [ pxcor ] of patches with [ pcolorsave != 5 ]
;; let max-x max [ pxcor ] of patches with [ pcolorsave != 5 ]
;; let min-y min [ pycor ] of patches with [ pcolorsave != 5 ]
;; let max-y max [ pycor ] of patches with [ pcolorsave != 5 ]
;; let leftMargin (max-pxcor - GIS_ncols) / 2
;; let bottomMargin (max-pycor - GIS_nrows) / 2
;; if data = "visits"
;; [
;;   let dataList [ "Visits" ] ; "Nectar" "Pollen" ]
;;   foreach dataList
;;   [
;;     let filename (word "_GISvisits_" ? ".txt")
;;     let dataItem ? ; i.e. either "Nectar" or "Pollen"
;;     if file-exists? filename [ file-delete filename  ]
;;     file-open filename
;;
;;     ; file-print ColourCodeList
;;     file-type "ncols         " file-print GIS_ncols
;;     file-type "nrows         " file-print GIS_nrows
;;     file-type "xllcorner         " file-print GIS_xllcorner
;;     file-type "yllcorner         " file-print GIS_yllcorner
;;     file-type "cellsize         " file-print BS_Scaling_m/NLpatches
;;     file-type "NODATA_value         " file-print GIS_NoDataValue
;;
;;     let xpos 0  ; keeps track of number of entries in each line of outfile
;;     foreach sort patches
;;     [
;;       ask ?
;;       [
;;        ; if (pxcor = leftMargin - 1) and (pycor >= bottomMargin and pycor < GIS_nrows + bottomMargin)
;;        ;   [ file-type (word GIS_NoDataValue " ") ]
;;         if (pxcor >= leftMargin and pxcor < GIS_ncols + leftMargin) and (pycor >= bottomMargin and pycor < GIS_nrows + bottomMargin)
;;         [
;;           if xpos = 0 [ file-type (word GIS_NoDataValue " ")]  ; first (and last) column needs to be -9999
;;           let memoID flowerpatchID
;;           ifelse (flowerpatchID = -1 or count foodsources with [ who = flowerpatchID ] = 0)
;;            [ file-type -1 ]
;;            [
;;              let cumulVisitsTotal     sum [ cumulNectarVisits ] of foodsources with [ masterpatchID = memoID ]
;;              if dataItem = "Pollen"
;;                [ set cumulVisitsTotal sum [ cumulPollenVisits ] of foodsources with [ masterpatchID = memoID ] ]
;;              if dataItem = "Visits"
;;                [ set cumulVisitsTotal sum [ cumulPollenVisits + cumulNectarVisits ] of foodsources with [ masterpatchID = memoID ] ]
;;              let cumulVisitsTotalPerGridcell 0
;;              if any? foodsources with [ who = memoID ]
;;              [ set cumulVisitsTotalPerGridcell (cumulVisitsTotal / [ area_sqm ] of foodsource flowerpatchID) ; visits per m2
;;                                                * (1 / Scaling_NLpatches/m) ^ 2 ] ; -> visits per grid cell
;;              file-type precision cumulVisitsTotalPerGridcell 1
;;            ]
;;           file-type " "
;;           set xpos xpos + 1
;;           if xpos >= GIS_ncols ; + leftMargin ;; max-pxcor ; start a new line
;;           [
;;             set xpos 0
;;             file-print GIS_NoDataValue  ; last column: -9999
;;             ; if pycor != GIS_nrows + bottomMargin [ file-type (word GIS_NoDataValue " ")]  ; first column: -9999
;;           ]
;;         ]
;;       ] ; ask ?
;;     ]
;;     file-close
;;   ]
;; ]
;;end

; *******************************************************************************

; ===============================================================================
; [CROP] CropRotationProc
; Called by: UpdateMorning_Proc [MORN-09], on Day 365 if CropRotationList has more than 1 item (finding 3, see
;            trans/netlogo-findings.md#finding-3). CropRotationListAsString is empty in
;            netlogo/_SYSTEM_Example_Farm_Parameters.csv, so by default it never runs.
; Context:   observer
; Purpose:   replaces the whole landscape by the next foodsources file of the rotation.
; Translate: yes
; ===============================================================================
to CropRotationProc
 ; [CROP-01] file = item (ceiling (ticks / 365) mod length CropRotationList). Worked example (list chosen by hand):
 ;           2 files, ticks 365: year 1, item 1 (the second file); ticks 730: item 0.
 ; [CROP-02] all foodsources die. Every bee forgets her foodsources (known lists empty, ...ToGoTo and
 ;           currentFoodsource -1). Every colony empties its masterpatch and in-flower lists, but NOT
 ;           allPatchesInRangeList [PRNG] and allSourcesInFlowerAndRangeList, which then point to dead foodsources.
 ;           [FRNG] would read them on the next flowering change. This needs a colony alive on Day 365: all
 ;           colonies die on Day seasonStop [SEAS-01], 305 for all species of netlogo/_SYSTEM_BumbleSpecies_UK_01.csv,
 ;           so with these species it cannot happen. A species file with seasonStop 365 would run into it.
 ; [CROP-03] CreateFoodsourcesProc [FSRC] with the new file (new who numbers, random numbers for the hedges and
 ;           layers), then per species the nest sites, their area and minPollenStore_g as in [SPEC-06], [SPEC-07].
 ;           ORDER of the species: irrelevant, each species changes only itself.
 ;           Report_name: output file of a GUI button, not translated.
 let year ceiling (ticks / 365)
 let nMaps length CropRotationList
 let mapToUse remainder year nMaps
 set FoodsourcesFile item mapToUse CropRotationList
 ask foodsources [ die ]
 ask bees[
   set knownMasterpatchesNectarList []
   set knownMasterpatchesPollenList []
   set nectarsourceToGoTo -1
   set pollensourceToGoTo -1
   set currentFoodsource -1

 ]
 ask colonies
 [
   set masterpatchesInRangeList []
   set masterpatchesWithNectarlayersInFlowerAndRangeList []
   set masterpatchesWithPollenlayersInFlowerAndRangeList []
   set nectarInFlowerAndRangeList []
   set pollenInFlowerAndRangeList []
 ]
 CreateFoodsourcesProc
 ask species
 [
   ;Create list of foodSources as nest sites and calculate their total area
    set nestsiteFoodsourceList    FoodSources with [ (member? patchtype [nestHabitatsList] of myself) AND masterPatch? ]

    set nestSiteArea sum [area_sqm] of nestsiteFoodsourceList
   ; queen may start egg lying once 50% of pollen needed to raise 1 batch of eggs is stored:
    set minPollenStore_g 0.5 * 0.001 * devWeightPupationMin_mg * batchsize / pollenToBodymassFactor
    if count nestsiteFoodsourceList = 0 and name != "Psithyrus"
     [output-print (word name " has no suitable nesting habitat")]
 ]

 if Report_name != 0  ; in this case, CropRotationProc was called by ButtonGenerateOutputProc
  [ file-open ( word Report_name ".csv") ]
end

; *******************************************************************************

; ===============================================================================
; [LIST] ListFromStringREP
; Called by: ParametersProc [PAR-07], QueensInitialProc [QINI-01], CropRotationSelectFilesProc
; Context:   any
; Purpose:   splits a string at blanks into a list of strings. Multiple and leading blanks are skipped.
;            Edge cases that must be kept: ""  -> [""] (one empty item), "a b " -> ["a" "b" ""] (trailing blank
;            gives an empty last item). Unlike strings.Fields in Go.
; Translate: yes
; ===============================================================================
to-report ListFromStringREP [ inputList ]; returns a string into a list (with blanks as separator)
 let resultList []
 let remainingInputString inputList
 while [ member? " " remainingInputString = true ]
 [
   let cutHere position " " remainingInputString
   ifelse cutHere > 0 ; in case remainingRotationsString starts with a blank
   [
     set resultList lput substring remainingInputString 0 cutHere resultList
     set remainingInputString substring remainingInputString (cutHere + 1) length remainingInputString
   ]
   [ set remainingInputString but-first remainingInputString ]
 ]
 set resultList lput remainingInputString resultList
 report resultList
end

; *******************************************************************************

to CropRotationSelectFilesProc
  let nRotations read-from-string user-input "Insert number of ADDITIONAL foodsource files you would you like to use (insert 0 to remove rotations): "
  let rot 1
  set CropRotationList []
  if nRotations > 0 [ set CropRotationList lput FoodsourcesFile CropRotationList ]
  repeat nRotations
  [
    user-message "Choose a '_Foodsources' text file (this step might be repeated)"
    let nextFile FilenameREP true
    set CropRotationList lput nextFile CropRotationList
  ]
  set CropRotationListAsString ""
  foreach CropRotationList [ set CropRotationListAsString (word CropRotationListAsString " " ?)]
  if user-yes-or-no? "Save settings now?" [ SaveLoadSettingsProc "Save!" ""]
end

; *******************************************************************************

to ParametersSetManuallyProc ; called by button
 foreach AllParametersList
   [
     let parameter remove " " ? ; some parameters have a blank added to the end of their name (why?), which is removed here
     let command (word "set GenericRunCommandValue " parameter)
     run command
     output-print (word parameter ": "  GenericRunCommandValue)
   ]

  let parameterType "undefined"
  let parameterToBeChanged user-one-of "Select parameter you would like to change (press 'Setup' when finished): "   ; NOTE: only a selection of parameters are shown here
  [
    "AbundanceBoost"
    "BeespeciesFile"  ; *MB RC* moved here
    "BeeSpeciesInitialQueensListAsString"  ;  e.g. "Bee_longTongue 500 Bee_shortTongue 500"          BEESPECIES
    "COLONIES_IBM"
    "CumulVisitsOnlyLastYear?"
    "FlowerspeciesFile"
    "FoodSourceLimit"
    "ForagingMortalityFactor"
    "ForagingMortalityModel"
    "Gridsize"
    "HabitatsFile"
    "KeepDeadColonies?"
    "Lambda_detectProb"
    "MapAreaIncluded"
    "MasterSizeFactor"
    "MaxForagingRange_m"
    "MaxHibernatingQueens"
    "MaxPatchRadius_m"
    "MergeHedges?"
    "MinSizeFoodSources?"
    "N_Badgers"
    "N_Psithyrus"
    "RemoveEmptyFoodSources?"
    "SexLocus?"
    "ShowCohorts?"
    "ShowDeadCols?"
    "ShowFoodsources?"
    "ShowGrid?"
    "ShowInspectedColony?"
    "ShowMasterpatchesOnly?"
    "ShowNests?"
    "ShowPlots?"
    "ShowQueens?"
    "ShowSearchingQueens?"
    "ShowWeather?"
    "StopExtinct?"
    "UnlimitedMales?"
    "Weather"
    ]
 let newValue user-input "Set new value for this parameter (leave blank to cancel)"
 if newValue != "" [ run (word "set " parameterToBeChanged " " newValue) ]
 SaveLoadSettingsProc "Save!" ""
end

; *******************************************************************************

to BBCT_WriteNPvisitsProc ; ***MB*** BBCT 2022-02-25
 set BBCT_NPvisitsFile (word "____BBCT_" remove ".png" MyMap "_" Rand_seed ".txt");  ***GTD*** 12-12-2 need a way of creating output for each rand seed in behaviourspace
 if file-exists? BBCT_NPvisitsFile [ file-delete BBCT_NPvisitsFile ]
 file-open BBCT_NPvisitsFile ; file-open creates a new file, if it doesn't exist yet!
 file-print "id patchType flowerSpecies masterpatchID xcor ycor size_sqm nectarVisits pollenVisits"
 foreach sort foodsources
 [
   ask ?   ; now the actual data for each food patch are written in the file:
   [
     file-type (who - count habitats) file-type " "  ; number of habitat-turtles subtracted, to make sure, ID listed in foodsource text file is identical to "who" of that foodsource
     file-type "\""
     file-type patchType
     file-type "\""
     file-type " "
     file-type "\""
     file-type item 0 flowerspecies_relativeAbundanceList
     file-type "\""
     file-type " "
     file-type masterpatchID file-type " "
     file-type precision xcor 3 file-type " "
     file-type precision ycor 3 file-type " "
     file-type area_sqm file-type " "
     file-type cumulNectarVisits file-type " "
     file-type cumulPollenVisits file-type " "

     file-print (" ")
   ]
 ]
 file-close


end

; *******************************************************************************

to BBCT_WriteGridcellsToPatchesProc ;***MB*** BBCT 2022-02-25
 if file-exists? BBCT_CellsToPatchesFile [ file-delete BBCT_CellsToPatchesFile ]
 file-open BBCT_CellsToPatchesFile ; file-open creates a new file, if it doesn't exist yet!
 file-print "pxcor pycor pcolor flowerpatchID" ;
 foreach sort patches
 [
   ask ?   ; now the actual data for each food patch are written in the file:
   [
     file-type pxcor file-type " "
     file-type pycor file-type " "
     file-type pcolorSave file-type " " ; ***GTD*** added 2003-08-29
     file-type flowerpatchID file-type " "
     file-print (" ")
   ]
 ]
 file-close


end

; *******************************************************************************
; *******************************************************************************

;; ==============================================================================
;; END OF THE CODE     +++     END OF THE CODE     +++     END OF THE CODE    +++
;; ==============================================================================

; *******************************************************************************
; *******************************************************************************
@#$#@#$#@
GRAPHICS-WINDOW
253
10
1406
842
-1
-1
3.8
1
15
1
1
1
0
0
0
1
0
300
0
210
0
0
1
time steps
30.0

BUTTON
19
43
133
88
SETUP
Setup
NIL
1
T
OBSERVER
NIL
S
NIL
NIL
1

BUTTON
19
90
133
123
Run
Go
T
1
T
OBSERVER
NIL
R
NIL
NIL
1

MONITOR
1407
395
1520
440
Date & Year
Date
17
1
11

BUTTON
135
89
249
156
Run for period
let d 1\nif Period = \"1 week\" [set d 7 ] \nif Period = \"1 year\" [set d 365 ]\nif Period != \"1 month\"\n[\nrepeat d \n[ \n  Go\n  if AssertionViolated = true \n   [ \n     ask patches [ set pcolor red ]\n     stop \n    ]\n]\n  \n\n]\n\nif Period = \"till 31st December\"\n[\nwhile [ day != 365 and day != 0] \n[ Go\n  if AssertionViolated = true \n     [ \n       ask patches [ set pcolor red ]\n       stop \n      ]\n ]\n]\n\nif Period = \"1 month\"\n[\nif ticks = 0 [ Go ]\nlet days-in-months (list 31 28 31 30 31 30 31 31 30 31 30 31)\nlet month 0\nlet repeats 30\nlet dayOfYear remainder ticks 365 \n  let dayOfMonth 0\n  let sumDaysInMonths 0\n  while [ sumDaysInMonths < dayOfYear ]\n  [\n    set month month + 1 \n    set sumDaysInMonths sumDaysInMonths + item (month - 1) days-in-months \n    set dayOfMonth dayOfYear - sumDaysInMonths + item (month - 1) days-in-months  \n  ]\n\nifelse ticks = 0\n [ set repeats 31 ]\n [ set repeats item (month - 1) days-in-months ]\n\nrepeat repeats\n  [ \n    Go\n    if AssertionViolated = true \n     [ \n       ask patches [ set pcolor red ]\n       stop \n      ]\n  ]\n]
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

MONITOR
1518
395
1616
440
Day of Year
Day
17
1
11

TEXTBOX
23
18
173
43
SETUP & RUN
20
0.0
1

SLIDER
1416
600
1532
633
BrushSize
BrushSize
0
50
20
1
1
NIL
HORIZONTAL

SWITCH
1415
634
1533
667
CircularBrush?
CircularBrush?
0
1
-1000

CHOOSER
135
43
248
88
Period
Period
"1 day" "1 week" "1 month" "1 year" "till 31st December"
2

TEXTBOX
1412
10
1499
35
RESULTS
20
0.0
1

MONITOR
1691
395
1783
440
# Colonies
TotalColonies
17
1
11

MONITOR
1616
395
1690
440
# Bees
TotalAdults
17
1
11

MONITOR
1783
395
1876
440
Colony density
ColonyDensity_km2
1
1
11

TEXTBOX
1828
421
1879
439
cols/km2
11
0.0
1

INPUTBOX
1417
499
1648
559
MyMap
_SYSTEM_Example_Farm.png
1
0
String

INPUTBOX
1416
666
1500
726
RAND_SEED
0
1
0
Number

INPUTBOX
1701
624
1852
684
MyFarmlandPatches
NIL
1
0
String

BUTTON
165
312
248
357
Set Panel
PanelSettingProc
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

CHOOSER
16
312
167
357
Panel
Panel
"Maps and Settings" "My Own Maps" "Modify Maps" "Stewardship Options" "Display Options" "Advanced Input Options"
0

MONITOR
16
381
248
426
Button 1
Button1Monitor
17
1
11

BUTTON
16
364
248
398
Button 1
PanelButtonProc 1
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

MONITOR
17
448
248
493
NIL
Button2Monitor
17
1
11

MONITOR
17
517
247
562
NIL
Button3Monitor
17
1
11

MONITOR
16
586
247
631
NIL
Button4Monitor
17
1
11

MONITOR
14
653
246
698
NIL
Button5Monitor
17
1
11

BUTTON
16
433
248
466
Button 2
PanelButtonProc 2
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

BUTTON
17
503
247
537
Button 3
PanelButtonProc 3
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

BUTTON
16
571
247
604
Button 4
PanelButtonProc 4
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

MONITOR
14
723
246
768
NIL
Button6Monitor
17
1
11

BUTTON
14
639
246
672
Button 5
PanelButtonProc 5
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

BUTTON
14
708
246
741
Button 6
PanelButtonProc 6
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

BUTTON
19
123
133
156
Default
set RAND_SEED 0\nset Panel \"Maps and Settings\"\nset MyMap \"_SYSTEM_Example_Farm.png\"\nset MyParametersFile \"_SYSTEM_Example_Farm_Parameters.csv\"\n;set MyMap \"_SYSTEM_Sussex1.png\"\n;set MyParametersFile \"_SYSTEM_Sussex1_Parameters.csv\"\nset ProjectsOwnParameterFile? false\nClearProc \nSetupWithoutClearingProc\nset ProjectsOwnParameterFile? true
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

MONITOR
18
158
249
203
My Current Map
MyMap
17
1
11

MONITOR
1417
559
1646
604
My Current Setting
MyParametersFile
17
1
11

TEXTBOX
19
283
183
304
CONTROL PANEL
20
0.0
1

MONITOR
14
792
245
837
NIL
Button7Monitor
17
1
11

BUTTON
14
776
245
809
Button 7
PanelButtonProc 7
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

INPUTBOX
1524
596
1679
656
BS_Scaling_m/NLpatches
15
1
0
Number

INPUTBOX
1527
632
1682
692
Scaling_NLpatches/m
0.1
1
0
Number

INPUTBOX
1648
453
1863
513
MySavedMap1
_SYSTEM_Example_Farm.png
1
0
String

INPUTBOX
1654
448
1869
508
MySavedMap2
RC_Test_cso.png
1
0
String

INPUTBOX
1654
448
1869
508
MySavedMap3
NIL
1
0
String

INPUTBOX
1654
449
1869
509
MySavedMap4
NIL
1
0
String

INPUTBOX
1654
449
1869
509
MySavedMap5
NIL
1
0
String

INPUTBOX
1646
562
1861
622
MySavedMap6
NIL
1
0
String

INPUTBOX
1707
636
1862
696
GIS_xllcorner
211695
1
0
Number

INPUTBOX
1709
662
1864
722
GIS_yllcorner
59860
1
0
Number

INPUTBOX
1710
672
1865
732
GIS_NoDataValue
-9999
1
0
Number

INPUTBOX
1712
678
1867
738
GIS_ncols
207
1
0
Number

INPUTBOX
1715
690
1870
750
GIS_nrows
210
1
0
Number

MONITOR
18
201
249
246
My Parameters File
MyParametersFile
17
1
11

INPUTBOX
1423
670
1653
730
MyParametersFile
_SYSTEM_Example_Farm_Parameters.csv
1
0
String

SWITCH
1430
659
1611
692
ProjectsOwnParameterFile?
ProjectsOwnParameterFile?
0
1
-1000

PLOT
1407
65
1877
395
plot 1
NIL
NIL
0.0
10.0
0.0
0.1
true
true
"" ""
PENS

CHOOSER
1407
37
1877
82
GenericPlot1
GenericPlot1
"Number of colonies" "Number of adult queens" "Colony structures" "Food available" "Number of colonies for different species" "Species total adult queens"
4

MONITOR
1407
752
1874
797
NIL
CropRotationList
17
1
11

MONITOR
1407
797
1704
842
NIL
FoodsourcesFile
17
1
11

TEXTBOX
1426
455
1663
525
Parameters hidden here should not/cannot be changed manually! (Except of BrushSize, CircularBrush? and RAND_SEED.)
11
0.0
1

INPUTBOX
667
948
886
1008
BBCT_NPvisitsFile
____BBCT_Fowey_Landscape_LargeQ1_0.txt
1
0
String

BUTTON
667
1006
886
1039
NIL
BBCT_WriteNPvisitsProc
NIL
1
T
OBSERVER
NIL
NIL
NIL
NIL
1

SWITCH
667
853
886
886
WriteGridcellsToPatchesLink?
WriteGridcellsToPatchesLink?
0
1
-1000

INPUTBOX
667
887
886
947
BBCT_CellsToPatchesFile
____BBCT_CellsToPatchesFile_changfilename.txt
1
0
String

CHOOSER
485
851
654
896
MapAreaIncluded
MapAreaIncluded
"complete" "top half" "bottom half" "left half" "right half" "top left quarter" "top right quarter" "bottom left quarter" "bottom right quarter"
0

INPUTBOX
1650
528
1869
588
StewardshipOption
newCSO_Plot
1
0
String

OUTPUT
1408
439
1877
750
11

MONITOR
1703
797
1875
842
NIL
HabitatsFile
17
1
11

@#$#@#$#@
# BEE-STEWARD: a research and decision support software for effective land management to promote bumblebee populations

BeeSteward combines the bumblebee population model Bumble-BEEHAVE with the landscape module BEESCOUTand adds new features to apply agri-environment schemes to selected crop fields.

A description of the underlying models can be found here:

Becher MA, Grimm V, Knapp J, Horn J, Twiston-Davies G, and Osborne JL (2016) BEESCOUT: A model of bee scouting behaviour and a software tool for characterizing nectar/pollen landscapes for BEEHAVE. _Ecological Modelling_, 340, 126-133

Becher MA, Twiston-Davies G, Penny T, Goulson D, Rotheray EL and Osborne JL (2018) Bumble-BEEHAVE: a systems model for exploring multifactorial causes of bumblebee decline at individual, colony, population and community level. _Journal of Applied Ecology_, 55, 2790-2801

BeeSteward as well as BEESCOUT and Bumble-BEEHAVE can be downloaded for free from http://beehave-model.net/.



## Copyright and Licence Information:
Copyright 2020 by the University of Exeter and Matthias Becher

This program is free software; you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation; either version 3 of the License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.

A copy of the GNU General Public License can be found at http://www.gnu.org/licenses/gpl.html or write to the Free Software Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA 02110-1301, USA.
@#$#@#$#@
default
true
0
Polygon -7500403 true true 150 5 40 250 150 205 260 250

airplane
true
0
Polygon -7500403 true true 150 0 135 15 120 60 120 105 15 165 15 195 120 180 135 240 105 270 120 285 150 270 180 285 210 270 165 240 180 180 285 195 285 165 180 105 180 60 165 15

ambrosia
false
15
Rectangle -1 true true 51 107 246 218
Rectangle -1 true true 46 40 256 205
Rectangle -13345367 true false 60 90 240 180
Circle -1 true true 39 24 42
Circle -1 true true 219 24 42
Circle -1 true true 219 204 42
Circle -1 true true 39 204 42
Rectangle -1 true true 39 45 60 222
Rectangle -1 true true 246 46 261 224
Rectangle -1 true true 57 23 243 53
Rectangle -1 true true 57 218 240 246
Line -1184463 false 72 113 72 158
Line -1184463 false 74 134 88 134
Circle -1184463 false false 102 117 43
Rectangle -2674135 true false 192 9 239 23
Polygon -1 true true 58 27 65 8 140 8 147 27
Line -1184463 false 73 114 97 114
Circle -1184463 false false 151 115 43
Polygon -1184463 false false 207 115 221 117 226 129 226 146 221 155 207 158
Rectangle -16777216 true false 74 16 132 27

anarchy
false
0
Circle -16777216 true false -4 -2 300
Circle -2674135 true false 30 30 240
Circle -16777216 true false 47 44 208
Rectangle -2674135 true false 15 165 75 195
Rectangle -2674135 true false 58 168 100 193
Rectangle -2674135 true false 89 169 126 192
Rectangle -2674135 true false 121 171 155 189
Rectangle -2674135 true false 151 175 189 188
Rectangle -2674135 true false 188 178 223 188
Rectangle -2674135 true false 220 180 264 187
Rectangle -2674135 true false 246 184 284 187
Polygon -2674135 true false 14 166 16 163 15 194
Polygon -16777216 true false 14 163 22 176 20 180 23 189 13 197 9 163 16 165
Polygon -2674135 true false 55 258 71 232 83 213 95 194 112 171 136 139 163 106 180 81 221 23 204 36 206 22 193 40 184 49 172 66 154 92 131 121 105 154 88 173 77 190 63 206 49 223 32 234 48 240
Polygon -2674135 true false 227 283 230 271 244 279 243 269 236 246 200 118 176 53 164 15 163 18 155 11 155 22 151 22 174 100 214 232 225 289

arrow
true
0
Polygon -7500403 true true 150 0 0 150 105 150 105 293 195 293 195 150 300 150

b_appositus
true
0
Circle -7500403 true true 110 45 80
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -1 true false 94 91 106
Circle -16777216 true false 99 168 102
Circle -1184463 true false 117 135 64
Circle -16777216 true false 110 108 75
Rectangle -955883 true false 100 221 200 235
Rectangle -1184463 true false 125 154 173 184
Polygon -7500403 true true 187 94 243 168 258 198 243 228 215 229 172 184 171 111 187 94
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93

b_genericus
true
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -16777216 true false 97 165 102
Circle -16777216 true false 90 99 120
Circle -16777216 true false 89 112 120
Circle -16777216 true false 108 83 88
Rectangle -16777216 true false 91 144 196 201
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93
Polygon -7500403 true true 188 95 244 169 259 199 244 229 216 230 173 185 172 112 188 95

b_griseocollis
true
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Circle -1184463 true false 91 84 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -16777216 true false 97 165 102
Circle -16777216 true false 134 110 34
Rectangle -1184463 true false 97 149 202 206
Rectangle -16777216 true false 97 163 201 176
Polygon -7500403 true true 111 97 55 167 40 197 55 227 85 227 130 182 129 109 115 92
Polygon -7500403 true true 189 93 245 167 260 197 245 227 217 228 174 183 173 110 189 93

b_hortorum
true
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -1 true false 97 165 102
Circle -16777216 true false 89 127 120
Rectangle -1184463 true false 96 203 198 218
Circle -1184463 true false 94 91 106
Circle -16777216 true false 111 108 75
Polygon -7500403 true true 187 94 243 168 258 198 243 228 215 229 172 184 171 111 187 94
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93

b_hypnorum
true
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -1 true false 93 161 110
Circle -955883 true false 90 99 120
Circle -16777216 true false 89 127 120
Circle -6459832 true false 91 99 120
Rectangle -16777216 true false 106 176 191 222
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93
Polygon -7500403 true true 188 95 244 169 259 199 244 229 216 230 173 185 172 112 188 95

b_impatiens
true
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -16777216 true false 97 165 102
Circle -16777216 true false 90 99 120
Circle -16777216 true false 89 112 120
Circle -1 true false 108 83 88
Rectangle -1 true false 91 144 196 201
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93
Polygon -7500403 true true 188 95 244 169 259 199 244 229 216 230 173 185 172 112 188 95

b_lapidarius
true
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Circle -16777216 true false 91 84 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -2674135 true false 97 165 102
Circle -16777216 true false 90 99 120
Circle -16777216 true false 89 112 120
Circle -16777216 true false 92 106 114
Rectangle -16777216 true false 105 165 195 195
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93
Polygon -7500403 true true 188 95 244 169 259 199 244 229 216 230 173 185 172 112 188 95

b_pascuorum
true
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -6459832 true false 97 165 102
Circle -955883 true false 90 99 120
Circle -6459832 true false 89 127 120
Circle -6459832 true false 92 136 114
Circle -6459832 true false 91 99 120
Rectangle -6459832 true false 105 180 195 225
Rectangle -16777216 true false 106 242 188 250
Rectangle -16777216 true false 100 225 196 233
Rectangle -16777216 true false 97 207 199 214
Rectangle -16777216 true false 99 187 201 194
Polygon -7500403 true true 188 95 244 169 259 199 244 229 216 230 173 185 172 112 188 95
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93

b_pratorum
true
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Circle -1184463 true false 91 84 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -955883 true false 97 165 102
Circle -16777216 true false 90 99 120
Circle -16777216 true false 89 126 120
Rectangle -1184463 true false 98 176 195 202
Rectangle -1184463 true false 116 98 187 120
Polygon -7500403 true true 189 94 245 168 260 198 245 228 217 229 174 184 173 111 189 94
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93

b_terrestris
true
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Circle -1184463 true false 91 84 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -1 true false 97 165 102
Circle -16777216 true false 90 99 120
Circle -16777216 true false 89 127 120
Circle -16777216 true false 92 121 114
Rectangle -1184463 true false 98 181 199 210
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93
Polygon -7500403 true true 188 95 244 169 259 199 244 229 216 230 173 185 172 112 188 95

badger
false
0
Polygon -1 true false 104 41 108 32 134 29 156 29 192 31 202 40 168 234 151 229 132 242
Polygon -1 true false 176 247 224 85 246 67 255 57 244 172 197 231 168 259 182 236
Polygon -1 true false 128 256 120 220 69 63 45 59 64 173 92 227 134 267
Circle -1 true false 39 5 67
Circle -1 true false 120 220 60
Circle -16777216 true false 131 238 38
Polygon -16777216 true false 198 29 219 29 245 68 173 249 160 230
Polygon -16777216 true false 109 32 88 33 60 60 123 257 140 233 109 40
Circle -1 true false 191 10 67
Circle -16777216 true false 189 19 64
Circle -16777216 true false 41 13 64
Circle -1 true false 84 91 24
Circle -1 true false 192 91 24
Circle -16777216 true false 197 96 14
Circle -16777216 true false 88 96 14

bar
false
0
Rectangle -7500403 true true 135 0 165 150

bar2
false
0
Rectangle -7500403 true true 105 15 195 285

bee_mb_1
true
0
Circle -7500403 true true 110 75 80
Circle -7500403 true true 101 157 98
Circle -6459832 true false 107 124 86
Line -7500403 true 150 100 105 60
Line -7500403 true 150 100 195 60
Circle -7500403 true true 103 178 92
Circle -7500403 true true 117 227 62
Polygon -7500403 true true 120 150 60 225 60 240 75 255 105 255 120 240 135 165 120 150
Polygon -7500403 true true 180 150 240 225 240 240 225 255 195 255 180 240 165 165 180 150
Circle -16777216 true false 116 88 19
Circle -16777216 true false 163 86 19
Circle -16777216 true false 112 99 19
Circle -16777216 true false 168 97 19

bee_mb_pollen
true
0
Circle -7500403 true true 110 75 80
Circle -7500403 true true 101 157 98
Circle -6459832 true false 107 124 86
Line -7500403 true 150 100 105 60
Line -7500403 true 150 100 195 60
Circle -7500403 true true 103 178 92
Circle -7500403 true true 117 227 62
Polygon -7500403 true true 120 150 60 225 60 240 75 255 105 255 120 240 135 165 120 150
Polygon -7500403 true true 180 150 240 225 240 240 225 255 195 255 180 240 165 165 180 150
Circle -16777216 true false 116 88 19
Circle -16777216 true false 163 86 19
Circle -16777216 true false 112 99 19
Circle -16777216 true false 168 97 19
Circle -1184463 true false 90 240 30
Circle -1184463 true false 180 240 30

beehive1
false
3
Rectangle -6459832 true true 15 135 285 270
Rectangle -7500403 true false 0 105 300 135
Line -16777216 false 15 240 285 240
Rectangle -16777216 true false 120 240 180 255

beehive1super
false
3
Rectangle -6459832 true true 15 195 150 300
Rectangle -7500403 true false 0 180 165 195
Line -16777216 false 15 285 150 285
Rectangle -16777216 true false 60 285 105 300
Line -16777216 false 15 225 150 225

beehive2super
false
3
Rectangle -6459832 true true 15 165 150 300
Rectangle -7500403 true false 0 150 165 165
Line -16777216 false 15 285 150 285
Rectangle -16777216 true false 60 285 105 300
Line -16777216 false 15 225 150 225
Line -16777216 false 15 195 150 195

beehive3super
false
3
Rectangle -6459832 true true 15 135 150 300
Rectangle -7500403 true false 0 120 165 135
Line -16777216 false 15 285 150 285
Rectangle -16777216 true false 60 285 105 300
Line -16777216 false 15 225 150 225
Line -16777216 false 15 195 150 195
Line -16777216 false 15 165 150 165

box
false
0
Polygon -7500403 true true 150 285 285 225 285 75 150 135
Polygon -7500403 true true 150 135 15 75 150 15 285 75
Polygon -7500403 true true 15 75 15 225 150 285 150 135
Line -16777216 false 150 285 150 135
Line -16777216 false 150 135 15 75
Line -16777216 false 150 135 285 75

bug
true
0
Circle -7500403 true true 96 182 108
Circle -7500403 true true 110 127 80
Circle -7500403 true true 110 75 80
Line -7500403 true 150 100 80 30
Line -7500403 true 150 100 220 30

bumblebee
false
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Circle -1184463 true false 91 84 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -16777216 true false 121 52 19
Circle -16777216 true false 160 51 19
Circle -16777216 true false 113 59 19
Circle -16777216 true false 166 59 19
Circle -1 true false 97 165 102
Circle -16777216 true false 90 99 120
Circle -16777216 true false 89 127 120
Circle -16777216 true false 92 121 114
Rectangle -1184463 true false 105 165 195 195
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93
Polygon -7500403 true true 188 95 244 169 259 199 244 229 216 230 173 185 172 112 188 95

bumblebeenest
false
3
Circle -6459832 true true 135 105 90
Circle -6459832 true true 15 135 90
Circle -6459832 true true 150 180 90
Circle -6459832 true true 75 150 90
Circle -6459832 true true 90 210 90
Circle -6459832 true true 195 120 90
Circle -16777216 true false 45 136 42
Circle -16777216 true false 109 151 42
Circle -16777216 true false 166 181 42
Circle -6459832 true true 15 195 90

bumblebeepupa
false
3
Circle -6459832 true true 63 96 175
Circle -16777216 true false 85 118 134
Circle -955883 true false 130 134 16
Circle -955883 true false 151 135 16
Circle -1 true false 140 129 16
Circle -1 true false 136 138 24
Circle -1 true false 125 152 48
Circle -1 true false 134 204 38
Circle -1 true false 127 181 46
Polygon -7500403 true false 139 159 121 191 135 184 122 209 133 234 144 223 144 211 147 168 151 218 156 238 174 225 167 192 174 189 161 159 153 164 145 164

bumbleeggcup
false
3
Circle -6459832 true true 63 93 175
Circle -16777216 true false 105 90 90
Circle -1 true false 116 110 16

bumblelarva
false
0
Circle -6459832 true false 29 59 212
Circle -16777216 true false 45 75 180
Circle -7500403 true true 150 122 60
Circle -7500403 true true 135 110 60
Circle -7500403 true true 120 105 60
Circle -7500403 true true 105 105 60
Circle -7500403 true true 90 105 60
Circle -7500403 true true 69 111 58
Circle -7500403 true true 52 132 44
Circle -7500403 true true 50 152 32
Circle -7500403 true true 54 175 14
Circle -7500403 true true 168 145 44

bumblepupa
true
3
Circle -6459832 true true 61 60 180
Circle -16777216 true false 73 74 152
Circle -955883 true false 133 103 16
Circle -955883 true false 150 102 16
Circle -1 true false 141 96 16
Circle -1 true false 137 108 24
Circle -1 true false 126 116 48
Circle -1 true false 132 166 38
Circle -1 true false 127 143 46
Polygon -7500403 true false 139 121 121 153 135 146 122 171 133 196 144 185 144 173 147 130 151 180 156 200 174 187 167 154 174 151 161 121 153 126 145 126

bumblepupa2
false
3
Circle -6459832 true true 63 93 175

butterfly
true
0
Polygon -7500403 true true 150 165 209 199 225 225 225 255 195 270 165 255 150 240
Polygon -7500403 true true 150 165 89 198 75 225 75 255 105 270 135 255 150 240
Polygon -7500403 true true 139 148 100 105 55 90 25 90 10 105 10 135 25 180 40 195 85 194 139 163
Polygon -7500403 true true 162 150 200 105 245 90 275 90 290 105 290 135 275 180 260 195 215 195 162 165
Polygon -16777216 true false 150 255 135 225 120 150 135 120 150 105 165 120 180 150 165 225
Circle -16777216 true false 135 90 30
Line -16777216 false 150 105 195 60
Line -16777216 false 150 105 105 60

car
false
0
Polygon -7500403 true true 300 180 279 164 261 144 240 135 226 132 213 106 203 84 185 63 159 50 135 50 75 60 0 150 0 165 0 225 300 225 300 180
Circle -16777216 true false 180 180 90
Circle -16777216 true false 30 180 90
Polygon -16777216 true false 162 80 132 78 134 135 209 135 194 105 189 96 180 89
Circle -7500403 true true 47 195 58
Circle -7500403 true true 195 195 58

christmastree1
false
0
Polygon -6459832 true false 137 286 140 261 162 261 164 279 172 289
Polygon -14835848 true false 164 261 201 270 217 264 208 256 164 244 164 235 190 243 210 241 213 231 196 232 157 213 160 194 184 210 199 205 214 191 194 196 174 181 156 171 160 145 172 162 184 163 172 137 155 117 139 127 115 140 141 143 147 146 137 161 143 164 125 176 95 177 83 181 101 186 107 195 122 194
Polygon -14835848 true false 164 261 119 261 104 267 78 262 83 255 100 255 107 258 122 251 130 243 122 239 105 245 91 246 91 233 116 234 126 229 106 222 82 222 99 214 117 216 130 216 129 203
Circle -2674135 true false 171 156 16
Circle -2674135 true false 109 173 16
Circle -2674135 true false 172 190 16
Circle -2674135 true false 125 205 16
Circle -2674135 true false 186 222 16
Circle -2674135 true false 107 231 16
Circle -2674135 true false 149 229 16
Circle -2674135 true false 181 248 16
Circle -2674135 true false 136 160 16
Polygon -2674135 true false 148 123 158 124 154 80

circle
false
0
Circle -7500403 true true 0 0 300

circle 2
false
0
Circle -7500403 true true 0 0 300
Circle -16777216 true false 30 30 240

circleline
true
0
Circle -2674135 false false 60 60 180
Circle -2674135 false false 53 53 194
Circle -2674135 false false 45 45 210
Circle -2674135 false false 45 45 210
Circle -2674135 false false 48 48 204
Circle -2674135 false false 50 50 200
Circle -2674135 false false 47 47 206
Circle -2674135 false false 51 51 198
Circle -2674135 false false 54 54 192
Circle -2674135 false false 55 55 190
Circle -2674135 false false 57 57 186
Circle -2674135 false false 58 58 184
Circle -2674135 false false 52 52 196
Circle -2674135 false false 51 51 198
Circle -2674135 false false 49 49 202
Circle -2674135 false false 45 45 210
Circle -2674135 false false 43 43 214
Circle -2674135 false false 47 47 206

circleline2
true
1
Circle -2674135 false true 7 7 286
Circle -2674135 false true 10 10 280
Circle -2674135 false true 9 9 282
Circle -2674135 false true 8 8 284
Circle -2674135 false true 6 6 288
Circle -2674135 false true 5 5 290
Circle -2674135 false true 3 3 294
Circle -2674135 false true 2 2 296
Circle -2674135 false true 0 0 300
Circle -2674135 false true -1 -1 302
Circle -2674135 false true 1 1 298
Circle -2674135 false true 4 4 292

circlelinesrb
false
0
Circle -2674135 false false 60 60 180
Circle -16777216 false false 45 45 210
Circle -2674135 false false 30 30 240

circlesingle
false
0
Circle -7500403 false true 30 30 240

circletarget
false
1
Circle -2674135 false true 60 60 180
Circle -2674135 false true 53 53 194
Circle -2674135 false true 45 45 210
Circle -2674135 false true 45 45 210
Circle -2674135 false true 48 48 204
Circle -2674135 false true 50 50 200
Circle -2674135 false true 47 47 206
Circle -2674135 false true 51 51 198
Circle -2674135 false true 54 54 192
Circle -2674135 false true 55 55 190
Circle -2674135 false true 57 57 186
Circle -2674135 false true 58 58 184
Circle -2674135 false true 52 52 196
Circle -2674135 false true 51 51 198
Circle -2674135 false true 49 49 202
Circle -2674135 false true 45 45 210
Circle -2674135 false true 43 43 214
Circle -2674135 false true 47 47 206
Line -16777216 false 60 150 240 150
Line -16777216 false 150 60 150 240

cloud
false
0
Circle -7500403 true true 13 118 94
Circle -7500403 true true 86 101 127
Circle -7500403 true true 51 51 108
Circle -7500403 true true 118 43 95
Circle -7500403 true true 158 68 134

comet
false
4
Polygon -1184463 true true 287 134 268 121 234 109 196 108 169 108 144 109 110 114 87 124 55 131 39 143 14 155 7 168 25 159 54 153 30 168 15 177 6 189 28 182 75 166 107 161 80 180 29 203 10 230 41 221 83 200 116 195 77 214 55 228 36 261 91 229 116 218 139 203 146 184 158 177 196 162 238 155 265 159 289 165 295 155 297 140

cow
false
0
Polygon -7500403 true true 200 193 197 249 179 249 177 196 166 187 140 189 93 191 78 179 72 211 49 209 48 181 37 149 25 120 25 89 45 72 103 84 179 75 198 76 252 64 272 81 293 103 285 121 255 121 242 118 224 167
Polygon -7500403 true true 73 210 86 251 62 249 48 208
Polygon -7500403 true true 25 114 16 195 9 204 23 213 25 200 39 123

crown
false
0
Polygon -1184463 true false 15 150 45 225 255 225 285 150 15 150
Polygon -1184463 true false 150 120 90 150 210 150 150 120
Polygon -1184463 true false 45 120 15 150 75 150 45 120
Polygon -1184463 true false 255 120 225 150 285 150 255 120
Rectangle -1184463 true false 135 75 165 135
Rectangle -1184463 true false 120 90 180 105
Circle -2674135 true false 120 150 60

csodeselected
false
4
Circle -13345367 true false 0 0 300
Circle -1184463 true true 30 30 240
Circle -2674135 true false 135 0 30
Circle -2674135 true false 135 270 30
Circle -2674135 true false 270 135 30
Circle -2674135 true false 0 135 30
Circle -2674135 true false 30 45 30
Circle -2674135 true false 240 225 30
Circle -2674135 true false 240 45 30
Circle -2674135 true false 45 240 30
Circle -2674135 true false 75 75 150
Circle -13345367 true false 96 96 108

csoselected
false
4
Circle -13345367 true false 0 0 300
Circle -1184463 true true 30 30 240
Circle -2674135 true false 135 0 30
Circle -2674135 true false 135 270 30
Circle -2674135 true false 270 135 30
Circle -2674135 true false 0 135 30
Circle -2674135 true false 30 45 30
Circle -2674135 true false 240 225 30
Circle -2674135 true false 240 45 30
Circle -2674135 true false 45 240 30

cylinder
false
0
Circle -7500403 true true 0 0 300

dot
false
0
Circle -7500403 true true 90 90 120

face happy
false
0
Circle -7500403 true true 8 8 285
Circle -16777216 true false 60 75 60
Circle -16777216 true false 180 75 60
Polygon -16777216 true false 150 255 90 239 62 213 47 191 67 179 90 203 109 218 150 225 192 218 210 203 227 181 251 194 236 217 212 240

face neutral
false
0
Circle -7500403 true true 8 7 285
Circle -16777216 true false 60 75 60
Circle -16777216 true false 180 75 60
Rectangle -16777216 true false 60 195 240 225

face sad
false
0
Circle -7500403 true true 8 8 285
Circle -16777216 true false 60 75 60
Circle -16777216 true false 180 75 60
Polygon -16777216 true false 150 168 90 184 62 210 47 232 67 244 90 220 109 205 150 198 192 205 210 220 227 242 251 229 236 206 212 183

fadedflower
false
0
Polygon -6459832 true false 75 195 165 165 180 210 180 240 150 300 165 300 195 240 195 195 165 135
Circle -7500403 true true 10 252 38
Circle -7500403 true true 70 132 38
Circle -7500403 true true 102 175 38
Circle -7500403 true true 87 237 38
Circle -7500403 true true -5 145 38
Circle -7500403 true true 6 156 108
Circle -16777216 true false 23 173 74
Polygon -6459832 true false 189 233 210 225 240 225 225 285 210 240
Polygon -6459832 true false 180 240 150 240 105 240 90 285 120 255

fieldlegume
false
4
Circle -1184463 true true 0 0 300
Rectangle -13345367 true false 90 45 120 240
Rectangle -13345367 true false 120 210 240 240

fieldlegume2
false
4
Circle -1184463 true true 0 0 300
Rectangle -13345367 true false 60 30 90 270
Rectangle -16777216 false false 60 30 90 270
Rectangle -13345367 true false 105 30 135 270
Rectangle -13345367 true false 165 30 195 270
Rectangle -13345367 true false 210 30 240 270
Rectangle -16777216 false false 165 30 195 270
Rectangle -16777216 false false 105 30 135 270
Rectangle -16777216 false false 210 30 240 270

fieldmargin2
false
4
Circle -1184463 true true 0 0 300
Rectangle -13345367 true false 60 60 90 240
Rectangle -13345367 true false 210 60 240 240
Polygon -13345367 true false 90 60 150 135 135 150 75 75 90 60
Polygon -13345367 true false 210 60 225 75 150 165 135 150

fieldplot
false
4
Circle -1184463 true true 0 0 300
Circle -13345367 true false 101 41 127
Circle -1184463 true true 71 41 127
Rectangle -13345367 true false 135 45 150 270

fieldplot2
false
4
Circle -1184463 true true 0 0 300
Rectangle -13345367 true false 75 75 225 225
Rectangle -16777216 false false 75 75 225 225

fish
false
0
Polygon -1 true false 44 131 21 87 15 86 0 120 15 150 0 180 13 214 20 212 45 166
Polygon -1 true false 135 195 119 235 95 218 76 210 46 204 60 165
Polygon -1 true false 75 45 83 77 71 103 86 114 166 78 135 60
Polygon -7500403 true true 30 136 151 77 226 81 280 119 292 146 292 160 287 170 270 195 195 210 151 212 30 166
Circle -16777216 true false 215 106 30

flag
false
0
Rectangle -7500403 true true 60 15 75 300
Polygon -7500403 true true 90 150 270 90 90 30
Line -7500403 true 75 135 90 135
Line -7500403 true 75 45 90 45

flower
false
0
Polygon -10899396 true false 135 120 165 165 180 210 180 240 150 300 165 300 195 240 195 195 165 135
Circle -7500403 true true 85 132 38
Circle -7500403 true true 130 147 38
Circle -7500403 true true 192 85 38
Circle -7500403 true true 85 40 38
Circle -7500403 true true 177 40 38
Circle -7500403 true true 177 132 38
Circle -7500403 true true 70 85 38
Circle -7500403 true true 130 25 38
Circle -7500403 true true 96 51 108
Circle -16777216 true false 113 68 74
Polygon -10899396 true false 189 233 219 188 249 173 279 188 234 218
Polygon -10899396 true false 180 255 150 210 105 210 75 240 135 240

flowerorange
false
0
Polygon -10899396 true false 135 120 165 165 180 210 180 240 150 300 165 300 195 240 195 195 165 135
Circle -7500403 true true 85 132 38
Circle -7500403 true true 130 147 38
Circle -7500403 true true 192 85 38
Circle -7500403 true true 85 40 38
Circle -7500403 true true 177 40 38
Circle -7500403 true true 177 132 38
Circle -7500403 true true 70 85 38
Circle -7500403 true true 130 25 38
Circle -7500403 true true 96 51 108
Circle -955883 true false 113 68 74
Polygon -10899396 true false 189 233 219 188 249 173 279 188 234 218
Polygon -10899396 true false 180 255 150 210 105 210 75 240 135 240

halfline
true
0
Line -7500403 true 150 0 150 150

hammerandsickle
false
0
Circle -16777216 true false 40 40 224
Circle -2674135 true false 116 75 118
Circle -16777216 true false 94 62 118
Polygon -2674135 true false 137 173 147 182 116 212 109 206
Circle -2674135 true false 100 198 24
Polygon -2674135 true false 226 228 232 212 123 103 112 113
Polygon -2674135 true false 100 141 77 125 118 81 153 82

house
false
0
Rectangle -7500403 true true 45 120 255 285
Rectangle -16777216 true false 120 210 180 285
Polygon -7500403 true true 15 120 150 15 285 120
Line -16777216 false 30 120 270 120

identifier
false
0
Line -7500403 true 150 90 150 135
Line -7500403 true 90 150 135 150
Circle -2674135 false false 105 105 90
Line -7500403 true 165 150 210 150
Line -7500403 true 150 165 150 210

invisible
false
3

leaf
false
0
Polygon -7500403 true true 150 210 135 195 120 210 60 210 30 195 60 180 60 165 15 135 30 120 15 105 40 104 45 90 60 90 90 105 105 120 120 120 105 60 120 60 135 30 150 15 165 30 180 60 195 60 180 120 195 120 210 105 240 90 255 90 263 104 285 105 270 120 285 135 240 165 240 180 270 195 240 210 180 210 165 195
Polygon -7500403 true true 135 195 135 240 120 255 105 255 105 285 135 285 165 240 165 195

line
true
0
Line -7500403 true 150 0 150 300

pentagon
false
0
Polygon -7500403 true true 150 15 15 120 60 285 240 285 285 120

person
false
0
Circle -7500403 true true 110 5 80
Polygon -7500403 true true 105 90 120 195 90 285 105 300 135 300 150 225 165 300 195 300 210 285 180 195 195 90
Rectangle -7500403 true true 127 79 172 94
Polygon -7500403 true true 195 90 240 150 225 180 165 105
Polygon -7500403 true true 105 90 60 150 75 180 135 105

pete
false
13
Polygon -2064490 true true 105 90 120 195 90 285 105 300 135 300 150 225 165 300 195 300 210 285 180 195 195 90
Polygon -1 true false 60 195 90 210 114 154 120 195 180 195 187 157 210 210 240 195 195 90 165 90 150 105 150 150 135 90 105 90
Circle -2064490 true true 110 5 80
Rectangle -2064490 true true 127 79 172 94
Polygon -1 true false 120 90 120 180 120 195 90 285 105 300 135 300 150 225 165 300 195 300 210 285 180 195 180 90 172 89 165 135 135 135 127 90
Polygon -1 true false 115 2 112 19 70 31 70 38 108 46 116 32 143 25 179 24 187 34 223 21 221 12 177 14 166 -2
Rectangle -7500403 true false 225 209 258 255
Rectangle -16777216 false false 115 24 182 99
Line -16777216 false 127 26 127 95
Line -16777216 false 142 24 143 96
Line -16777216 false 156 27 157 96
Line -16777216 false 167 25 168 96
Line -16777216 false 115 76 181 75
Line -16777216 false 115 85 182 85
Line -16777216 false 117 60 180 60
Line -16777216 false 116 45 179 45
Circle -7500403 true false 222 188 36
Polygon -7500403 true false 249 211 257 217 276 188 268 184 247 195
Polygon -6459832 true false 226 204 199 205 227 250
Circle -16777216 true false 143 173 10
Circle -16777216 true false 142 151 10
Line -16777216 false 120 195 179 195
Line -16777216 false 115 34 178 34

plant
false
0
Rectangle -7500403 true true 135 90 165 300
Polygon -7500403 true true 135 255 90 210 45 195 75 255 135 285
Polygon -7500403 true true 165 255 210 210 255 195 225 255 165 285
Polygon -7500403 true true 135 180 90 135 45 120 75 180 135 210
Polygon -7500403 true true 165 180 165 210 225 180 255 120 210 135
Polygon -7500403 true true 135 105 90 60 45 45 75 105 135 135
Polygon -7500403 true true 165 105 165 135 225 105 255 45 210 60
Polygon -7500403 true true 135 90 120 45 150 15 180 45 165 90

psithyrus
false
0
Circle -7500403 true true 110 45 80
Circle -16777216 true false 90 116 120
Circle -1184463 true false 91 84 120
Line -7500403 true 152 76 120 34
Line -7500403 true 150 72 181 33
Circle -2674135 true false 121 52 19
Circle -2674135 true false 160 51 19
Circle -2674135 true false 113 59 19
Circle -2674135 true false 166 59 19
Circle -1 true false 97 165 102
Circle -16777216 true false 90 99 120
Circle -16777216 true false 89 127 120
Circle -16777216 true false 92 121 114
Rectangle -1184463 true false 98 181 199 210
Polygon -7500403 true true 111 98 55 168 40 198 55 228 85 228 130 183 129 110 115 93
Polygon -7500403 true true 188 95 244 169 259 199 244 229 216 230 173 185 172 112 188 95

queen
true
6
Circle -13840069 true true 114 48 72
Circle -13840069 true true 101 112 98
Circle -16777216 true false 107 79 86
Line -13840069 true 150 70 105 30
Line -13840069 true 150 70 195 30
Circle -13840069 true true 109 170 78
Circle -13840069 true true 125 230 50
Polygon -7500403 true false 120 120 60 195 60 210 75 225 105 225 120 210 135 135 120 120
Polygon -7500403 true false 180 120 240 195 240 210 225 225 195 225 180 210 165 135 180 120
Circle -16777216 true false 116 58 19
Circle -16777216 true false 163 56 19
Circle -16777216 true false 112 69 19
Circle -16777216 true false 168 67 19
Circle -13840069 true true 115 199 70
Circle -13791810 true false 121 95 60
Circle -13840069 true true 137 267 26
Circle -13840069 true true 132 253 34
Line -16777216 false 117 228 181 227
Line -16777216 false 126 258 174 256
Line -16777216 false 166 275 133 276
Line -16777216 false 123 192 176 190

reindeer
false
0
Polygon -7500403 true true 195 193 195 251 184 247 183 192 172 156 141 170 98 169 65 154 61 210 47 211 46 183 35 151 23 122 23 91 33 83 103 91 177 77 196 78 250 66 270 83 293 110 291 123 259 115 240 111 219 158
Polygon -7500403 true true 62 207 73 246 62 249 48 208
Polygon -7500403 true true 41 83 9 81 18 90 24 104
Polygon -7500403 true true 241 75 220 48 207 22 200 0 218 27 226 38 231 17 236 26 231 45 237 56 241 37 247 46 244 60 250 71

rip
false
0
Circle -16777216 true false 90 15 150
Circle -7500403 true true 75 15 150
Rectangle -16777216 true false 75 60 255 270
Rectangle -7500403 true true 60 60 240 270
Polygon -16777216 true false 94 215 100 214 99 177 110 219 120 214 104 171 113 169 122 166 125 157 125 145 120 133 109 130 99 130 87 130 80 132 81 140 88 139 90 147 89 164 89 176 89 190 86 202 88 211 89 216 98 216
Rectangle -16777216 true false 144 130 157 216
Polygon -16777216 true false 188 216 194 215 193 178 198 173 198 172 207 170 216 167 219 158 219 146 214 134 203 131 193 131 181 131 174 133 175 141 182 140 184 148 183 165 183 177 183 191 180 203 182 212 183 217 192 217
Circle -7500403 true true 190 138 22
Circle -7500403 true true 95 138 22

scalebar
false
14
Line -16777216 true 150 150 300 150
Line -1 false 300 150 270 150
Line -1 false 180 150 150 150
Line -1 false 240 150 210 150

scalebar_half
false
14
Rectangle -16777216 true true 150 270 300 285
Rectangle -1 true false 180 270 210 285
Rectangle -1 true false 240 270 270 285
Rectangle -1 false false 150 270 300 285
Rectangle -13840069 false false 0 0 300 300

scaledistance
true
0

sheep
false
15
Circle -1 true true 203 65 88
Circle -1 true true 70 65 162
Circle -1 true true 150 105 120
Polygon -7500403 true false 218 120 240 165 255 165 278 120
Circle -7500403 true false 214 72 67
Rectangle -1 true true 164 223 179 298
Polygon -1 true true 45 285 30 285 30 240 15 195 45 210
Circle -1 true true 3 83 150
Rectangle -1 true true 65 221 80 296
Polygon -1 true true 195 285 210 285 210 240 240 210 195 210
Polygon -7500403 true false 276 85 285 105 302 99 294 83
Polygon -7500403 true false 219 85 210 105 193 99 201 83

skull
false
0
Circle -1 true false 17 -5 232
Circle -1 true false 5 10 220
Circle -1 true false 62 0 220
Circle -1 true false 62 19 220
Circle -1 true false 5 10 220
Circle -1 true false 47 -5 232
Rectangle -1 true false 75 225 210 285
Rectangle -7500403 true true 150 258 178 285
Polygon -1 true false 203 250 230 194 177 183
Circle -16777216 true false 46 76 88
Polygon -16777216 true false 135 165 135 210 120 210 135 165
Polygon -16777216 true false 150 165 150 210 165 210 150 165
Line -16777216 false 135 285 135 261
Line -16777216 false 120 285 120 262
Rectangle -7500403 true true 135 269 153 285
Rectangle -7500403 true true 195 260 210 285
Polygon -1 true false 60 195 76 254 105 240 75 210 60 210
Circle -16777216 true false 153 77 88
Rectangle -7500403 true true 75 260 103 285

square
false
0
Rectangle -7500403 true true 30 30 270 270

square 2
false
0
Rectangle -7500403 true true 30 30 270 270
Rectangle -16777216 true false 60 60 240 240

squareline
false
1
Rectangle -2674135 true true 0 0 300 15
Rectangle -2674135 true true 0 285 300 300
Rectangle -2674135 true true 0 0 15 300
Rectangle -2674135 true true 285 0 300 300

star
false
0
Polygon -7500403 true true 151 1 185 108 298 108 207 175 242 282 151 216 59 282 94 175 3 108 116 108

sun
false
0
Circle -7500403 true true 75 75 150
Polygon -7500403 true true 300 150 240 120 240 180
Polygon -7500403 true true 150 0 120 60 180 60
Polygon -7500403 true true 150 300 120 240 180 240
Polygon -7500403 true true 0 150 60 120 60 180
Polygon -7500403 true true 60 195 105 240 45 255
Polygon -7500403 true true 60 105 105 60 45 45
Polygon -7500403 true true 195 60 240 105 255 45
Polygon -7500403 true true 240 195 195 240 255 255

switchbuttonoff
false
8
Rectangle -16777216 true false 0 0 300 300
Rectangle -11221820 true true 15 15 285 285
Polygon -2674135 true false 60 75 75 60 225 210 210 225 60 75
Polygon -2674135 true false 60 210 75 225 225 75 210 60 60 210

switchbuttonoff_old
false
8
Rectangle -16777216 true false 0 0 300 300
Rectangle -11221820 true true 15 15 285 285
Rectangle -7500403 true false 90 60 195 225
Rectangle -16777216 true false 90 60 195 90

switchbuttonon
false
8
Rectangle -16777216 true false 0 0 300 300
Rectangle -11221820 true true 15 15 285 285
Polygon -14835848 true false 90 165 105 150 150 195 135 210
Polygon -14835848 true false 135 210 120 195 210 90 225 105

switchbuttonon_old
false
8
Rectangle -2674135 true false 0 0 300 300
Rectangle -11221820 true true 30 30 255 270
Rectangle -7500403 true false 90 60 195 225
Rectangle -2674135 true false 90 195 195 225
Line -16777216 false 90 135 195 135

target
false
0
Circle -7500403 true true 0 0 300
Circle -16777216 true false 30 30 240
Circle -7500403 true true 60 60 180
Circle -16777216 true false 90 90 120
Circle -7500403 true true 120 120 60

tree
false
0
Circle -7500403 true true 118 3 94
Rectangle -6459832 true false 120 195 180 300
Circle -7500403 true true 65 21 108
Circle -7500403 true true 116 41 127
Circle -7500403 true true 45 90 120
Circle -7500403 true true 104 74 152

triangle
false
0
Polygon -7500403 true true 150 30 15 255 285 255

triangle 2
false
0
Polygon -7500403 true true 150 30 15 255 285 255
Polygon -16777216 true false 151 99 225 223 75 224

truck
false
0
Rectangle -7500403 true true 4 45 195 187
Polygon -7500403 true true 296 193 296 150 259 134 244 104 208 104 207 194
Rectangle -1 true false 195 60 195 105
Polygon -16777216 true false 238 112 252 141 219 141 218 112
Circle -16777216 true false 234 174 42
Rectangle -7500403 true true 181 185 214 194
Circle -16777216 true false 144 174 42
Circle -16777216 true false 24 174 42
Circle -7500403 false true 24 174 42
Circle -7500403 false true 144 174 42
Circle -7500403 false true 234 174 42

turtle
true
0
Polygon -10899396 true false 215 204 240 233 246 254 228 266 215 252 193 210
Polygon -10899396 true false 195 90 225 75 245 75 260 89 269 108 261 124 240 105 225 105 210 105
Polygon -10899396 true false 105 90 75 75 55 75 40 89 31 108 39 124 60 105 75 105 90 105
Polygon -10899396 true false 132 85 134 64 107 51 108 17 150 2 192 18 192 52 169 65 172 87
Polygon -10899396 true false 85 204 60 233 54 254 72 266 85 252 107 210
Polygon -7500403 true true 119 75 179 75 209 101 224 135 220 225 175 261 128 261 81 224 74 135 88 99

virus1
true
0
Polygon -7500403 true true 90 45 120 15 180 15 210 45 210 90 180 120 120 120 90 90 90 45
Rectangle -7500403 true true 135 120 165 195
Rectangle -7500403 true true 105 210 195 195
Rectangle -7500403 true true 105 195 195 210
Polygon -7500403 true true 180 195 195 210 240 165 225 150 180 195 195 210
Polygon -7500403 true true 105 210 120 195 75 150 60 165 105 210
Polygon -7500403 true true 240 165 285 210 270 225 225 180
Polygon -7500403 true true 60 165 75 180 30 225 15 210 60 165
Rectangle -7500403 true true 120 150 135 225
Rectangle -7500403 true true 165 150 180 225

wheel
false
0
Circle -7500403 true true 3 3 294
Circle -16777216 true false 30 30 240
Line -7500403 true 150 285 150 15
Line -7500403 true 15 150 285 150
Circle -7500403 true true 120 120 60
Line -7500403 true 216 40 79 269
Line -7500403 true 40 84 269 221
Line -7500403 true 40 216 269 79
Line -7500403 true 84 40 221 269

wolf
false
0
Polygon -16777216 true false 253 133 245 131 245 133
Polygon -7500403 true true 2 194 13 197 30 191 38 193 38 205 20 226 20 257 27 265 38 266 40 260 31 253 31 230 60 206 68 198 75 209 66 228 65 243 82 261 84 268 100 267 103 261 77 239 79 231 100 207 98 196 119 201 143 202 160 195 166 210 172 213 173 238 167 251 160 248 154 265 169 264 178 247 186 240 198 260 200 271 217 271 219 262 207 258 195 230 192 198 210 184 227 164 242 144 259 145 284 151 277 141 293 140 299 134 297 127 273 119 270 105
Polygon -7500403 true true -1 195 14 180 36 166 40 153 53 140 82 131 134 133 159 126 188 115 227 108 236 102 238 98 268 86 269 92 281 87 269 103 269 113

x
false
0
Polygon -7500403 true true 270 75 225 30 30 225 75 270
Polygon -7500403 true true 30 75 75 30 270 225 225 270

@#$#@#$#@
NetLogo 5.3.1
@#$#@#$#@
@#$#@#$#@
@#$#@#$#@
<experiments>
  <experiment name="BEE-STEWARD Default" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="1025"/>
    <metric>Day</metric>
    <metric>TotalEggs</metric>
    <metric>TotalLarvae</metric>
    <metric>TotalPupae</metric>
    <metric>TotalAdultWorkers</metric>
    <metric>TotalMales</metric>
    <metric>TotalAdultMales</metric>
    <metric>TotalQueens</metric>
    <metric>TotalAdultQueens</metric>
    <metric>TotalColonies</metric>
    <metric>ColonyDensity_km2</metric>
    <metric>TotalAdultQueensEverProduced</metric>
    <metric>TotalAdultsEverProduced</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;_SYSTEM_Example_Farm.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="20"/>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 500&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD VariousOutput" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="1095"/>
    <metric>Day</metric>
    <metric>sum [ area_sqm ] of foodsources with [masterpatch? = true]</metric>
    <metric>sum [nectarMax_myl * (stopDay - startDay)] of foodsources</metric>
    <metric>sum [pollenMax_g * (stopDay - startDay)] of foodsources</metric>
    <metric>sum [nectar_myl] of foodsources</metric>
    <metric>sum [pollen_g] of foodsources</metric>
    <metric>PopulationSizeDay365List</metric>
    <metric>TimeToExtinction</metric>
    <metric>TotalActiveBees</metric>
    <metric>TotalEggs</metric>
    <metric>TotalLarvae</metric>
    <metric>TotalPupae</metric>
    <metric>TotalAdultWorkers</metric>
    <metric>TotalMales</metric>
    <metric>TotalAdultMales</metric>
    <metric>TotalQueens</metric>
    <metric>TotalAdultQueens</metric>
    <metric>TotalMatedQueens</metric>
    <metric>TotalUnmatedQueens</metric>
    <metric>TotalHibernatingQueens</metric>
    <metric>TotalAdults</metric>
    <metric>TotalColonies</metric>
    <metric>ColonyDensity_km2</metric>
    <metric>TotalAdultMalesEverProduced</metric>
    <metric>TotalAdultQueensEverProduced</metric>
    <metric>TotalAdultsEverProduced</metric>
    <metric>TotalBeesEverProduced</metric>
    <metric>TotalBeesEverDied</metric>
    <metric>TotalColoniesEverProduced</metric>
    <metric>TotalForagingTripsToday</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;_SYSTEM_Example_Farm.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="20"/>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 500&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;InitialQueensModifierBehaviorSpace&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD 2 maps" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="1095"/>
    <metric>Day</metric>
    <metric>sum [ area_sqm ] of foodsources with [masterpatch? = true]</metric>
    <metric>sum [nectarMax_myl * (stopDay - startDay)] of foodsources</metric>
    <metric>sum [pollenMax_g * (stopDay - startDay)] of foodsources</metric>
    <metric>sum [nectar_myl] of foodsources</metric>
    <metric>sum [pollen_g] of foodsources</metric>
    <metric>TotalEggs</metric>
    <metric>TotalLarvae</metric>
    <metric>TotalPupae</metric>
    <metric>TotalAdultWorkers</metric>
    <metric>TotalMales</metric>
    <metric>TotalAdultMales</metric>
    <metric>TotalQueens</metric>
    <metric>TotalAdultQueens</metric>
    <metric>TotalColonies</metric>
    <metric>ColonyDensity_km2</metric>
    <metric>TotalAdultQueensEverProduced</metric>
    <metric>TotalAdultsEverProduced</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;_SYSTEM_Example_Farm.png&quot;"/>
      <value value="&quot;_SYSTEM_Sussex1.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="20"/>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 500&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD InitQueens" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="1095"/>
    <metric>Day</metric>
    <metric>TotalEggs</metric>
    <metric>TotalLarvae</metric>
    <metric>TotalPupae</metric>
    <metric>TotalAdultWorkers</metric>
    <metric>TotalMales</metric>
    <metric>TotalAdultMales</metric>
    <metric>TotalQueens</metric>
    <metric>TotalAdultQueens</metric>
    <metric>TotalColonies</metric>
    <metric>ColonyDensity_km2</metric>
    <metric>TotalAdultQueensEverProduced</metric>
    <metric>TotalAdultsEverProduced</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;_SYSTEM_Example_Farm.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="20"/>
    <enumeratedValueSet variable="InitialQueensModifierBehaviorSpace">
      <value value="0.5"/>
      <value value="1"/>
      <value value="2"/>
      <value value="5"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 500&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;InitialQueensModifierBehaviorSpace&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD SmallerOutputFile" repetitions="1" runMetricsEveryStep="false">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="3650"/>
    <metric>PopulationSizeDay365List</metric>
    <metric>TimeToExtinction</metric>
    <metric>TotalAdultQueens</metric>
    <metric>TotalAdultMalesEverProduced</metric>
    <metric>TotalAdultQueensEverProduced</metric>
    <metric>TotalAdultsEverProduced</metric>
    <metric>TotalBeesEverProduced</metric>
    <metric>TotalBeesEverDied</metric>
    <metric>TotalColoniesEverProduced</metric>
    <metric>TotalAdultQueensEverProduced</metric>
    <metric>TotalAdultsEverProduced</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;_SYSTEM_Example_Farm.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="20"/>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 500&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD MultipleSpecies InitQueens" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="1095"/>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" ]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" ]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "egg"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "egg"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "larva"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "larva"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "pupa"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "pupa"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "adult"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "adult"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "adult" and caste = "worker"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "adult" and caste = "worker"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "adult" and caste = "male"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "adult" and caste = "male"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "adult" and caste = "queen"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "adult" and caste = "queen"]</metric>
    <metric>count colonies with [ speciesNameColony = "B_terrestris" ]</metric>
    <metric>count colonies with [ speciesNameColony = "B_lapidarius" ]</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;_SYSTEM_Example_Farm.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="20"/>
    <enumeratedValueSet variable="InitialQueensModifierBehaviorSpace">
      <value value="0.5"/>
      <value value="1"/>
      <value value="2"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 100 B_lapidarius 50&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;InitialQueensModifierBehaviorSpace&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD Rotation" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="1095"/>
    <metric>Day</metric>
    <metric>sum [ area_sqm ] of foodsources with [masterpatch? = true]</metric>
    <metric>sum [nectarMax_myl * (stopDay - startDay)] of foodsources</metric>
    <metric>sum [pollenMax_g * (stopDay - startDay)] of foodsources</metric>
    <metric>sum [nectar_myl] of foodsources</metric>
    <metric>sum [pollen_g] of foodsources</metric>
    <metric>TotalEggs</metric>
    <metric>TotalLarvae</metric>
    <metric>TotalPupae</metric>
    <metric>TotalAdultWorkers</metric>
    <metric>TotalMales</metric>
    <metric>TotalAdultMales</metric>
    <metric>TotalQueens</metric>
    <metric>TotalAdultQueens</metric>
    <metric>TotalColonies</metric>
    <metric>ColonyDensity_km2</metric>
    <metric>TotalAdultQueensEverProduced</metric>
    <metric>TotalAdultsEverProduced</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;Example_Farm_Rotation.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="20"/>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 100&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;Example_Farm_Rotation_Foodsources.txt Example_Farm_Rotation_2_Foodsources.txt Example_Farm_Rotation_3_Foodsources.txt&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD Manuscript Experiment" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="1825"/>
    <metric>Ticks</metric>
    <metric>TotalColonies</metric>
    <metric>TotalAdultWorkers</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;Example_Farm_Baseline.png&quot;"/>
      <value value="&quot;Example_Farm_plot.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="20"/>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 100&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD Default Suss1" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="3650"/>
    <metric>Day</metric>
    <metric>TotalEggs</metric>
    <metric>TotalLarvae</metric>
    <metric>TotalPupae</metric>
    <metric>TotalAdultWorkers</metric>
    <metric>TotalMales</metric>
    <metric>TotalAdultMales</metric>
    <metric>TotalQueens</metric>
    <metric>TotalAdultQueens</metric>
    <metric>TotalColonies</metric>
    <metric>ColonyDensity_km2</metric>
    <metric>TotalAdultQueensEverProduced</metric>
    <metric>TotalAdultsEverProduced</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;_SYSTEM_Sussex1.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="3"/>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 7500&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD Multiple Parameters" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="1095"/>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" ]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" ]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "egg"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "egg"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "larva"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "larva"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "pupa"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "pupa"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "adult"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "adult"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "adult" and caste = "worker"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "adult" and caste = "worker"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "adult" and caste = "male"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "adult" and caste = "male"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_terrestris" and stage = "adult" and caste = "queen"]</metric>
    <metric>sum [ number ] of  bees with [ speciesName = "B_lapidarius" and stage = "adult" and caste = "queen"]</metric>
    <metric>count colonies with [ speciesNameColony = "B_terrestris" ]</metric>
    <metric>count colonies with [ speciesNameColony = "B_lapidarius" ]</metric>
    <metric>count foodsources</metric>
    <metric>sum [nectarmax_myl] of foodsources</metric>
    <metric>sum [pollenmax_g] of foodsources</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;_SYSTEM_Example_Farm.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="20"/>
    <enumeratedValueSet variable="InitialQueensModifierBehaviorSpace">
      <value value="0.5"/>
      <value value="1"/>
      <value value="2"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="AbundanceBoost">
      <value value="0.5"/>
      <value value="1"/>
      <value value="2"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="MergeHedges?">
      <value value="true"/>
      <value value="false"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 100 B_lapidarius 50&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;InitialQueensModifierBehaviorSpace AbundanceBoost MergeHedges?&quot;"/>
    </enumeratedValueSet>
  </experiment>
  <experiment name="BEE-STEWARD Nectar Pollen Values" repetitions="1" runMetricsEveryStep="true">
    <setup>SetupBehaviorSpace</setup>
    <go>go</go>
    <timeLimit steps="365"/>
    <metric>Day</metric>
    <metric>sum [nectar_myl] of foodsources with [patchtype = "Crop_Maize"]</metric>
    <metric>sum [pollen_g] of foodsources with [patchtype = "Crop_Maize"]</metric>
    <metric>sum [area_sqm] of foodsources with [patchtype = "Crop_Maize" and masterpatch? = true]</metric>
    <metric>sum [nectar_myl] of foodsources with [patchtype = "Grassland"]</metric>
    <metric>sum [pollen_g] of foodsources with [patchtype = "Grassland"]</metric>
    <metric>sum [area_sqm] of foodsources with [patchtype = "Grassland" and masterpatch? = true]</metric>
    <metric>sum [nectar_myl] of foodsources with [patchtype = "Hedgerow"]</metric>
    <metric>sum [pollen_g] of foodsources with [patchtype = "Hedgerow"]</metric>
    <metric>sum [area_sqm] of foodsources with [patchtype = "Hedgerow" and masterpatch? = true]</metric>
    <metric>sum [nectar_myl] of foodsources with [patchtype = "Improved"]</metric>
    <metric>sum [pollen_g] of foodsources with [patchtype = "Improved"]</metric>
    <metric>sum [area_sqm] of foodsources with [patchtype = "Improved" and masterpatch? = true]</metric>
    <metric>sum [nectar_myl] of foodsources with [patchtype = "Scrub"]</metric>
    <metric>sum [pollen_g] of foodsources with [patchtype = "Scrub"]</metric>
    <metric>sum [area_sqm] of foodsources with [patchtype = "Scrub" and masterpatch? = true]</metric>
    <metric>sum [nectar_myl] of foodsources with [patchtype = "Woodland"]</metric>
    <metric>sum [pollen_g] of foodsources with [patchtype = "Woodland"]</metric>
    <metric>sum [area_sqm] of foodsources with [patchtype = "Woodland" and masterpatch? = true]</metric>
    <enumeratedValueSet variable="MyMap">
      <value value="&quot;_SYSTEM_Example_Farm.png&quot;"/>
    </enumeratedValueSet>
    <steppedValueSet variable="RAND_SEED" first="1" step="1" last="1"/>
    <enumeratedValueSet variable="BeeSpeciesInitialQueensListAsString">
      <value value="&quot;B_terrestris 500&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="CropRotationListAsString">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
    <enumeratedValueSet variable="BehaviourSpaceParameters">
      <value value="&quot;&quot;"/>
    </enumeratedValueSet>
  </experiment>
</experiments>
@#$#@#$#@
@#$#@#$#@
default
0.0
-0.2 0 0.0 1.0
0.0 1 1.0 0.0
0.2 0 0.0 1.0
link direction
true
0
Line -7500403 true 150 150 90 180
Line -7500403 true 150 150 210 180

@#$#@#$#@
0
@#$#@#$#@
