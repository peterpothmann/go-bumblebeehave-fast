// The page "How the model works": plays the scenes "A year" and "A day", step by step, one process per step.
//
// A scene is a Story (story.js) and has:
//   draw()          draws the picture and the plan below it
//   label()         the time as text
//   legend()        the colours in the picture
//   card()          a table beside the picture
//   timeAt(x)       the time at x on the plan
//   about           descriptions of the picture and of the plan

import { html } from "../format.js";
import { Pen } from "../pen.js";
import { Day } from "./day.js";
import { Year } from "./year.js";

const speeds = [0.25, 0.5, 1, 2, 4, 8];

const element = (id) => document.getElementById(id);
const pen = new Pen(element("scene"));
const plan = new Pen(element("plan"));
const scenes = { year: new Year(pen, plan), day: new Day(pen, plan) };

let name = location.hash === "#day" ? "day" : "year";
let scene = scenes[name];
let playing = !matchMedia("(prefers-reduced-motion: reduce)").matches;
let speed = 2; // index in speeds
let last = performance.now();
let dragging = false;
const shown = {}; // the HTML of the elements that change while the scene plays

function setHtml(id, { text }) {
  if (shown[id] !== text) {
    shown[id] = text;
    element(id).innerHTML = text;
  }
}

const widthOf = (svg) => svg.clientWidth || 600;

// drawTimeline draws a box for every step.
function drawTimeline() {
  const svg = element("timeline");
  const width = widthOf(svg);
  const height = svg.clientHeight || 72;
  const room = width / scene.steps.length - 3;
  svg.innerHTML = html`${scene.steps.map((step, i) => {
    const x = i * (room + 3);
    const title = step.name ?? step.title;
    return html`<g class="step"><rect x="${x}" y="4" width="${room}" height="${height - 8}" rx="4"/>
      <rect class="done" x="${x}" y="4" width="0" height="${height - 8}" rx="4"/>
      <text class="count" x="${x + 7}" y="23">${i + 1}</text>
      ${title.length * 6 < room - 8 && html`<text x="${x + 7}" y="${height - 16}">${title}</text>`}</g>`;
  })}`.text;
  svg.setAttribute("aria-valuemin", 1);
  svg.setAttribute("aria-valuemax", scene.steps.length);
}

// show draws the position of the scene.
function show() {
  const { index, progress, step, steps } = scene;
  const svg = element("timeline");
  const room = widthOf(svg) / steps.length - 3;
  [...svg.children].forEach((group, i) => {
    group.classList.toggle("active", i === index);
    group.querySelector(".done").setAttribute("width", room * Math.min(Math.max(progress * steps.length - i, 0), 1));
  });
  svg.setAttribute("aria-valuenow", index + 1);
  svg.setAttribute("aria-valuetext", `${step.title}, ${scene.label()}`);
  setHtml("when", html`${scene.label()}`);
  setHtml("step", html`<p class="soft">Step ${index + 1} of ${steps.length}</p>
    <h2>${step.title}</h2>
    <p class="text">${step.text}</p>`);
  setHtml("card", scene.card());
  setHtml("facts", html`${step.facts.map(([fact, value]) => html`<dt>${fact}</dt><dd>${value}</dd>`)}`);
  setHtml("procedure", step.procedure ? html`Procedures of BEE-STEWARD in NetLogo: ${step.procedure}` : html``);
  scene.draw();
}

function showControls() {
  setHtml("play", html`${playing ? "Pause" : "Play"}`);
  setHtml("speed", html`${speeds[speed]}×`);
  element("slower").disabled = speed === 0;
  element("faster").disabled = speed === speeds.length - 1;
}

// showScene draws everything, after a change of the scene or of the size.
function showScene() {
  for (const button of element("scenes").children) {
    button.setAttribute("aria-pressed", button.dataset.scene === name);
  }
  element("scene").setAttribute("aria-label", scene.about[0]);
  element("plan").setAttribute("aria-label", scene.about[1]);
  setHtml("legend", scene.legend());
  showControls();
  drawTimeline();
  show();
}

function choose(next) {
  name = next;
  scene = scenes[name];
  history.replaceState(null, "", `#${name}`);
  showScene();
}

function seek(position) {
  scene.position = Math.max(0, Math.min(position, scene.length - 0.001));
  show();
}

// goTo shows a step: from its start while playing, else the moment that shows best what happens.
function goTo(index) {
  const i = (index + scene.steps.length) % scene.steps.length;
  const { seconds, show: moment } = scene.steps[i];
  seek(scene.starts[i] + (playing ? 0 : moment * seconds));
  element("panel").scrollTop = 0;
}

function togglePlay() {
  playing = !playing;
  showControls();
}

function changeSpeed(by) {
  speed = Math.max(0, Math.min(speed + by, speeds.length - 1));
  showControls();
}

// The browser does not call frame for a page in the background.
function frame(now) {
  requestAnimationFrame(frame);
  const seconds = Math.min(Math.max((now - last) / 1000, 0), 0.1); // the first frame can be older than last
  last = now;
  if (playing && !dragging) {
    scene.position = (scene.position + seconds * speeds[speed]) % scene.length;
    show();
  }
}

function listen() {
  const actions = {
    play: togglePlay, previous: () => goTo(scene.index - 1), next: () => goTo(scene.index + 1),
    slower: () => changeSpeed(-1), faster: () => changeSpeed(1),
  };
  for (const [id, action] of Object.entries(actions)) {
    element(id).addEventListener("click", action);
  }
  document.addEventListener("click", (event) => {
    if (event.detail > 0 && event.target.closest("button")) {
      document.activeElement.blur(); // clicked with the mouse: the space bar then plays and does not click again
    }
  });
  element("scenes").addEventListener("click", (event) => {
    const next = event.target.closest("button")?.dataset.scene;
    if (next) {
      choose(next);
    }
  });
  element("plan").addEventListener("click", (event) => seek(scene.positionAt(scene.timeAt(event.offsetX))));

  const timeline = element("timeline");
  const drag = (event) => {
    if (dragging) {
      const box = timeline.getBoundingClientRect();
      seek(scene.positionOf((event.clientX - box.left) / box.width));
    }
  };
  timeline.addEventListener("pointerdown", (event) => {
    timeline.setPointerCapture(event.pointerId);
    dragging = true;
    drag(event);
  });
  timeline.addEventListener("pointermove", drag);
  for (const end of ["pointerup", "pointercancel"]) {
    timeline.addEventListener(end, () => {
      dragging = false;
    });
  }

  document.addEventListener("keydown", (event) => {
    if (event.ctrlKey || event.metaKey || event.altKey || (event.key === " " && event.target.closest("button"))) {
      return;
    }
    const action = {
      " ": actions.play, ArrowUp: actions.faster, ArrowDown: actions.slower, ArrowRight: actions.next, ArrowLeft: actions.previous,
      Home: () => goTo(0),
    }[event.key];
    if (action) {
      event.preventDefault();
      action();
    }
  });
  new ResizeObserver(showScene).observe(element("stage"));
  matchMedia("(prefers-color-scheme: dark)").addEventListener("change", () => {
    pen.recolour();
    plan.recolour();
    show();
  });
}

showScene();
if (!playing) {
  goTo(0);
}
listen();
requestAnimationFrame(frame);
await document.fonts.ready;
show(); // the pictures draw their text again with the loaded font
