// The scene "A year": the life of one queen and her colony, one process after the other. The story is made up. Its dates
// follow the rules of the model for B. terrestris: the development of the brood, the switch point, the queen production
// and the competition point.

import { date, daysPerYear, html, monthStarts, months } from "../format.js";
import { ease, fraction, mix } from "./random.js";
import { ages, batch, colours, Scenery } from "./scenery.js";
import { Story } from "./story.js";

// days of the year
const emergence = 98;
const searches = [100, 101, 102, 103, 104]; // days of search, on the last one she finds a nest site
const foundation = 105;
const firstWorkers = foundation + ages.worker.adult;
const badgerDay = 137;
const switchPoint = 139;
const competitionPoint = 148; // 15.5 + 0.7 * 5 days after the first workers: the queen eggs start 5 days after these
const badgerStep = 136;
const leaving = 168; // of the young queens
const colonyEnd = 170; // the brood is gone
const faded = 240; // nothing is left of the nest
const seasonEnd = 305; // seasonStop

const casteAge = ages.queen.larva + 3; // when a female larva becomes a worker or a queen [d], queenDeterminationAge
const queenEggs = 5; // days before the switch point, queenEggsBeforeSwitchPoint
const maleLife = 30; // [d], maxLifespanMales

// The batches of eggs {laid, caste, hatches, stop, first}: stop is the day when they emerge or die, first the number of
// their first bee.
const batches = [
  ["worker", [105, 106, 108, 111, 114, 117, 120, 123, 126, 129, 131, 133]],
  ["queen", [135]],
  ["male", [139, 140, 141, 142, 143, 144, 145, 147, 149, 151, 153]],
].flatMap(([caste, days]) => days.map((laid, i) => {
  const hatches = laid + ages[caste].larva <= competitionPoint;
  const stop = hatches ? laid + ages[caste].adult : Math.max(laid, competitionPoint) + 1;
  return { laid, caste, hatches, stop, first: i * batch };
}));

// The queens that hibernate at the start, from the lightest to the heaviest: the day on which they emerge or die, and how
// many days they then search a nest site. our is the queen of the story, neighbour founds a colony, the others die.
const our = 10;
const neighbour = 7;
const sleepers = [
  { day: 60 }, { day: 78 }, { day: 88 }, { day: 69 }, { day: 72, search: 4 }, { day: 94 },
  { day: 66 }, { day: 64, search: 5 }, { day: 84, search: 5 }, { day: 80 }, { day: emergence, search: 7 }, { day: 91, search: 11 },
].map((queen, i, all) => ({ ...queen, weight: i / (all.length - 1) }));
const neighbourFoundation = sleepers[neighbour].day + sleepers[neighbour].search;

const survival = (weight) => 0.64 / (1 + Math.exp(-22 * (weight - 0.32))); // winterMortalityProb

// The flower patches: the place (part of the width) and the days in flower, for the plants willow, hawthorn and bramble in
// the hedgerow, buttercup in the grassland, bluebell and bramble in the woodland (_SYSTEM_Flowerspecies.csv). A nest site
// is always a flower patch: our queen nests in the hedgerow, the neighbours in the woodland.
const patches = [
  { habitat: "Hedgerow", x: 0.3, from: 59, to: 272 },
  { habitat: "Grassland", x: 0.55, from: 120, to: 303 },
  { habitat: "Woodland", x: 0.9, from: 90, to: 272 },
];
const [ourPatch, , neighbourPatch] = patches;

const steps = [
  {
    title: "Hibernation", from: 1, to: 55, seconds: 10, show: 0.5, procedure: "",
    text: "It is winter. The only living bumblebees are queens. They sleep in the soil.",
    facts: [["Chance to survive the winter", "0 % for a light queen, up to 64 % for a heavy one"]],
  },
  {
    title: "Emergence", from: 55, to: 99.5, seconds: 14, show: 0.97, procedure: "EmergenceNewQueensProc",
    text: "Each queen emerges on a day of her own. On this day the model decides whether she has survived the winter.",
    facts: [["Day of emergence", "1 April ± 28 days"]],
  },
  {
    title: "Nest search", from: 99.5, to: foundation, seconds: 14, show: 0.9, procedure: "NestSitesSearchingProc",
    text: "Day after day a queen searches a flower patch for her nest, until she finds one or dies. From here on we follow one queen.",
    facts: [["She finds a nest site", "20 % per day"], ["If not, she dies", "up to 19 % per day"],
      ["Nest sites", "flower patches of woodland, grassland, hedgerow and scrub, large patches more often"]],
  },
  {
    title: "Foundation", from: foundation, to: firstWorkers, seconds: 18, show: 0.7, procedure: "CreateColoniesProc",
    text: "The queen is alone. She lays eggs, warms the brood and collects food. Follow the brood from left to right: egg, larva, pupa.",
    facts: [["One circle", `${batch} eggs, laid together`], ["From the egg to the bee", "at least 24 days"]],
  },
  {
    title: "First workers", name: "Workers", from: firstWorkers, to: badgerStep, seconds: 22, show: 0.75,
    procedure: "ActivityProc, DevelopmentProc",
    text: "The first 12 workers emerge. They help the queen, so she has more time to lay eggs. Follow the worker with the ring: she collects food, warms the brood or rests. After each task she chooses again.",
    facts: [["How she chooses", "by what the colony needs, many times per day, see “A day”"],
      ["Food", "nectar and pollen from the flower patches"],
      ["Flower patches here", "a hedgerow, a grassland and a woodland, each with plants and a season of its own"], ["Foraging range", "758 m around the nest"]],
  },
  {
    title: "Badgers", name: "Badger", from: badgerStep, to: switchPoint, seconds: 10, show: 0.6, procedure: "BadgersOnTheProwlProc",
    text: "A badger can dig up a nest. Then the whole colony dies. This time it finds the neighbours.",
    facts: [["Chance for each nest", "1.9 % per day"], ["Range of a badger", "735 m"]],
  },
  {
    title: "Switch point", name: "Switch", from: switchPoint, to: 142, seconds: 14, show: 0.8, procedure: "UpdateColoniesProc, EgglayingProc",
    text: "Up to now the queen has fertilised her eggs. They become females. From today on she does not, and unfertilised eggs become males.",
    facts: [["When", "there are workers, and fewer than 3 larvae for each of them"], ["Then the chance is", "13 % per day"]],
  },
  {
    title: "Worker or queen?", name: "Queens", from: 142, to: 146, seconds: 16, show: 0.75, procedure: "QueenProductionDateProc, DevelopmentProc",
    text: "This is decided when a female larva is 3 days old. Eggs laid shortly before the switch point (pink area) become young queens, earlier ones workers. Queens develop more slowly, so they have a row of their own.",
    facts: [["Shortly before", `up to ${queenEggs} days`],
      ["Egg, for all", "5 days"], ["Larva", "8 days, young queens 12"], ["Pupa", "11 days, young queens 15"]],
  },
  {
    title: "Competition point", name: "Competition", from: 146, to: 161, seconds: 14, show: 0.17,
    procedure: "CompetitionPointDateREP, MortalityBroodProc",
    text: "Queen and workers now compete for the last eggs. In the model this means: all eggs die. Larvae and pupae still develop.",
    facts: [["When", "12 to 45 days after the first workers"], ["What sets the day", "the first eggs that become young queens"]],
  },
  {
    title: "Males and young queens", name: "New bees", from: 161, to: leaving, seconds: 14, show: 0.95, procedure: "DevelopmentProc",
    text: "First the males emerge, then the young queens.",
    facts: [["From the egg to the male", "at least 24 days, as for a worker"], ["From the egg to the young queen", "at least 32 days"]],
  },
  {
    title: "Young queens leave", name: "Mating", from: leaving, to: colonyEnd, seconds: 20, show: 0.42, procedure: "QueensLeavingNestProc",
    text: "The young queens leave the nest, mate with a male and go into the soil.",
    facts: [["When", "in the evening of the day after they emerge"]],
  },
  {
    title: "End of the colony", name: "End", from: colonyEnd, to: 205, seconds: 10, show: 0.08, procedure: "UpdateColoniesProc",
    text: "No brood is left. So the old queen and the workers die. The males live a little longer.",
    facts: [["Who dies", "workers and queens older than 10 days"], ["A male lives", "up to 30 days"]],
  },
  {
    title: "Back to winter", name: "Winter", from: 205, to: daysPerYear + 1, seconds: 10, show: 0.75, procedure: "UpdateSeasonalEventsProc",
    text: "Only the young queens are left, asleep in the soil. Next spring the cycle starts again with them.",
    facts: [["End of the season", "1 November. Every bee that does not hibernate dies"]],
  },
];

// aliveOf returns how many bees of a batch live on a day as adults. The workers die little by little.
function aliveOf({ caste, hatches, stop }, day) {
  const age = day - stop;
  if (!hatches || age < 0) {
    return 0;
  }
  return caste === "worker" ? Math.round(batch * Math.max(1 - age / 60, 0)) : age < maleLife ? batch : 0;
}

const adultsOn = (day, caste) => batches.reduce((sum, b) => sum + (b.caste === caste ? aliveOf(b, day) : 0), 0);
const adults = Array.from({ length: daysPerYear + 1 }, (_, day) => ({
  workers: day < colonyEnd ? adultsOn(day, "worker") : 0, males: adultsOn(day, "male"),
}));
const most = Math.max(...adults.map(({ workers, males }) => workers + males));

// taskOf returns what the worker i does in a turn. The tasks are made up, in the model she chooses by what the colony needs.
function taskOf(i, turn) {
  const x = fraction(i * 0.618034 + turn * 0.4569);
  return x < 0.35 ? "food" : x < 0.8 ? "warm" : "rest";
}

const followed = 0; // the worker to follow in the step "First workers"
const doing = { food: "collects food", warm: "warms the brood", rest: "rests", new: "has just emerged" };

// between goes from 0 to 1 while the day does from from to to.
const between = (day, from, to) => ease((day - from) / (to - from));

export class Year extends Story {
  // pen draws the picture, plan the calendar.
  constructor(pen, plan) {
    super(steps);
    this.scenery = new Scenery(pen);
    this.plan = plan;
    this.about = ["A meadow, the soil below it and the nest of a colony", "Calendar with the life of the queen and her colony"];
  }

  label() {
    return date(Math.floor(this.time));
  }

  legend() {
    return html`<span><i class="dot" style="background:${colours.queen}"></i>queen</span>
      <span><i class="dot" style="background:${colours.worker}"></i>worker</span>
      <span><i class="dot" style="background:${colours.male}"></i>male</span>
      <span><i class="dot" style="background:var(--flower)"></i>flower patch</span>`;
  }

  card() {
    return html``;
  }

  draw() {
    const { scenery: s, time } = this;
    this.drawCalendar();
    if (!s.start({ ground: 0.3, left: 0.03, right: 0.86, below: 74, hole: ourPatch.x, rows: 2, days: ages.queen.adult })) {
      return;
    }
    for (const patch of patches) {
      const { from, to } = patch;
      s.patch(patch, between(time, from, from + 8) * (1 - between(time, to, to + 12)));
    }
    this.drawSleepers();
    this.drawNeighbour();
    if (time >= foundation - 0.2 && time < faded) {
      this.drawNest();
    }
    if (time >= leaving - 1) {
      this.drawYoungQueens();
    }
    this.drawOthers();
    if (time >= emergence && time < foundation) {
      this.drawSearch();
    }
    if (time >= seasonEnd) {
      s.label("1 November: end of the season", s.width / 2, s.ground * 0.45, { size: 20, weight: 600 });
    }
  }

  // bed returns where the queen i hibernates: the heavier, the more to the right.
  bed(i) {
    const { width, height } = this.scenery;
    return { x: width * mix(0.05, 0.95, i / (sleepers.length - 1)), y: height - 36 };
  }

  // sizeOf returns the size of a queen of the weight in the picture.
  sizeOf(weight) {
    return mix(8, 15, weight) * (this.scenery.small ? 0.7 : 1);
  }

  drawSleepers() {
    const { scenery: s, time } = this;
    if (time > emergence + 2) {
      return;
    }
    sleepers.forEach(({ day, search, weight }, i) => {
      const { x, y } = this.bed(i);
      const size = this.sizeOf(weight);
      if (time < day || !search) {
        s.pen.fillCircle(x, y, size + 5, "var(--chamber)", 0.8);
        s.bee(x, y, size, "queen", time < day ? 1 : 0.3);
      }
      if (time >= day && !search) {
        s.cross(x, y);
      }
      // the bar of her chance to survive
      const chance = survival(weight);
      const bottom = s.height - 74;
      const top = bottom - chance * (bottom - s.ground - 70);
      const half = s.width * 0.028;
      s.pen.ctx.globalAlpha = time < day || search ? 1 : 0.35;
      s.pen.ctx.fillStyle = s.pen.colour("var(--chamber)");
      s.pen.ctx.fillRect(x - half, top, 2 * half, bottom - top + 2);
      s.pen.ctx.globalAlpha = 1;
      s.label(`${Math.round(100 * chance)} %`, x, top - 13, { size: 15, weight: 600 });
    });
    s.label("Chance of each queen to survive the winter", s.width / 2, s.ground + 30, { size: 18, weight: 600 });
    s.label("light queen", this.bed(0).x - (s.small ? 14 : 26), s.height - 11, { align: "left" });
    s.label("heavy queen", this.bed(sleepers.length - 1).x + (s.small ? 14 : 26), s.height - 11, { align: "right" });
    if (time > 95) {
      const survivors = sleepers.filter((q) => q.search).length;
      s.label(`${survivors} of ${sleepers.length} queens have survived the winter`, s.width / 2, s.ground * 0.25, { size: 20, weight: 600 });
    }
  }

  // drawOthers draws the search of the other queens.
  drawOthers() {
    const { scenery: s, time, position } = this;
    sleepers.forEach(({ day, weight, search }, i) => {
      const end = day + search;
      if (!search || i === our || time < day || time > end + 4) {
        return;
      }
      const bed = this.bed(i);
      const x = bed.x + 0.1 * s.width * Math.sin(position * 0.7 + i) * between(time, day + 1.5, day + 3);
      const y = s.ground * (0.62 + 0.1 * Math.sin(position * 1.3 + 2 * i));
      const up = between(time, day, day + 2);
      const at = { x: mix(bed.x, x, up), y: mix(bed.y, y, up) };
      if (i === neighbour) {
        const down = between(time, end - 2, end);
        at.x = mix(at.x, this.neighbourNest.x, down);
        at.y = mix(at.y, s.ground + 60, down);
      }
      if (time < end) {
        s.bee(at.x, at.y, this.sizeOf(weight), "queen");
      } else if (i !== neighbour) {
        const alpha = 1 - (time - end) / 4;
        at.x = Math.min(at.x, s.width * 0.72); // between the grassland and the woodland
        s.cross(at.x, at.y, alpha);
        s.label("died in the search", at.x, at.y + 22, { size: 14, alpha });
      }
    });
  }

  // drawSearch draws the days of search of our queen, each at another place. On the last day she finds her flower patch.
  drawSearch() {
    const { scenery: s, time, position } = this;
    const spots = [0.76, 0.68, 0.43, 0.7, ourPatch.x].map((x) => ({ x: x * s.width, y: s.ground - 14 }));
    const size = this.sizeOf(1);
    const bed = this.bed(our);
    const air = { x: bed.x, y: s.ground * 0.6 };
    const day = searches.findLastIndex((d) => d <= time); // -1 before the first one
    const up = between(time, emergence, emergence + 1.2);
    let at = { x: air.x, y: mix(bed.y, air.y, up) };
    if (day >= 0) {
      const from = day === 0 ? air : spots[day - 1];
      const t = between(time, searches[day], searches[day] + 0.5);
      at = { x: mix(from.x, spots[day].x, t), y: mix(from.y, spots[day].y, t) - 55 * Math.sin(Math.PI * t) };
      const decided = time > searches[day] + 0.5;
      const found = day === searches.length - 1;
      if (decided) {
        at.x += found ? 0 : 8 * Math.sin(position * 5);
        s.label(found ? `nest site found: ${ourPatch.habitat.toLowerCase()}` : "no nest site", at.x, at.y - 32, { size: 16, weight: 600 });
      }
      this.drawSearchDays(day, decided);
    }
    s.pen.ring(at.x, at.y, size + 8, 2.5, colours.queen);
    s.bee(at.x, at.y, size, "queen");
    if (time < searches[0] + 0.5) {
      s.label("our queen", at.x - size - 14, at.y, { align: "right", size: 16, weight: 600, colour: colours.queen });
    }
  }

  // drawSearchDays draws a box for every day of search.
  drawSearchDays(day, decided) {
    const { scenery: s } = this;
    const { ctx } = s.pen;
    const box = s.small ? 44 : 74;
    searches.forEach((_, i) => {
      const x = s.width / 2 + (i + 0.5 - searches.length / 2) * box;
      const alpha = i <= day ? 1 : 0.45;
      ctx.globalAlpha = alpha;
      ctx.fillStyle = s.pen.colour("var(--surface)");
      ctx.beginPath();
      ctx.roundRect(x - box / 2 + 3, 12, box - 6, 46, 6);
      ctx.fill();
      ctx.globalAlpha = 1;
      s.label(`${s.small ? "" : "Day "}${i + 1}`, x, 24, { size: 13, alpha });
      if (i > day || (i === day && !decided)) {
        return;
      }
      if (i < searches.length - 1) {
        s.cross(x, 44, 1, 5);
      } else {
        s.pen.line(x - 8, 43, x - 2, 49, 3.5, "var(--series-3)");
        s.pen.line(x - 3, 49, x + 8, 37, 3.5, "var(--series-3)");
      }
    });
  }

  // neighbourNest returns the nest of the neighbours below their flower patch: x is the way to the surface, middle the
  // middle of the nest.
  get neighbourNest() {
    const { width, ground } = this.scenery;
    const [left, right] = [width * 0.875, width * 0.98];
    return { x: width * neighbourPatch.x, middle: (left + right) / 2, left, right, top: ground + 24, bottom: ground + 108 };
  }

  // drawNeighbour draws the nest of another colony and the badger that digs it up.
  drawNeighbour() {
    const { scenery: s, time, position } = this;
    const nest = this.neighbourNest;
    const alpha = between(time, neighbourFoundation, neighbourFoundation + 2) * (1 - between(time, competitionPoint, 156));
    if (alpha === 0) {
      return;
    }
    const dead = time >= badgerDay + 0.6;
    s.chamber(nest, nest.x, alpha);
    s.pen.nest(nest.middle, nest.bottom - 28, s.small ? 9 : 15, dead ? "var(--soft)" : "var(--wax)", alpha);
    for (let i = 0; !dead && time > neighbourFoundation + ages.worker.adult && i < 7; i++) {
      const x = nest.middle + (nest.right - nest.middle - 10) * Math.sin(i * 2.4 + position * 0.4);
      s.bee(x, nest.top + 14 + (i % 4) * 9, s.small ? 3 : 5, "worker", alpha);
    }
    if (dead) {
      s.cross(nest.middle, nest.bottom - 34, alpha, s.small ? 9 : 16);
    }
    if (this.index >= 2) {
      s.label(dead ? "dug up" : "neighbours", s.small ? s.width - 4 : nest.middle, nest.bottom + 13,
        { align: s.small ? "right" : "center", size: 14, weight: 600, alpha });
    }
    if (time >= badgerStep && time < switchPoint) {
      const way = time < badgerDay ? between(time, badgerStep, badgerDay - 0.1) : 1 - between(time, 138.2, switchPoint);
      const digs = time > badgerDay - 0.1 && time < badgerDay + 0.8;
      s.badger(mix(s.width + 30, nest.x, way), s.ground + (digs ? 6 + 6 * Math.sin(position * 9) : 0));
    }
  }

  drawNest() {
    const { scenery: s, time } = this;
    const alpha = between(time, foundation - 0.2, foundation) * (1 - between(time, 205, faded));
    s.chamber(s.nest, s.hole.x, alpha);
    s.broodRow({ alpha });
    if (time >= 142) {
      const shown = alpha * between(time, 142, 142.5);
      s.broodRow({ row: 1, caste: "queen", alpha: shown });
      const { top, bottom } = s.rowAt(1);
      s.label(s.small ? "queens" : "Young queens:", s.ageTo(ages.queen.larva - 0.8), (top + bottom) / 2,
        { align: "right", weight: 600, alpha: shown, colour: colours.queen });
    }
    this.drawSwitch();
    for (const b of batches) {
      if (time >= b.laid && time < b.stop) {
        this.drawBatch(b);
      }
    }
    this.drawAdults(alpha);
    this.drawQueen(alpha * (1 - between(time, colonyEnd, colonyEnd + 6)));
    s.label(time < colonyEnd ? "Nest of our queen" : time < 198 ? "No brood is left" : "The nest is empty",
      s.nest.left + (s.small ? 8 : 20), s.nest.top + (s.small ? 12 : 18), { align: "left", size: 17, weight: 600, alpha });
  }

  // drawSwitch marks in the row of brood which eggs were laid before and after the switch point.
  drawSwitch() {
    const { scenery: s, time } = this;
    const { ctx } = s.pen;
    if (time < switchPoint || time >= 146) {
      return;
    }
    const { top, bottom } = s.rowAt(0);
    const x = s.ageTo(time - switchPoint + 0.3);
    if (time >= 142) {
      ctx.fillStyle = s.pen.colour(colours.queen);
      ctx.globalAlpha = 0.35;
      ctx.fillRect(x, top, s.ageTo(queenEggs) - s.ageTo(0), bottom - top);
      ctx.globalAlpha = 1;
    } else {
      s.label("laid before: females", x + 10, bottom + 16, { align: "left", size: 16, weight: 600, colour: colours.worker });
      s.label("laid since: males", s.brood.left, bottom + 40, { align: "left", size: 16, weight: 600, colour: colours.male });
      s.pen.line(x, bottom, x, bottom + 26, 3, "var(--ink)");
    }
    s.pen.line(x, top - 3, x, bottom + 3, 3, "var(--ink)");
    s.label("switch point", x + (s.small ? 4 : 8), top - 34, { align: "left", size: 16, weight: 600 });
  }

  // drawBatch draws a batch of brood. The larvae of the young queens go to their own row when their caste is decided.
  drawBatch({ laid, caste, hatches }) {
    const { scenery: s, time } = this;
    const dying = !hatches && time > competitionPoint;
    const age = time - laid;
    const decided = caste === "queen" ? between(age, casteAge, casteAge + 0.6) : 0;
    const { x, y } = s.cell({ age, caste, shown: caste === "queen" && age < casteAge ? "worker" : caste, row: decided }, dying ? 0.45 : 1);
    if (dying) {
      s.cross(x, y);
      if (time < 157) {
        s.label("all eggs die", s.brood.left, s.rowAt(0).bottom + 14, { align: "left", size: 16, weight: 600, colour: "var(--error)" });
      }
    }
  }

  // turnOf returns the turn of the worker i of the batch at a position: its number, the task and the part that is over.
  // The turns are much longer than in the model, so that one can follow them.
  turnOf(i, batch, position) {
    const seconds = mix(4.5, 6, fraction(i * 0.618034));
    const first = this.positionAt(batch.stop + 0.7) + 3 * fraction(i * 0.754878);
    const turns = (position - first) / seconds;
    if (turns < 0) {
      return { number: -1, task: "new", part: 0 };
    }
    const number = Math.floor(turns);
    const noBrood = first + number * seconds > this.positionAt(leaving - 1);
    const task = taskOf(i, number);
    return { number, task: noBrood && task === "warm" ? "rest" : task, part: turns - number };
  }

  // seat returns the place in the nest where the worker i does the task, after a trip the place where she rests.
  seat(i, task) {
    const { scenery: s } = this;
    if (task !== "warm") {
      return s.spot(i, 0.3, 0.62);
    }
    const row = s.rowAt(0); // at the edges of the row
    return { x: s.ageTo(((i * 0.618034) % 1) * (ages.worker.adult - 1)), y: i % 2 === 0 ? row.bottom - 1 : row.top + 3 };
  }

  // placeOf returns where the worker i is in her turn. She starts where her last turn ended.
  placeOf(i, { number, task, part }, flower) {
    const { scenery: s } = this;
    const from = this.seat(i, number > 0 ? taskOf(i, number - 1) : "rest");
    const to = this.seat(i, task);
    if (task === "food") {
      return part < 0.4 ? s.flight(from, flower, part / 0.4) : s.flight(to, flower, Math.min((1 - part) / 0.4, 1));
    }
    const way = ease(part / 0.18);
    return { x: mix(from.x, to.x, way), y: mix(from.y, to.y, way) };
  }

  // drawAdults draws the workers with what they do, and the males. They come out of their cells in the rows of brood.
  drawAdults(alpha) {
    const { scenery: s, time, position } = this;
    const size = s.small ? 3.5 : 6;
    const living = alpha * (1 - between(time, colonyEnd, colonyEnd + 6));
    const open = patches.filter((p) => time >= p.from + 4 && time < p.to);
    const patchOf = (i, turn) => open[(i + turn.number) % open.length];
    const counted = Math.floor(position / 2) * 2; // the numbers change every 2 s, so that one can read them
    const numbers = { warm: 0, rest: 0, male: 0 };
    const collecting = new Map(patches.map((patch) => [patch, 0]));
    const row = s.rowAt(0);
    let follow = null;
    for (const b of batches) {
      const alive = b.caste === "queen" ? 0 : aliveOf(b, Math.floor(Math.min(time, b.caste === "worker" ? colonyEnd : Infinity)));
      for (let i = b.first; i < b.first + alive; i++) {
        const worker = b.caste === "worker";
        const turn = worker ? this.turnOf(i, b, position) : null;
        let at = s.spot(i, 0.68, 0.98);
        if (worker) {
          const then = this.turnOf(i, b, counted);
          if (then.task === "food") {
            const patch = patchOf(i, then);
            collecting.set(patch, collecting.get(patch) + 1);
          } else {
            numbers[then.task === "warm" ? "warm" : "rest"]++;
          }
          at = this.placeOf(i, turn, turn.task === "food" ? s.head(patchOf(i, turn), (i * 2) % 5) : null);
        } else {
          numbers.male++;
        }
        const out = between(time, b.stop, b.stop + 0.7);
        const x = mix(s.ageTo(ages[b.caste].adult), at.x, out) + 2 * Math.sin(position * 2 + i);
        const y = mix((row.top + row.bottom) / 2, at.y, out);
        if (worker && i === followed && time < badgerStep) {
          follow = { x, y, turn };
          continue; // drawn last, above the others
        }
        s.bee(x, y, size, b.caste, worker ? living : alpha);
        if (turn?.task === "food" && turn.part > 0.5) {
          s.load(x, y, size, "var(--flower)", living);
        }
      }
    }
    const note = (number, text, x, y, options) => {
      if (number > 0) {
        s.label(`${number} ${text}`, x, y, { size: 16, weight: 600, ...options });
      }
    };
    const top = s.nest.top + (s.small ? 12 : 18);
    if (time < colonyEnd) {
      patches.forEach((patch) => {
        const number = collecting.get(patch);
        const shown = alpha * between(time, patch.from, patch.from + 8) * (1 - between(time, leaving - 0.5, leaving));
        if (s.small) { // there is room for one line
          s.patchLabel(patch.x, "", number > 0 ? `${patch.habitat}: ${number}` : patch.habitat, shown);
          return;
        }
        const who = number === 1 ? "1 worker collects food" : `${number} workers collect food`;
        s.patchLabel(patch.x, `Flower patch: ${patch.habitat.toLowerCase()}`, number > 0 ? who : "", shown);
      });
      note(numbers.rest, s.small ? "rest" : "workers rest", mix(s.nest.left, s.nest.right, 0.46), top, {});
      const x = s.ageTo(ages.worker.adult) + (s.small ? 2 : 14);
      note(numbers.warm, "workers", x, (row.top + row.bottom) / 2 - 10, { align: "left" });
      if (numbers.warm > 0) {
        s.label("warm the brood", x, (row.top + row.bottom) / 2 + 10, { align: "left", size: 16, weight: 600 });
      }
    }
    note(numbers.male, "males", mix(s.nest.left, s.nest.right, 0.83), top, { alpha });
    if (follow) {
      this.drawFollowed(follow);
    }
  }

  // drawFollowed draws the worker to follow with a ring and what she does.
  drawFollowed({ x, y, turn: { number, task, part } }) {
    const { scenery: s } = this;
    const size = s.small ? 6 : 10;
    s.pen.ring(x, y, size + 6, 2.5, "var(--ink)");
    s.bee(x, y, size, "worker");
    if (task === "food" && part > 0.5) {
      s.load(x, y, size, "var(--flower)");
    }
    s.label(number > 0 && part < 0.18 ? "chooses again" : doing[task], x - size, y + size + 17, { align: "left", size: 16, weight: 600 });
  }

  // drawQueen draws our queen in the nest. Until the first workers emerge, she does everything herself.
  drawQueen(alpha) {
    const { scenery: s, time, position } = this;
    const home = { x: s.ageTo(1.2), y: s.brood.top - (s.small ? 16 : 36) };
    let at = home;
    let text = time < switchPoint ? "lays eggs" : time < competitionPoint ? "lays male eggs" : "";
    if (time < firstWorkers) {
      const t = (position % 6) / 6;
      if (t < 0.5) {
        text = t < 0.2 ? "lays eggs" : "warms the brood";
        at = { x: mix(home.x, s.ageTo(9), between(t, 0.2, 0.27) - between(t, 0.43, 0.5)), y: home.y };
      } else {
        text = "collects food";
        const way = (t - 0.5) / 0.5;
        at = s.flight(home, s.head(patches[0], 3), way < 0.35 ? way / 0.35 : way < 0.65 ? 1 : (1 - way) / 0.35);
      }
    }
    if (alpha > 0) {
      const size = this.sizeOf(0.9);
      s.pen.ring(at.x, at.y, size + 7, 2.5, colours.queen, alpha);
      s.bee(at.x, at.y, size, "queen", alpha);
      s.label(`our queen ${text}`.trim(), at.x + size + 13, at.y,
        { align: "left", size: 15, weight: 600, alpha, colour: colours.queen });
    }
  }

  // drawYoungQueens draws the way of the young queens: out of their cell, out of the nest, mating in the air, beside the
  // nest into the soil and to their beds.
  drawYoungQueens() {
    const { scenery: s, time, position } = this;
    const row = s.rowAt(1);
    const cell = { x: s.ageTo(ages.queen.adult), y: (row.top + row.bottom) / 2 };
    const shaft = s.width * 0.93;
    const along = (from, to, t) => ({ x: mix(from.x, to.x, t), y: mix(from.y, to.y, t) });
    let inside = 0;
    for (let i = 0; i < batch; i++) {
      const size = this.sizeOf(i / (batch - 1));
      const seat = { x: mix(s.nest.left, s.nest.right, 0.3 + (0.66 * (i + 0.5)) / batch), y: s.brood.top - (s.small ? 12 : 22) };
      const air = { x: s.width * mix(0.2, 0.9, i / (batch - 1)), y: s.ground * (i % 2 === 0 ? 0.38 : 0.6) };
      const bed = this.bed(i);
      const start = leaving + 0.07 * (batch - 1 - i); // the heaviest one first, so that none passes another one in the soil
      const t = (time - start) / 1.15;
      let at = bed;
      if (t < 0) {
        at = along(cell, seat, between(time, leaving - 1, leaving - 0.4));
        inside++;
      } else if (t < 0.4) {
        at = s.flight(seat, air, t / 0.4);
      } else if (t < 0.62) {
        at = air;
        s.bee(air.x + size * 2.2, air.y + 3 * Math.sin(position * 6), s.small ? 5 : 8, "male");
      } else if (t < 0.76) {
        at = along(air, { x: shaft, y: s.ground }, ease((t - 0.62) / 0.14));
      } else if (t < 0.86) {
        at = along({ x: shaft, y: s.ground }, { x: shaft, y: bed.y }, (t - 0.76) / 0.1);
      } else if (t < 1) {
        at = along({ x: shaft, y: bed.y }, bed, ease((t - 0.86) / 0.14));
      } else {
        s.pen.fillCircle(bed.x, bed.y, size + 5, "var(--chamber)", 0.8);
      }
      s.bee(at.x, at.y, size, "queen");
    }
    if (time < leaving) {
      s.label(`${inside} young queens`, s.nest.right - 16, s.brood.top - (s.small ? 28 : 46), { align: "right", size: 16, weight: 600, colour: colours.queen });
    } else if (time < colonyEnd) {
      s.label("1. out of the nest   2. mating   3. into the soil", s.width / 2, 20, { size: 18, weight: 600 });
    } else {
      s.label("the queens of the next year", s.width / 2, s.height - 11, { size: 14, weight: 600 });
    }
  }

  // timeAt returns the time at x on the calendar.
  timeAt(x) {
    const { left, right } = this.calendar;
    return 1 + Math.min(Math.max((x - left) / (right - left), 0), 0.999) * daysPerYear;
  }

  // drawCalendar draws the number of bees in the colony and the life of the queens through the year.
  drawCalendar() {
    const { plan, time, step } = this;
    if (!plan.start("var(--surface)")) {
      return;
    }
    const { ctx } = plan;
    const { clientWidth: width, clientHeight: height } = plan.canvas;
    const wide = width > 600;
    const [left, right] = [wide ? 118 : 8, width - 12];
    const [floor, bar, bottom] = [height - 70, 18, height - 20];
    this.calendar = { left, right };
    const toX = (day) => mix(left, right, (day - 1) / daysPerYear);
    const write = (text, x, y, { align = "left", colour = "var(--ink)" } = {}) => {
      ctx.textAlign = align;
      ctx.fillStyle = plan.colour(colour);
      ctx.fillText(text, x, y);
    };
    ctx.font = '14px "Source Sans 3", sans-serif';
    ctx.textBaseline = "middle";
    ctx.fillStyle = plan.colour("var(--yellow)");
    ctx.globalAlpha = 0.35;
    ctx.fillRect(toX(step.from), 0, toX(step.to) - toX(step.from), bottom);
    ctx.globalAlpha = 1;
    monthStarts.forEach((day, i) => {
      plan.line(toX(day), 4, toX(day), bottom, 1, "var(--rule)");
      if (wide || i % 2 === 0) {
        write(months[i], toX(day) + 4, height - 10, { colour: "var(--soft)" });
      }
    });

    const empty = colonyEnd + maleLife;
    for (const [value, colour] of [[(n) => n.workers + n.males, colours.male], [(n) => n.workers, colours.worker]]) {
      ctx.beginPath();
      ctx.moveTo(toX(foundation), floor);
      for (let day = foundation; day <= empty; day++) {
        ctx.lineTo(toX(day), floor - (value(adults[day]) / most) * (floor - 8));
      }
      ctx.lineTo(toX(empty), floor);
      ctx.fillStyle = plan.colour(colour);
      ctx.fill();
    }
    plan.line(left, floor, right, floor, 1, "var(--soft)");
    if (wide) {
      write("Bees in the nest", 10, floor - 10);
      write("workers", toX(firstWorkers) - 8, floor - 24, { align: "right" });
      write("males", toX(197) + 6, floor - 24);
    }

    [
      ["Our queen", [[1, emergence, "sleeps in the soil", 0.35], [emergence, foundation, "", 1], [foundation, colonyEnd, "in her nest", 0.65]]],
      ["Young queens", [[135, leaving, "brood", 0.35], [leaving, daysPerYear + 1, "sleep in the soil until spring", 0.35]]],
    ].forEach(([name, parts], i) => {
      const top = floor + 5 + i * (bar + 4);
      if (wide) {
        write(name, 10, top + bar / 2);
      }
      for (const [from, to, text, alpha] of parts) {
        const room = toX(to) - toX(from) - 1;
        ctx.fillStyle = plan.colour(colours.queen);
        ctx.globalAlpha = alpha;
        ctx.fillRect(toX(from) + 0.5, top, room, bar);
        ctx.globalAlpha = 1;
        if (ctx.measureText(text).width < room - 10) {
          write(text, toX(from) + 6, top + bar / 2 + 1);
        }
      }
    });

    // the days ahead are pale
    ctx.fillStyle = plan.colour("var(--surface)");
    ctx.globalAlpha = 0.6;
    ctx.fillRect(toX(time), 0, right - toX(time) + 2, bottom);
    ctx.globalAlpha = 1;
    plan.line(toX(time), 0, toX(time), bottom + 2, 2, "var(--ink)");
  }
}
