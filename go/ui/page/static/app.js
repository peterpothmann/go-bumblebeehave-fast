// The page: runs the model at the chosen speed, goes back through the days that have been, and passes clicks and keys on
// to the map, the panel and the timeline.

import { date, dayOfYear, html, year } from "./format.js";
import { LandMap } from "./map.js";
import { Panel, chartTip, colonyTip, patchTip } from "./panel.js";
import { Record } from "./record.js";
import { ServerRun } from "./server.js";
import { drawTimeline, seasonText, timelineTick } from "./timeline.js";

const speeds = [0.5, 1, 2, 5, 10, 20, 50, 100, 365]; // days per second
const maxStepDays = 365; // days of one step request

const element = (id) => document.getElementById(id);

const run = new ServerRun({
  ended: (reason) => {
    over = true;
    stop();
    showMessage(`Run ended: ${reason}. You can still go through its days.`);
    show();
  },
  lost: () => {
    if (!over) {
      stop();
      showMessage("The connection to the program is lost.", true);
      show();
    }
  },
});

let record = null;
const screen = {
  tick: 0, // the shown day, the latest one or an earlier one
  tab: "population", // or "colonies"
  selected: null, // {colony: id}, {patch: index} or null
  hover: null, // the same under the pointer
  hidden: new Set(), // names of the species that are not shown
  habitat: null, // the index of the habitat type under the pointer in the legend
  table: false, // the population as a table
};
let season = null; // the species whose season the timeline shows
let playing = false;
let held = 0; // 1 or -1 while → or ← is held down
let over = false; // the program has ended the run
let busy = false; // a step request is open
let speed = 3; // index in speeds
let pending = 0; // days to go, with the fraction of the next day
let last = performance.now();
let tip = null; // the tooltip {clientX, clientY, content}, see showTip

const canSimulate = () => !record.finished && !over;
const canGoOn = () => screen.tick < record.latest || canSimulate();

function stop() {
  playing = false;
  held = 0;
  pending = 0;
}

function showMessage(text, isError = false) {
  const message = element("message");
  message.textContent = text;
  message.classList.toggle("error", isError);
  message.hidden = text === "";
}

// showTip shows the tooltip at the pointer. content returns its HTML or null. It is called again for every new day, so
// that the tooltip is right also when the pointer does not move.
function showTip({ clientX, clientY }, content) {
  tip = { clientX, clientY, content };
  drawTip();
}

function hideTip() {
  tip = null;
  drawTip();
}

function drawTip() {
  const box = element("tip");
  const content = tip?.content();
  box.hidden = !content;
  if (!content) {
    return;
  }
  box.innerHTML = content.text;
  const below = tip.clientY + 16;
  box.style.left = `${Math.max(Math.min(tip.clientX + 14, window.innerWidth - box.offsetWidth - 8), 4)}px`;
  box.style.top = `${below + box.offsetHeight > window.innerHeight ? tip.clientY - box.offsetHeight - 10 : below}px`;
}

const map = new LandMap(element("map"), {
  hover: (target, event) => {
    screen.hover = target;
    map.draw(record, screen);
    if (target === null) {
      hideTip();
    } else if (target.colony !== undefined) {
      showTip(event, () => colonyTip(record, screen, target.colony));
    } else {
      showTip(event, () => patchTip(record, screen, target.patch));
    }
  },
  choose,
});

const panel = new Panel(element("panel"), {
  choose,
  jump,
  table: () => {
    screen.table = !screen.table;
    show();
  },
});

function leaveMap() {
  screen.hover = null;
  hideTip();
}

function setText(id, text) {
  if (element(id).textContent !== text) {
    element(id).textContent = text;
  }
}

function setHtml(id, { text }) {
  const target = element(id);
  if (target.dataset.shown !== text) {
    target.dataset.shown = text;
    target.innerHTML = text;
  }
}

function showLegend() {
  const colonies = record.day(screen.tick).colonies;
  const species = record.info.species.filter((s) => !s.cuckoo);
  setHtml(
    "species",
    html`${species.map(
      ({ name }) => html`<button type="button" data-species="${name}"><i class="dot"
        style="background:${record.colour(name)}"></i>${name} <b></b></button>`,
    )}`,
  );
  // the buttons stay the same while the run goes on, so that they can be clicked and keep the focus
  for (const button of element("species").children) {
    const name = button.dataset.species;
    button.setAttribute("aria-pressed", !screen.hidden.has(name));
    button.lastElementChild.textContent = colonies.filter((c) => c.species === name).length;
  }
  const cuckoo = record.info.species.find((s) => s.cuckoo);
  setHtml(
    "symbols",
    html`<span><i class="line" style="background:var(--nectar)"></i>nectar</span>
      <span><i class="line" style="background:var(--pollen)"></i>pollen</span>
      <span><i class="ring" style="border-color:var(--nectar)"></i>new colony</span>
      ${cuckoo &&
      html`<span data-species="${cuckoo.name}"><i class="ring" style="border-color:var(--cuckoo)"></i>cuckoo queen in
        the nest</span>`}
      ${record.day(screen.tick).badgers.length > 0 && html`<span><i class="badger"></i>badger and its range</span>`}`,
  );
  setHtml(
    "habitats",
    html`${record.landscape(screen.tick).habitats.map(
      (h, i) => html`<li data-habitat="${i}"><i class="patch" style="color:${h.colour}"></i>${h.name} <b>${h.patches}</b></li>`,
    )}<li><i class="dot" style="background:var(--flower)"></i>in flower</li>`,
  );
}

// show draws the shown day and the controls.
function show() {
  if (record === null) {
    return;
  }
  const { tick, selected, tab } = screen;
  const day = record.day(tick);
  let when = tick > 0 ? `${date(tick)} · year ${year(tick)}, day ${dayOfYear(tick)}` : "Before the first day";
  if (tick < record.latest) {
    when += ` · latest ${record.date(record.latest)}`;
  } else if (record.finished) {
    when += " · finished";
  }
  setText("when", when);
  setText("hint", season ? seasonText(season) : "Bees in colonies. Drag to go back in time.");
  setText("play", playing ? "Pause" : "Play");
  setText("speed", `${speeds[speed]} days/s`);
  element("play").disabled = element("next").disabled = !canGoOn();
  element("previous").disabled = tick <= record.first;
  element("slower").disabled = speed === 0;
  element("faster").disabled = speed === speeds.length - 1;
  element("end").hidden = over;

  element("tabs").hidden = selected !== null;
  element("back").hidden = selected === null;
  for (const name of ["population", "colonies"]) {
    element(name).setAttribute("aria-selected", tab === name);
  }

  element("map").setAttribute(
    "aria-label",
    `Map of ${record.landscape(tick).patches.length} flower patches and ${day.colonies.length} colonies`,
  );
  showLegend();
  map.draw(record, screen);
  panel.draw(record, screen);
  drawTimeline(element("timeline"), record, tick, season);
  drawTip();
}

// goTo shows the day tick, or the nearest one that is kept.
function goTo(tick) {
  const before = record.landscape(screen.tick);
  screen.tick = Math.max(record.first, Math.min(tick, record.latest));
  if (record.landscape(screen.tick) !== before && screen.selected?.patch !== undefined) {
    screen.selected = null; // the patch is gone after the crop rotation
  }
  if (screen.hover) {
    const { colony } = screen.hover;
    if (colony === undefined ? record.landscape(screen.tick) !== before : !record.day(screen.tick).byId.has(colony)) {
      leaveMap();
    }
  }
  show();
}

// jump stops the run and shows the day tick.
function jump(tick) {
  stop();
  goTo(tick);
}

// choose shows the details of target, null closes them.
function choose(target) {
  screen.selected = target;
  leaveMap();
  element("panel").scrollTop = 0;
  show();
}

// receive adds days with their landscapes to the record.
async function receive(days) {
  for (const id of new Set(days.map((d) => d.landscape))) {
    if (!record.landscapes.has(id)) {
      record.addLandscape(await run.landscape(id));
    }
  }
  record.add(days);
  const { error } = record.day(record.latest);
  if (error) {
    showMessage(error, true);
  }
}

async function simulate(days) {
  busy = true;
  const from = record.latest;
  try {
    await receive(await run.step(days));
    // the page follows the run unless another day was chosen in the meantime
    goTo(screen.tick === from ? record.latest : screen.tick);
  } catch (error) {
    stop();
    if (!over) {
      showMessage(error.message, true);
    }
    show();
  } finally {
    busy = false;
  }
}

// frame goes on by the days that are due at the selected speed: first through the days that have been, then with the
// model. The browser does not call it for a page in the background.
function frame(now) {
  requestAnimationFrame(frame);
  const seconds = Math.min((now - last) / 1000, 0.25); // after a break, the run goes on and does not catch up
  last = now;
  if (playing || held) {
    // a model slower than the selected speed does not pile up days
    pending = Math.min(pending + speeds[speed] * seconds, 1 + speeds[speed] * 0.25);
  }
  const days = Math.min(Math.floor(pending), maxStepDays);
  if (days < 1 || busy) {
    return;
  }
  if (held < 0) {
    pending -= days;
    goTo(screen.tick - days);
  } else if (screen.tick < record.latest) {
    pending -= days;
    goTo(screen.tick + days);
  } else if (canSimulate()) {
    pending -= days;
    simulate(days);
  } else {
    stop();
    show();
  }
}

function togglePlay() {
  if (canGoOn()) {
    playing = !playing;
    pending = 0;
    show();
  }
}

// stepOnce goes on by one day.
function stepOnce() {
  if (canGoOn()) {
    playing = false;
    pending = Math.floor(pending) + 1;
    show();
  }
}

function changeSpeed(by) {
  speed = Math.max(0, Math.min(speed + by, speeds.length - 1));
  show();
}

function chooseTab(tab) {
  screen.tab = tab;
  element("panel").scrollTop = 0;
  show();
}

async function endRun() {
  stop();
  try {
    await run.end();
  } catch (error) {
    if (!over) {
      showMessage(error.message, true);
    }
  }
}

function listen() {
  for (const [id, action] of [
    ["play", togglePlay],
    ["previous", () => jump(screen.tick - 1)],
    ["next", stepOnce],
    ["slower", () => changeSpeed(-1)],
    ["faster", () => changeSpeed(1)],
    ["zoomIn", () => map.zoom(1.4)],
    ["zoomOut", () => map.zoom(1 / 1.4)],
    ["fit", () => {
      map.fit();
      map.redraw();
    }],
    ["population", () => chooseTab("population")],
    ["colonies", () => chooseTab("colonies")],
    ["back", () => choose(null)],
    ["end", endRun],
  ]) {
    element(id).addEventListener("click", (event) => {
      if (event.detail > 0) {
        document.activeElement.blur(); // clicked with the mouse: the space bar then plays and does not click again
      }
      action();
    });
  }

  element("species").addEventListener("click", (event) => {
    const name = event.target.closest("button")?.dataset.species;
    if (name) {
      if (!screen.hidden.delete(name)) {
        screen.hidden.add(name);
      }
      show();
    }
  });
  // the timeline shows the season of the species under the pointer or with the focus
  const legend = element("bees");
  const showSeason = (event) => {
    const name = event.target.closest("[data-species]")?.dataset.species;
    const next = record.info.species.find((s) => s.name === name) ?? null;
    if (next !== season) {
      season = next;
      show();
    }
  };
  legend.addEventListener("pointerover", showSeason);
  legend.addEventListener("focusin", showSeason);
  for (const name of ["pointerleave", "focusout"]) {
    legend.addEventListener(name, () => {
      season = null;
      show();
    });
  }

  // the map shows the patches of the habitat type under the pointer
  const habitats = element("habitats");
  const showHabitat = (index) => {
    if (index !== screen.habitat) {
      screen.habitat = index;
      map.draw(record, screen);
    }
  };
  habitats.addEventListener("pointerover", (event) => {
    const index = event.target.closest("[data-habitat]")?.dataset.habitat;
    showHabitat(index === undefined ? null : Number(index));
  });
  habitats.addEventListener("pointerleave", () => showHabitat(null));
  for (const summary of document.querySelectorAll(".legend summary")) {
    summary.addEventListener("click", (event) => {
      if (event.detail > 0) {
        summary.blur(); // as for the buttons
      }
    });
  }

  element("panel").addEventListener("pointermove", (event) => {
    const { clientX, clientY } = event;
    showTip(event, () => {
      const at = panel.charts.at(document.elementFromPoint(clientX, clientY) ?? element("panel"), clientX);
      return at && at.tick >= at.chart.from && at.tick <= at.chart.to ? chartTip(record, at) : null;
    });
  });
  element("panel").addEventListener("pointerleave", hideTip);

  const timeline = element("timeline");
  const drag = (event) => {
    if (timeline.hasPointerCapture(event.pointerId)) {
      jump(timelineTick(timeline, record, event.clientX));
    }
  };
  timeline.addEventListener("pointerdown", (event) => {
    timeline.setPointerCapture(event.pointerId);
    drag(event);
  });
  timeline.addEventListener("pointermove", drag);
  timeline.addEventListener("keydown", (event) => {
    if (event.key === "Home" || event.key === "End") {
      event.preventDefault();
      jump(event.key === "Home" ? record.first : record.latest);
    }
  });

  document.addEventListener("keydown", pressKey);
  document.addEventListener("keyup", (event) => {
    if (event.key === "ArrowRight" || event.key === "ArrowLeft") {
      release();
    }
  });
  window.addEventListener("blur", release); // the page gets no keyup without the focus

  new ResizeObserver(() => {
    map.resize();
    show();
  }).observe(element("stage"));
  window.addEventListener("resize", show);
  matchMedia("(prefers-color-scheme: dark)").addEventListener("change", () => {
    map.pen.recolour();
    show();
  });
}

function pressKey(event) {
  if (event.ctrlKey || event.metaKey || event.altKey) {
    return;
  }
  if (event.key === " " && event.target.closest("button, summary")) {
    return; // the space bar presses the focused button
  }
  switch (event.key) {
    case " ":
      if (!event.repeat) {
        togglePlay();
      }
      break;
    case "ArrowRight":
      if (!event.repeat) {
        stepOnce();
      } else if (canGoOn()) {
        hold(1);
      }
      break;
    case "ArrowLeft":
      if (!event.repeat) {
        jump(screen.tick - 1);
      } else {
        hold(-1);
      }
      break;
    case "ArrowUp":
      changeSpeed(1);
      break;
    case "ArrowDown":
      changeSpeed(-1);
      break;
    case "Escape":
      choose(null);
      break;
    default:
      return;
  }
  event.preventDefault();
}

// hold goes on (1) or back (-1) until release.
function hold(direction) {
  if (held !== direction) {
    held = direction;
    playing = false;
  }
}

function release() {
  if (held) {
    stop();
    show();
  }
}

async function start() {
  const { info, keptDays, days, explained } = await run.load();
  record = new Record(info, keptDays);
  await receive(days);
  screen.tick = record.latest;
  setText("program", info.program);
  setText("title", info.title);
  document.title = `${info.title} · ${info.program}`;
  element("explain").hidden = !explained;
  show();
  listen();
  requestAnimationFrame(frame);
  await document.fonts.ready;
  show(); // the map draws its text again with the loaded font
}

try {
  await start();
} catch (error) {
  showMessage(error.message, true);
}
