// The page: steps the run by days at the chosen speed and shows its state.

import { drawLegend, drawMap } from "./map.js";
import { ServerRun } from "./server.js";

const speeds = [0.5, 1, 2, 5, 10, 20, 50, 100, 365]; // days per second
const maxStepDays = 365; // days of one step request

const element = (id) => document.getElementById(id);

const run = new ServerRun({
  ended: (reason) => {
    over = true;
    playing = held = false;
    showMessage(`Run ended: ${reason}. You can close this page.`);
    show();
  },
  lost: () => {
    if (!over) {
      playing = held = false;
      showMessage("The connection to the program is lost.", true);
      show();
    }
  },
});

let landscape = null;
let state = null;
let playing = false;
let held = false; // → is held down: the run goes on until it is released
let over = false; // the program has ended the run
let busy = false; // a request of step is open
let speed = 3; // index in speeds
let pending = 0; // days not yet simulated, with the fraction of the next day
let last = performance.now();

function showMessage(text, isError = false) {
  const message = element("message");
  message.textContent = text;
  message.classList.toggle("error", isError);
  message.hidden = text === "";
}

const format = new Intl.NumberFormat("en", { maximumFractionDigits: 0 });

// numbers returns the rows of the table in groups: label and value.
function numbers() {
  const b = state.bees;
  const groups = [
    [
      ["Queens hibernating", b.hibernating],
      ["Queens searching a nest", b.searching],
      ["Colonies", state.colonies.length],
    ],
    [
      ["Eggs", b.eggs],
      ["Larvae", b.larvae],
      ["Pupae", b.pupae],
    ],
    [
      ["Workers", b.workers],
      ["Males", b.males],
      ["Queens in colonies", b.queens],
    ],
  ];
  if (b.cuckoos + b.cuckooSearching > 0) {
    groups.push([
      ["Cuckoo bumblebees in colonies", b.cuckoos],
      ["Cuckoo bumblebee queens searching", b.cuckooSearching],
    ]);
  }
  return groups;
}

function showNumbers() {
  element("numbers").replaceChildren(
    ...numbers().flatMap((group) =>
      group.map(([label, value], i) => {
        const row = document.createElement("tr");
        row.classList.toggle("group", i === 0);
        const name = document.createElement("th");
        name.scope = "row";
        name.textContent = label;
        const number = document.createElement("td");
        number.textContent = format.format(value);
        row.append(name, number);
        return row;
      }),
    ),
  );
}

// show draws the state and the controls.
function show() {
  const active = state !== null && !state.finished && !over;
  element("play").textContent = playing ? "Pause" : "Play";
  for (const id of ["play", "step"]) {
    element(id).disabled = !active;
  }
  element("slower").disabled = speed === 0;
  element("faster").disabled = speed === speeds.length - 1;
  element("ending").hidden = over;
  if (state === null) {
    return;
  }
  let status = playing || held ? "running" : "paused";
  if (over) {
    status = "ended";
  } else if (state.finished) {
    status = state.error ? "error" : "finished";
  }
  element("time").textContent = `Year ${state.year} · day ${state.day} · tick ${state.tick}`;
  element("run").textContent = `${status} · ${speeds[speed]} days/s`;
  element("map").setAttribute(
    "aria-label",
    `Map of ${landscape.patches.length} flower patches and ${state.colonies.length} colonies`,
  );
  showNumbers();
  drawLegend(element("legend"), landscape, state);
  drawMap(element("map"), landscape, state);
}

// receive takes over a new state, with its landscape after a crop rotation.
async function receive(next) {
  if (landscape === null || landscape.number !== next.landscape) {
    landscape = await run.landscape();
    element("program").textContent = landscape.program;
    element("title").textContent = landscape.title;
    document.title = `${landscape.title} · ${landscape.program}`;
  }
  state = next;
  if (state.finished) {
    playing = held = false;
    pending = 0;
  }
  if (state.error) {
    showMessage(state.error, true);
  }
}

async function step(days) {
  busy = true;
  try {
    await receive(await run.step(days));
  } catch (error) {
    playing = held = false;
    pending = 0;
    if (!over) {
      showMessage(error.message, true);
    }
  } finally {
    busy = false;
    show();
  }
}

// frame simulates the days that are due at the selected speed. The browser does not call it for a page in the
// background.
function frame(now) {
  const seconds = Math.min((now - last) / 1000, 0.25); // after a break, the run goes on and does not catch up
  last = now;
  if (playing || held) {
    // a model slower than the selected speed does not pile up days
    pending = Math.min(pending + speeds[speed] * seconds, 1 + speeds[speed] * 0.25);
  }
  if (pending >= 1 && !busy && !over && state !== null && !state.finished) {
    const days = Math.min(Math.floor(pending), maxStepDays);
    pending -= days;
    step(days);
  }
  requestAnimationFrame(frame);
}

function togglePlay() {
  if (state === null || state.finished || over) {
    return;
  }
  playing = !playing;
  pending = 0;
  show();
}

function stepOnce() {
  if (state === null || state.finished || over) {
    return;
  }
  playing = false;
  pending = Math.floor(pending) + 1;
  show();
}

function changeSpeed(by) {
  speed = Math.max(0, Math.min(speed + by, speeds.length - 1));
  show();
}

async function endRun() {
  playing = held = false;
  try {
    await run.end();
  } catch (error) {
    if (!over) {
      showMessage(error.message, true);
    }
  }
}

for (const [id, action] of [
  ["play", togglePlay],
  ["step", stepOnce],
  ["slower", () => changeSpeed(-1)],
  ["faster", () => changeSpeed(1)],
  ["end", endRun],
]) {
  element(id).addEventListener("click", (event) => {
    if (event.detail > 0) {
      event.currentTarget.blur(); // clicked with the mouse: the space bar then plays and does not click again
    }
    action();
  });
}

document.addEventListener("keydown", (event) => {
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
      } else if (!held && state !== null && !state.finished && !over) {
        held = true;
      }
      break;
    case "ArrowUp":
      changeSpeed(1);
      break;
    case "ArrowDown":
      changeSpeed(-1);
      break;
    default:
      return;
  }
  event.preventDefault();
});

function release() {
  if (held) {
    held = false;
    pending = 0;
    show();
  }
}

document.addEventListener("keyup", (event) => {
  if (event.key === "ArrowRight") {
    release();
  }
});
window.addEventListener("blur", release); // the page gets no keyup without the focus

new ResizeObserver(show).observe(element("map"));

try {
  await receive(await run.state());
} catch (error) {
  showMessage(error.message, true);
}
show();
requestAnimationFrame(frame);
