// The scene "A day": one day of one colony in early summer, one process after the other. The order of the bees, the choice
// of a task and the order of the processes follow the rules of the model. The stores and the length of the trips are made
// up. A worker stands for a group of 12 that emerged together.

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

// simulateDay returns the turns {bee, task, start, stop, needs, patch, next} in the order of time, next being the bee that
// acts after it, and the states of the colony {time, warmth, pollen, nectar} after each turn.
function simulateDay() {
  const random = randomOf(1);
  const state = { warmth: 0, pollen: 0.86, nectar: 0.88 };
  const times = bees.map((bee) => bee.wakes);
  const turns = [];
  const states = [{ time: 0, ...state }];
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
    const turn = { bee, task, start, needs };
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
    states.push({ time: start, ...state });
  }
}

const { turns, states } = simulateDay();
const laying = turns.find((t) => t.task.id === "eggs").start;
const turnsEnd = turns[8].start; // the bees have had two turns each
const choiceEnd = turns[10].start;

const steps = [
  {
    title: "Morning", from: 0, to: turns[0].start + 0.5, seconds: 10, show: 0.6,
    procedure: "UpdateMorning_Proc, NeedNectarPollenLarvaeTodayProc",
    text: "A new day starts at 0:00. The flowers fill up again. The bees wake up, each at a time of her own.",
    facts: [["This colony", "a queen and three groups of 12 workers: W1, W2, W3"], ["A group", "acts like one bee"], ["They wake up", "0:00 to 0:30"]],
  },
  {
    title: "Whose turn is it?", name: "Next bee", from: turns[0].start + 0.5, to: turnsEnd, seconds: 14, show: 0.5, procedure: "NextActiveBeeREP",
    text: "Every bee has a clock of her own: the dot in her row below. The bee whose clock is furthest behind acts next. She does her whole task at once, and her clock moves on.",
    facts: [],
  },
  {
    title: "Which task?", name: "Choice", from: turnsEnd, to: choiceEnd, seconds: 16, show: 0.42, procedure: "ActivityProc",
    text: "The bee checks four tasks from top to bottom. The last one that is needed, and that she does at all, is her task.",
    facts: [],
  },
  {
    title: "Brood care", from: choiceEnd, to: sunrise, seconds: 10, show: 0.6, procedure: "BroodIncubationProc",
    text: "It is too early to fly. Queen and workers warm the brood, until it has got the warmth it needs today.",
    facts: [["One turn", "48 min"]],
  },
  {
    title: "Foraging", from: sunrise, to: laying - 0.15, seconds: 18, show: 0.2, procedure: "ForagingProc",
    text: "Now the workers can fly. The stores are not full, so they collect nectar first and then pollen. After that they go back to the brood.",
    facts: [["Time to fly", "8:00 to 16:00"], ["Where to", "a flower patch she knows, or she searches a new one"], ["Risk", "the longer the trip, the more likely she dies"]],
  },
  {
    title: "Egg laying", from: laying - 0.15, to: laying + 1.3, seconds: 12, show: 0.55, procedure: "EgglayingProc",
    text: "The brood is warm enough. For the queen only egg laying is left. She lays 12 eggs, then her day is over.",
    facts: [["One turn", "24 hours"]],
  },
  {
    title: "Rest", from: laying + 1.3, to: dayEnd, seconds: 9, show: 0.5, procedure: "ActivityProc",
    text: "The brood is warm and the stores are full. No task is left for the workers. They rest, and check again every 30 min.",
    facts: [["One turn", "30 min"]],
  },
  {
    title: "Feeding", from: 24, to: 25, seconds: 10, show: 0.6, procedure: "QueensLeavingNestProc, FeedLarvaeProc",
    text: "The day is over for all bees. The larvae eat pollen and nectar from the stores and grow.",
    facts: [["If a store is half full", "the larvae grow half as much as they can"], ["Before that", "young queens leave the nest. Here are none yet"]],
  },
  {
    title: "Development", from: 25, to: 26, seconds: 12, show: 0.85, procedure: "DevelopmentProc, MortalityBroodProc",
    text: "Every bee gets one day older. One batch of eggs hatches, one batch of larvae pupates, and 12 new workers emerge.",
    facts: [["Brood dies", "if it is too old for its stage, because it got too little food or warmth"]],
  },
  {
    title: "Badgers", name: "Badger", from: 26, to: 27, seconds: 9, show: 0.5, procedure: "BadgersOnTheProwlProc",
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
    return this.time < dayEnd ? clock(this.time) : "Evening";
  }

  legend() {
    return html`<span><i class="dot" style="background:${colours.queen}"></i>queen</span>
      <span><i class="dot" style="background:${colours.worker}"></i>12 workers</span>
      <span><i class="dot" style="background:var(--flower)"></i>flower patch</span>`;
  }

  // state is the colony at the time.
  get state() {
    return states.findLast((s) => s.time <= this.time);
  }

  // turn is the latest turn of all bees, null before the first.
  get turn() {
    return turns.findLast((t) => t.start <= this.time) ?? null;
  }

  // turnOf returns the latest turn of the bee, null before her first.
  turnOf(bee) {
    return turns.findLast((t) => t.bee === bee && t.start <= this.time) ?? null;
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
    const { start } = this.turn;
    const next = turns[turns.indexOf(this.turn) + 1].start;
    return Math.floor(((this.time - start) / (next - start)) * 8);
  }

  // card shows which tasks are needed, and which bees do them or how the bee of the turn checks them.
  card() {
    const { state, time, turn, step } = this;
    if (time >= dayEnd) {
      return html``;
    }
    const choice = step.title === "Which task?";
    const needs = choice ? turn.needs : needsOf(state, time);
    const light = time >= sunrise && time <= sunset;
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
    const busy = (task) => bees.filter((bee) => {
      const t = this.turnOf(bee);
      return t?.task === task && time < t.stop;
    }).map((bee) => html`<span class="bee" style="background:${bee.queen ? colours.queen : colours.worker}">${bee.queen ? "Q" : bee.name}</span>`);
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
    const { scenery: s, time } = this;
    this.drawClocks();
    if (!s.start({ ground: 0.36, left: 0.03, right: 0.97, below: 16, rows: 1, days: ages.worker.adult })) {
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
    if (time >= 26) {
      s.badger(mix(s.width + 50, -90, time - 26), s.ground);
    }
  }

  // drawPatchLabels writes above each patch which bees collect food there.
  drawPatchLabels() {
    const { scenery: s, time } = this;
    patches.forEach(({ x, habitat }, i) => {
      const who = bees.filter((bee) => {
        const turn = this.turnOf(bee);
        return turn?.patch === i && time < turn.stop;
      }).map((bee) => `${bee.name}: ${this.turnOf(bee).task.id}`);
      s.patchLabel(x, s.small ? habitat : `Flower patch: ${habitat.toLowerCase()}`, who.join(", "));
    });
  }

  // drawSky draws the sun by day and the dark by night.
  drawSky() {
    const { scenery: s, time } = this;
    const { ctx } = s.pen;
    const light = ease((time - 6.5) / 2) * (1 - ease((time - 17) / 3));
    if (time > 6.5 && time < 20) {
      const way = (time - 6.5) / 13.5;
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
    const { scenery: s, time } = this;
    const { ctx } = s.pen;
    const colour = { warmth: tasks[1].colour, pollen: tasks[2].colour, nectar: tasks[3].colour };
    const eaten = { warmth: 0, pollen: 0.16, nectar: 0.07 };
    for (const [id, { x, top, bottom, width }] of Object.entries(this.gauges)) {
      const now = id === "warmth" ? Math.min(state.warmth / warmthNeeded, 1) : state[id];
      const value = Math.max(now - eaten[id] * ease(time - 24), 0);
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
    const { scenery: s, time } = this;
    const row = s.brood;
    s.broodRow();
    const older = ease((time - 25.1) / 0.5);
    const laid = time - laying - 0.25; // since the new eggs
    if (laid > 0) {
      s.cell({ age: older, size: laid / 0.15 });
    }
    for (const age of brood) {
      if (age + older < ages.worker.adult) {
        s.cell({ age: age + older });
      }
    }
    if (time > 24.1 && time < 25) {
      const larvae = brood.filter((age) => age >= ages.worker.larva && age < ages.worker.pupa);
      larvae.forEach((age, i) => {
        for (const [k, store] of [this.gauges.pollen, this.gauges.nectar].entries()) {
          const t = ((time - 24.1) * 4 + i * 0.23 + k * 0.5) % 1;
          const to = { x: s.ageTo(age), y: row.top + 40 };
          s.pen.fillCircle(mix(store.x, to.x, ease(t)), mix(store.bottom, to.y, ease(t)) - 30 * Math.sin(Math.PI * t), 4, k === 0 ? "var(--pollen)" : "var(--nectar)");
        }
      });
    }
    if (older >= 1) {
      const up = ease((time - 25.6) / 0.2);
      const x = s.ageTo(23.4);
      const y = mix(row.top + 40, row.top - 18, up);
      s.bee(x, y, s.small ? 8 : 12, "worker", up);
      s.label("W4: 12 new workers", x - 20, y, { align: "right", size: 16, weight: 600, alpha: up });
    }
  }

  // placeOf returns where the bee is.
  placeOf(bee) {
    const { scenery: s, time } = this;
    const i = bees.indexOf(bee);
    const room = this.gauges.warmth.x - this.gauges.warmth.width - s.nest.left;
    const seat = { x: s.nest.left + 24 + (room * (i + 0.5)) / bees.length, y: s.nest.top + (s.small ? 26 : 34) };
    const turn = this.turnOf(bee);
    if (!turn || time >= dayEnd) {
      return seat;
    }
    const gone = time - turn.start;
    const way = (goal, t) => ({ x: mix(seat.x, goal.x, ease(t)), y: mix(seat.y, goal.y, ease(t)) });
    switch (turn.task.id) {
      case "care": {
        // she stays at the brood if she has cared for it before
        const before = turns.findLast((t) => t.bee === bee && t.start < turn.start);
        return way({ x: s.ageTo([1.5, 6.5, 11.5, 16.5][i]), y: s.brood.top - 18 }, before?.task.id === "care" ? 1 : gone / 0.08);
      }
      case "eggs": {
        const back = ease((gone - 0.7) / 0.3);
        return way({ x: s.ageTo(0), y: s.brood.top - 18 }, gone < 0.7 ? gone / 0.2 : 1 - back);
      }
      case "pollen":
      case "nectar": {
        const part = gone / (turn.stop - turn.start);
        return s.flight(seat, s.head(patches[turn.patch], 1 + i), part < 0.35 ? part / 0.35 : part < 0.65 ? 1 : (1 - part) / 0.35);
      }
      default:
        return seat;
    }
  }

  drawBee(bee) {
    const { scenery: s, time, turn } = this;
    const { x, y } = this.placeOf(bee);
    const size = (bee.queen ? 17 : 13) * (s.small ? 0.65 : 1);
    if (this.explainsTurns && turn?.bee === bee) {
      s.pen.ring(x, y, size + 8, 3, "var(--ink)");
    }
    s.bee(x, y, size, bee.queen ? "queen" : "worker");
    const own = this.turnOf(bee);
    if (own?.patch !== undefined && time < own.stop && time > (own.start + own.stop) / 2) {
      s.load(x, y, size, own.task.colour);
    }
    s.label(bee.queen && s.small ? "Q" : bee.name, x + size + (s.small ? 4 : 11), y, { align: "left", size: 15, weight: 600 });
  }

  // timeAt returns the time at x on the clocks.
  timeAt(x) {
    const { left, right } = this.clocks;
    return Math.min(Math.max((x - left) / (right - left), 0), 0.999) * dayEnd;
  }

  // drawClocks draws a row per bee: her tasks up to now and her own time.
  drawClocks() {
    const { plan, time } = this;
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
    const next = this.turn ? this.turn.next : bees.reduce((a, b) => (b.wakes < a.wakes ? b : a));
    bees.forEach((bee, i) => {
      const y = 4 + (i + 0.5) * lane;
      write(bee.name, 10, y, "left");
      for (const turn of turns) {
        if (turn.bee !== bee || turn.start > time) {
          continue;
        }
        const [from, to] = [toX(turn.start), toX(turn.stop)];
        ctx.globalAlpha = turn.task === rest ? 0.35 : 1;
        ctx.fillStyle = plan.colour(turn.task.colour);
        ctx.fillRect(from, y - bar / 2, Math.max(to - from - 1.5, 1), bar);
        ctx.globalAlpha = 1;
      }
      const own = this.turnOf(bee)?.stop ?? bee.wakes;
      const x = toX(own);
      plan.fillCircle(x, y, 8, "var(--surface)");
      plan.fillCircle(x, y, 6, bee.queen ? colours.queen : colours.worker);
      if (this.step.title === "Whose turn is it?" && bee === next) {
        plan.ring(x, y, 11, 2.5, "var(--ink)");
        write(`acts next, her clock shows ${clock(own)}`, x + 18, y, "left");
      }
    });
    plan.line(toX(time), 0, toX(time), floor + 4, 2, "var(--ink)");
  }
}
