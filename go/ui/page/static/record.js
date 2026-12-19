// Record keeps the days of the run (run.go describes the data), so that the page can show each of them again.

import { date, year } from "./format.js";

const inColonies = ["eggs", "larvae", "pupae", "workers", "males", "queens", "cuckoos"];

// colonySize is the number of bees in the colony, brood included.
export function colonySize(colony) {
  return inColonies.reduce((sum, key) => sum + colony[key], 0);
}

export class Record {
  constructor(info, keptDays) {
    this.info = info;
    this.keptDays = keptDays;
    this.days = []; // by tick
    this.landscapes = new Map(); // by number
    this.series = { beesInColonies: [] }; // every number of Day.totals by tick, as the charts need it
    this.founded = new Map(); // colony id -> {species, founded}
  }

  add(days) {
    for (const day of days) {
      this.days[day.tick] = day;
      for (const [key, value] of Object.entries(day.totals)) {
        (this.series[key] ??= [])[day.tick] = value;
      }
      this.series.beesInColonies[day.tick] = colonySize(day.totals);
      day.byId = new Map(day.colonies.map((c) => [c.id, c]));
      for (const c of day.colonies) {
        if (!this.founded.has(c.id)) {
          this.founded.set(c.id, { species: c.species, founded: c.founded });
        }
      }
      const old = this.days[day.tick - this.keptDays - 1];
      if (old && !old.reduced) {
        Object.assign(old, { reduced: true, food: [], colonies: [], badgers: [], byId: new Map() });
      }
    }
  }

  // latest is the tick the model has reached, first the oldest one with all data.
  get latest() {
    return this.days.length - 1;
  }

  get first() {
    return Math.max(this.latest - this.keptDays, 0);
  }

  get finished() {
    return this.days[this.latest].finished;
  }

  // length is the number of days the page shows on its time axes: the length of the run, or full years so far in a run
  // without a limit.
  get length() {
    return this.info.days || Math.max(Math.ceil(this.latest / 365), 1) * 365;
  }

  day(tick) {
    return this.days[tick];
  }

  landscape(tick) {
    return this.landscapes.get(this.days[tick].landscape);
  }

  // addLandscape numbers the flowers as Day.food does: patch.first is the number of its first flower.
  addLandscape(landscape) {
    let first = 0;
    for (const patch of landscape.patches) {
      patch.first = first;
      first += patch.flowers.length;
    }
    this.landscapes.set(landscape.number, landscape);
  }

  // food returns what is left on every patch at the end of the day: a Map from the number of the flower to
  // {nectar, pollen} for the flowers in flower.
  food(tick) {
    const day = this.days[tick];
    day.foodByFlower ??= new Map(day.food.map(([flower, nectar, pollen]) => [flower, { nectar, pollen }]));
    return day.foodByFlower;
  }

  // inFlower returns the number of flower species in flower on every patch.
  inFlower(tick) {
    const day = this.days[tick];
    if (!day.inFlower) {
      const food = this.food(tick);
      day.inFlower = this.landscape(tick).patches.map(
        (patch) => patch.flowers.filter((_, i) => food.has(patch.first + i)).length,
      );
    }
    return day.inFlower;
  }

  // life returns the days of a colony that are kept: {from, colonies} with one colony per day from the tick from on,
  // died, the first tick without the colony or 0, and cuckoo, the first tick with a cuckoo bumblebee queen or 0.
  life(id) {
    const from = Math.max(this.founded.get(id).founded, this.first);
    const colonies = [];
    let cuckoo = 0;
    for (let tick = from; tick <= this.latest; tick++) {
      const colony = this.days[tick].byId.get(id);
      if (!colony) {
        return { from, colonies, cuckoo, died: tick };
      }
      colonies.push(colony);
      if (colony.cuckooQueen && !cuckoo) {
        cuckoo = tick;
      }
    }
    return { from, colonies, cuckoo, died: 0 };
  }

  // date writes a tick as a date, with the year if the run has more than one.
  date(tick) {
    return this.length > 365 && tick > 0 ? `${date(tick)}, year ${year(tick)}` : date(tick);
  }

  // colour is the CSS colour of a bee species. The species that found colonies have colours in the order of their
  // names.
  colour(species) {
    const index = this.info.species.filter((s) => !s.cuckoo).findIndex((s) => s.name === species);
    return index >= 0 && index < 6 ? `var(--species-${index + 1})` : "var(--soft)";
  }
}
