// The scene "A day": one day of one colony in early summer, one process after the other. The order of the bees, the choice
// of a task and the order of the processes follow the rules of the model. The stores and the length of the trips are made
// up. A worker stands for a group of 12 that emerged together.
//
// The model has no common clock: each bee has a clock of her own, and the time of the colony is the clock of the bee
// whose turn it is. So the clock of the scene jumps from one turn to the next, and only the bee whose turn it is moves.
// The time of the scene is the morning before 0, then the turns one after the other, each as long as its weight, so that
// a trip can be followed and a rest goes by quickly, then the evening.

import { html } from "../format.js";
import { ease, mix, randomOf } from "./random.js";
import { ages, batch, colours, Scenery } from "./scenery.js";
import { Story } from "./story.js";

const sunrise = 8; // [h], Constants.Activities.Sunrise
const sunset = 16; // [h], end of the foragingPeriod of the example farm
const dayEnd = 24;
const pause = 0.5; // [h]
const nursingTime = 0.8; // [h]

const warmthNeeded = 44; // turns of a worker
const warmthOfQueen = 0.3; // turns of a worker
const load = 0.052; // of a trip, part of the full store
const full = 0.995; // a store from here on is not a need

// the queen and the workers with the time when they wake up [h]
const bees = [
  { name: "Queen", queen: true, wakes: 0.2 },
  { name: "W1", wakes: 0.35 },
  { name: "W2", wakes: 0.05 },
  { name: "W3", wakes: 0.5 },
];
const brood = [1, 4, 6, 8, 10, 12, 14, 17, 19, 21, 23]; // ages of the batches in the morning [d]
const patches = [{ habitat: "Hedgerow", x: 0.3 }, { habitat: "Grassland", x: 0.52 }, { habitat: "Woodland", x: 0.76 }]; // x: part of the width

// The tasks in the order in which the model tests them, and who does them.
const tasks = [
  { id: "eggs", name: "Egg laying", colour: colours.queen, queen: true },
  { id: "care", name: "Brood care", colour: "var(--series-3)", queen: true, worker: true },
  { id: "pollen", name: "Pollen foraging", colour: "var(--pollen)", worker: true },
  { id: "nectar", name: "Nectar foraging", colour: "var(--nectar)", worker: true },
];
const rest = { id: "rest", name: "Rest", colour: "var(--closed)" };

const weightOf = { rest: 0.5, care: 1, eggs: 2, pollen: 3, nectar: 3 }; // how long a turn plays, relative to the others
const doneAt = { rest: 0, care: 0.3, eggs: 0.45, pollen: 0.95, nectar: 0.95 }; // the part of her turn at which a bee has done her task
const checking = 5 / 8; // the part of a turn in the step "Which task?" in which the bee checks the tasks

const does = (bee, task) => Boolean(bee.queen ? task.queen : task.worker);
const percent = (x) => `${Math.min(Math.round(100 * x), 100)} %`;

const clock = (hours) => {
  const minutes = Math.floor(hours * 60 + 1e-6);
  return `${String(Math.floor(minutes / 60)).padStart(2, "0")}:${String(minutes % 60).padStart(2, "0")}`;
};

// needsOf tells which tasks are needed at a time, as the stimuli of the model.
function needsOf({ warmth, pollen, nectar }, time) {
  const light = time >= sunrise && time <= sunset;
  return { eggs: true, care: warmth < warmthNeeded, pollen: light && pollen < full, nectar: light && nectar < full };
}

// simulateDay returns the turns {number, bee, task, start, stop, needs, patch, next, from, to} in the order of time and the
// states of the colony {warmth, pollen, nectar}: states[0] in the morning, states[n + 1] after the turn n. start and stop
// are the clock of the bee [h], next is the bee that acts after her, from and to the time of the scene.
function simulateDay() {
  const random = randomOf(1);
  const state = { warmth: 0, pollen: 0.86, nectar: 0.88 };
  const times = bees.map((bee) => bee.wakes);
  const turns = [];
  const states = [{ ...state }];
  for (;;) {
    const i = times.indexOf(Math.min(...times));
    const [bee, start] = [bees[i], times[i]];
    if (turns.length > 0) {
      turns.at(-1).next = bee;
    }
    if (start >= dayEnd) {
      return { turns, states };
    }
    const needs = needsOf(state, start);
    const task = tasks.findLast((t) => needs[t.id] && does(bee, t)) ?? rest;
    const from = turns.at(-1)?.to ?? 0;
    const turn = { number: turns.length, bee, task, start, needs, from, to: from + weightOf[task.id] };
    switch (task.id) {
      case "rest":
        times[i] += pause;
        break;
      case "care":
        state.warmth += bee.queen ? warmthOfQueen : 1;
        state.nectar -= 0.0003;
        times[i] += nursingTime;
        break;
      case "eggs":
        times[i] += dayEnd;
        break;
      default:
        turn.patch = turns.length % patches.length;
        times[i] += random.between(0.6, 1.1);
        state[task.id] += load;
    }
    turn.stop = times[i];
    turns.push(turn);
    states.push({ ...state });
  }
}

const { turns, states } = simulateDay();
const evening = turns.at(-1).to; // the time of the scene at which the day of the bees is over
const laying = turns.find((t) => t.task.id === "eggs");
const flying = turns.find((t) => t.start >= sunrise); // the first turn in which a bee can fly
const pollen = turns.find((t) => t.task.id === "pollen"); // the first trip for pollen, shown in the step "Foraging"

const steps = [
  {
    title: "Morning", from: -1, to: 0, seconds: 10, show: 0.6,
    procedure: "UpdateMorning_Proc, NeedNectarPollenLarvaeTodayProc",
    text: "A new day starts at 0:00. The flowers fill up again. The bees wake up, each at a time of her own.",
    facts: [["This colony", "a queen and three groups of 12 workers: W1, W2, W3"], ["A group", "acts like one bee"], ["They wake up", "0:00 to 0:30"]],
  },
  {
    title: "Whose turn is it?", name: "Next bee", from: 0, to: turns[8].from, seconds: 14, show: 0.5, procedure: "NextActiveBeeREP",
    text: "Every bee has a clock of her own: the dot in her row below. The bee whose clock is furthest behind acts next. She does her whole task at once, and her clock moves on. The clock of the colony jumps to the bee whose turn it is.",
    facts: [["Time of the colony", "the clock of the bee whose turn it is"]],
  },
  {
    title: "Which task?", name: "Choice", from: turns[8].from, to: turns[10].from, seconds: 16, show: 0.42, procedure: "ActivityProc",
    text: "The bee checks four tasks from top to bottom. The last one that is needed, and that she does at all, is her task.",
    facts: [],
  },
  {
    title: "Brood care", from: turns[10].from, to: flying.from, seconds: 12, show: 0.6, procedure: "BroodIncubationProc",
    text: "It is too early to fly. Queen and workers warm the brood, until it has got the warmth it needs today.",
    facts: [["One turn", "48 min"]],
  },
  {
    title: "Foraging", from: flying.from, to: laying.from, seconds: 24, show: (pollen.from + 0.5 * weightOf.pollen - flying.from) / (laying.from - flying.from),
    procedure: "ForagingProc",
    text: "Now the workers can fly. The stores are not full, so they collect nectar first and then pollen. After that they go back to the brood.",
    facts: [["Time to fly", "8:00 to 16:00"], ["Where to", "a flower patch she knows, or she searches a new one"], ["Risk", "the longer the trip, the more likely she dies"]],
  },
  {
    title: "Egg laying", from: laying.from, to: laying.to, seconds: 8, show: 0.55, procedure: "EgglayingProc",
    text: "The brood is warm enough. For the queen only egg laying is left. She lays 12 eggs, then her day is over.",
    facts: [["One turn", "24 hours"]],
  },
  {
    title: "Rest", from: laying.to, to: evening, seconds: 12, show: 0.5, procedure: "ActivityProc",
    text: "The brood is warm and the stores are full. No task is left for the workers. They rest, and check again every 30 min.",
    facts: [["One turn", "30 min"]],
  },
  {
    title: "Feeding", from: evening, to: evening + 1, seconds: 10, show: 0.6, procedure: "QueensLeavingNestProc, FeedLarvaeProc",
    text: "The day is over for all bees. The larvae eat pollen and nectar from the stores and grow.",
    facts: [["If a store is half full", "the larvae grow half as much as they can"], ["Before that", "young queens leave the nest. Here are none yet"]],
  },
  {
    title: "Development", from: evening + 1, to: evening + 2, seconds: 12, show: 0.85, procedure: "DevelopmentProc, MortalityBroodProc",
    text: "Every bee gets one day older. One batch of eggs hatches, one batch of larvae pupates, and 12 new workers emerge.",
    facts: [["Brood dies", "if it is too old for its stage, because it got too little food or warmth"]],
  },
  {
    title: "Badgers", name: "Badger", from: evening + 2, to: evening + 3, seconds: 9, show: 0.5, procedure: "BadgersOnTheProwlProc",
    text: "At last the badgers search for nests. Tonight no badger finds this one. Then the next day starts.",
    facts: [["Chance for each nest", "1.9 % per day"]],
  },
];

export class Day extends Story {
  // pen draws the picture, plan the clocks of the bees.
  constructor(pen, plan) {
    super(steps);
    this.scenery = new Scenery(pen);
    this.plan = plan;
    this.about = ["A meadow, the soil below it and the nest of a colony", "Tasks and clock of every bee through the day"];
  }

  label() {
    return this.time < evening ? clock(this.hour) : "Evening";
  }

  legend() {
    return html`<span><i class="dot" style="background:${colours.queen}"></i>queen</span>
      <span><i class="dot" style="background:${colours.worker}"></i>12 workers</span>
      <span><i class="dot" style="background:var(--flower)"></i>flower patch</span>`;
  }

  // latest is the number of the latest turn that has started: -1 in the morning, the last turn in the evening.
  get latest() {
    const { time } = this;
    return time >= evening ? turns.length - 1 : turns.findLastIndex((t) => t.from <= time);
  }

  // turn is the latest turn of all bees, null in the morning.
  get turn() {
    return turns[this.latest] ?? null;
  }

  // part is how far the bee of the latest turn is with her task, 0 to 1. In the step "Which task?" she checks the tasks
  // first, and then does it.
  get part() {
    const { turn, time } = this;
    if (!turn) {
      return 0;
    }
    const at = Math.min((time - turn.from) / (turn.to - turn.from), 1);
    return this.step.title === "Which task?" ? Math.max((at - checking) / (1 - checking), 0) : at;
  }

  // done tells whether the bee of the turn has done her task, and her clock has moved on.
  done(turn) {
    const { latest } = this;
    return turn.number < latest || (turn.number === latest && this.part >= doneAt[turn.task.id]);
  }

  // hour is the clock of the colony [h]: the clock of the bee whose turn it is. In the evening it runs on through the night.
  get hour() {
    const { time, turn } = this;
    return time >= evening ? dayEnd + time - evening : turn?.start ?? 0;
  }

  // state is the colony now: after the latest turn when its bee has done her task.
  get state() {
    const { turn } = this;
    return turn ? states[turn.number + (this.done(turn) ? 1 : 0)] : states[0];
  }

  // turnOf returns the latest turn of the bee, null before her first.
  turnOf(bee) {
    const { latest } = this;
    return turns.findLast((t) => t.bee === bee && t.number <= latest) ?? null;
  }

  // explainsTurns tells whether the step shows the turns one by one.
  get explainsTurns() {
    return this.step.title.endsWith("?");
  }

  // checked is the number of tasks that the bee of the turn has checked. More than 4: she has made her choice.
  get checked() {
    if (this.step.title !== "Which task?") {
      return 0;
    }
    const { from, to } = this.turn;
    return Math.floor(((this.time - from) / (to - from)) * 8);
  }

  // card shows which tasks are needed, and which bees do them or how the bee of the turn checks them.
  card() {
    const { state, time, hour, turn, step } = this;
    if (time >= evening) {
      return html``;
    }
    const choice = step.title === "Which task?";
    const needs = choice ? turn.needs : needsOf(state, hour);
    const light = hour >= sunrise && hour <= sunset;
    const store = (value) => (light ? `store: ${percent(value)}` : `only 8:00 to 16:00`);
    const reasons = {
      eggs: "always", care: `warmth: ${percent(state.warmth / warmthNeeded)}`, pollen: store(state.pollen), nectar: store(state.nectar),
    };
    const answer = (task, i) => {
      if (i >= this.checked) {
        return "";
      }
      return does(turn.bee, task) ? (needs[task.id] ? html`<b class="yes">yes</b>` : "no") : "never";
    };
    const busy = (task) => bees.filter((bee) => this.turnOf(bee)?.task === task).map((bee) => html`<span class="bee" style="background:${bee.queen ? colours.queen : colours.worker}">${bee.queen ? "Q" : bee.name}</span>`);
    return html`<table>
      <thead><tr><th>Task</th><th>Needed?</th><th>${choice ? `${turn.bee.name} ${turn.bee.queen ? "" : "does it?"}`.trim() : "Who"}</th></tr></thead>
      <tbody>${tasks.map((task, i) => html`<tr class="${choice && this.checked > 4 && turn.task === task && "chosen"}">
        <td><i class="dot" style="background:${task.colour}"></i> ${task.name}</td>
        <td>${needs[task.id] ? html`<b class="yes">yes</b>` : "no"} <small>${reasons[task.id]}</small></td>
        <td>${choice ? answer(task, i) : busy(task)}</td>
      </tr>`)}</tbody></table>
      ${choice && html`<p class="result">${this.checked > 4 ? html`The last yes: <b>${turn.task.name.toLowerCase()}</b>` : html`&nbsp;`}</p>
        <p class="soft">In the model “needed” is a stimulus of 1, otherwise 0. A bee does a task if the stimulus is above her threshold:
          0.9 for brood care and foraging, 0 for the egg laying of the queen.</p>`}`;
  }

  draw() {
    const { scenery: s, hour } = this;
    this.drawClocks();
    // a nest site is always a flower patch, here the hedgerow
    if (!s.start({ ground: 0.36, left: 0.03, right: 0.97, below: 16, hole: patches[0].x, rows: 1, days: ages.worker.adult })) {
      return;
    }
    this.drawSky();
    for (const patch of patches) {
      s.patch(patch, 1);
    }
    s.chamber(s.nest, s.hole.x);
    const { state } = this;
    this.drawGauges(state);
    this.drawBrood();
    this.drawPatchLabels();
    for (const bee of bees) {
      this.drawBee(bee);
    }
    if (this.explainsTurns && this.turn) {
      const { bee, task } = this.turn;
      const name = bee.queen ? "the queen" : bee.name;
      const chosen = this.step.title === "Whose turn is it?" || this.checked > 4;
      s.label(`Turn of ${name}${chosen ? `: ${task.name.toLowerCase()}` : ""}`, s.width / 2, s.ground * 0.2, { size: 22, weight: 600 });
    }
    if (hour >= 26) {
      s.badger(mix(s.width + 50, -90, hour - 26), s.ground);
    }
  }

  // drawPatchLabels writes above each patch which bee collects food there: the bee whose turn it is, on her trip.
  drawPatchLabels() {
    const { scenery: s, turn } = this;
    patches.forEach(({ x, habitat }, i) => {
      const who = turn?.patch === i && !this.done(turn) ? `${turn.bee.name}: ${turn.task.id}` : "";
      s.patchLabel(x, s.small ? habitat : `Flower patch: ${habitat.toLowerCase()}`, who);
    });
  }

  // drawSky draws the sun by day and the dark by night.
  drawSky() {
    const { scenery: s, hour } = this;
    const { ctx } = s.pen;
    const light = ease((hour - 6.5) / 2) * (1 - ease((hour - 17) / 3));
    if (hour > 6.5 && hour < 20) {
      const way = (hour - 6.5) / 13.5;
      s.pen.fillCircle(s.width * mix(0.04, 0.96, way), s.ground * (0.95 - 0.75 * Math.sin(Math.PI * way)), s.small ? 12 : 22, "var(--flower)", light);
    }
    ctx.globalAlpha = 0.45 * (1 - light);
    ctx.fillStyle = "#1d2740";
    ctx.fillRect(0, 0, s.width, s.ground - 3);
    ctx.globalAlpha = 1;
  }

  // gauges returns the places of the gauges {x, top, bottom, width} in the nest: the warmth of the brood and the stores.
  get gauges() {
    const { nest, brood: row, small } = this.scenery;
    const width = small ? 30 : 62;
    return Object.fromEntries(["warmth", "pollen", "nectar"].map((id, i) => [
      id, { x: nest.right - (small ? 24 : 52) - (2 - i) * width * 1.4, top: nest.top + 34, bottom: row.top - (small ? 30 : 44), width },
    ]));
  }

  // drawGauges draws how warm the brood is and how full the stores are. A line marks what the colony needs.
  drawGauges(state) {
    const { scenery: s, hour } = this;
    const { ctx } = s.pen;
    const colour = { warmth: tasks[1].colour, pollen: tasks[2].colour, nectar: tasks[3].colour };
    const eaten = { warmth: 0, pollen: 0.16, nectar: 0.07 };
    for (const [id, { x, top, bottom, width }] of Object.entries(this.gauges)) {
      const now = id === "warmth" ? Math.min(state.warmth / warmthNeeded, 1) : state[id];
      const value = Math.max(now - eaten[id] * ease(hour - 24), 0);
      const y = mix(bottom, top + 12, value);
      ctx.fillStyle = s.pen.colour("var(--surface)");
      ctx.fillRect(x - width / 2, top, width, bottom - top);
      ctx.fillStyle = s.pen.colour(colour[id]);
      ctx.fillRect(x - width / 2, y, width, bottom - y);
      ctx.lineWidth = 3;
      ctx.strokeStyle = s.pen.colour("var(--wax)");
      ctx.strokeRect(x - width / 2, top, width, bottom - top);
      s.pen.line(x - width / 2 - 5, top + 12, x + width / 2 + 5, top + 12, 2, "var(--ink)");
      s.label(id, x, top - 14, { size: 15, weight: 600 });
      s.label(percent(value), x, (top + 12 + bottom) / 2, { size: 15, weight: 600 });
    }
  }

  // drawBrood draws the brood, how the larvae are fed and how all get a day older.
  drawBrood() {
    const { scenery: s, hour, latest, part } = this;
    const row = s.brood;
    s.broodRow();
    const older = ease((hour - 25.1) / 0.5);
    // the new eggs grow in when the queen has laid them
    const laid = latest > laying.number ? 1 : latest === laying.number ? (part - doneAt.eggs) / 0.15 : 0;
    if (laid > 0) {
      s.cell({ age: older, size: laid });
    }
    for (const age of brood) {
      if (age + older < ages.worker.adult) {
        s.cell({ age: age + older });
      }
    }
    if (hour > 24.1 && hour < 25) {
      const larvae = brood.filter((age) => age >= ages.worker.larva && age < ages.worker.pupa);
      larvae.forEach((age, i) => {
        for (const [k, store] of [this.gauges.pollen, this.gauges.nectar].entries()) {
          const t = ((hour - 24.1) * 4 + i * 0.23 + k * 0.5) % 1;
          const to = { x: s.ageTo(age), y: row.top + 40 };
          s.pen.fillCircle(mix(store.x, to.x, ease(t)), mix(store.bottom, to.y, ease(t)) - 30 * Math.sin(Math.PI * t), 4, k === 0 ? "var(--pollen)" : "var(--nectar)");
        }
      });
    }
    if (older >= 1) {
      const up = ease((hour - 25.6) / 0.2);
      const x = s.ageTo(23.4);
      const y = mix(row.top + 40, row.top - 18, up);
      s.bee(x, y, s.small ? 8 : 12, "worker", up);
      s.label("W4: 12 new workers", x - 20, y, { align: "right", size: 16, weight: 600, alpha: up });
    }
  }

  // placeOf returns where the bee is. Only the bee whose turn it is moves. The others wait where their last task left
  // them: at the brood after brood care, else at their seat.
  placeOf(bee) {
    const { scenery: s, time, part } = this;
    const i = bees.indexOf(bee);
    const room = this.gauges.warmth.x - this.gauges.warmth.width - s.nest.left;
    const seat = { x: s.nest.left + 24 + (room * (i + 0.5)) / bees.length, y: s.nest.top + (s.small ? 26 : 34) };
    const brood = { x: s.ageTo([1.5, 6.5, 11.5, 16.5][i]), y: s.brood.top - 18 };
    const turn = this.turnOf(bee);
    if (!turn || time >= evening) {
      return seat;
    }
    if (turn !== this.turn) {
      return turn.task.id === "care" ? brood : seat;
    }
    const before = turns.findLast((t) => t.bee === bee && t.number < turn.number);
    const from = before?.task.id === "care" ? brood : seat;
    const way = (a, b, t) => ({ x: mix(a.x, b.x, ease(t)), y: mix(a.y, b.y, ease(t)) });
    switch (turn.task.id) {
      case "care":
        return way(from, brood, part / doneAt.care);
      case "eggs": {
        const eggs = { x: s.ageTo(0), y: s.brood.top - 18 };
        return part < 0.7 ? way(from, eggs, part / 0.25) : way(eggs, seat, (part - 0.7) / 0.3);
      }
      case "pollen":
      case "nectar": {
        // out from where she was, back to her seat
        const flower = s.head(patches[turn.patch], 1 + i);
        return part < 0.5 ? s.flight(from, flower, part / 0.35) : s.flight(seat, flower, Math.min((1 - part) / 0.35, 1));
      }
      default:
        return way(from, seat, part / 0.3);
    }
  }

  drawBee(bee) {
    const { scenery: s, turn, part } = this;
    const { x, y } = this.placeOf(bee);
    const size = (bee.queen ? 17 : 13) * (s.small ? 0.65 : 1);
    if (this.explainsTurns && turn?.bee === bee) {
      s.pen.ring(x, y, size + 8, 3, "var(--ink)");
    }
    s.bee(x, y, size, bee.queen ? "queen" : "worker");
    if (turn?.bee === bee && turn.patch !== undefined && part > 0.5 && !this.done(turn)) {
      s.load(x, y, size, turn.task.colour);
    }
    s.label(bee.queen && s.small ? "Q" : bee.name, x + size + (s.small ? 4 : 11), y, { align: "left", size: 15, weight: 600 });
  }

  // timeAt returns the time of the scene at x on the clocks: the start of the latest turn at that hour.
  timeAt(x) {
    const { left, right } = this.clocks;
    const hour = Math.min(Math.max((x - left) / (right - left), 0), 0.999) * dayEnd;
    return turns.findLast((t) => t.start <= hour)?.from ?? -1;
  }

  // drawClocks draws a row per bee: her tasks up to now and her own clock. The line is the clock of the colony.
  drawClocks() {
    const { plan, hour, turn, latest } = this;
    if (!plan.start("var(--surface)")) {
      return;
    }
    const { ctx } = plan;
    const { clientWidth: width, clientHeight: height } = plan.canvas;
    const [left, right, floor] = [width > 600 ? 76 : 54, width - 14, height - 22];
    this.clocks = { left, right };
    const toX = (hour) => mix(left, right, Math.min(hour / dayEnd, 1));
    const lane = (floor - 6) / bees.length;
    const bar = Math.min(lane - 8, 20);
    const write = (text, x, y, align, colour = "var(--ink)") => {
      ctx.textAlign = align;
      ctx.fillStyle = plan.colour(colour);
      ctx.fillText(text, x, y);
    };
    ctx.font = '14px "Source Sans 3", sans-serif';
    ctx.textBaseline = "middle";
    ctx.fillStyle = plan.colour("var(--yellow)");
    ctx.globalAlpha = 0.18;
    ctx.fillRect(toX(sunrise), 0, toX(sunset) - toX(sunrise), floor);
    ctx.globalAlpha = 1;
    for (let hour = 0; hour <= dayEnd; hour += 4) {
      plan.line(toX(hour), 2, toX(hour), floor, 1, "var(--rule)");
      write(`${hour}:00`, hour === dayEnd ? width - 4 : toX(hour), height - 10, hour === dayEnd ? "right" : "center", "var(--soft)");
    }
    // the bee who acts now, or when she has done her task the one who acts next
    const acting = turn !== null && !this.done(turn);
    const marked = acting ? turn.bee : turn ? turn.next : bees.reduce((a, b) => (b.wakes < a.wakes ? b : a));
    bees.forEach((bee, i) => {
      const y = 4 + (i + 0.5) * lane;
      write(bee.name, 10, y, "left");
      let own = bee.wakes;
      for (const t of turns) {
        if (t.bee !== bee || t.number > latest || !this.done(t)) {
          continue;
        }
        const [from, to] = [toX(t.start), toX(t.stop)];
        ctx.globalAlpha = t.task === rest ? 0.35 : 1;
        ctx.fillStyle = plan.colour(t.task.colour);
        ctx.fillRect(from, y - bar / 2, Math.max(to - from - 1.5, 1), bar);
        ctx.globalAlpha = 1;
        own = t.stop;
      }
      const x = toX(own);
      plan.fillCircle(x, y, 8, "var(--surface)");
      plan.fillCircle(x, y, 6, bee.queen ? colours.queen : colours.worker);
      if (this.step.title === "Whose turn is it?" && bee === marked) {
        plan.ring(x, y, 11, 2.5, "var(--ink)");
        write(`${acting ? "acts now" : "acts next"}, her clock shows ${clock(own)}`, x + 18, y, "left");
      }
    });
    plan.line(toX(hour), 0, toX(hour), floor + 4, 2, "var(--ink)");
  }
}
