// Small line charts of one or more values per day.

import { html, daysPerYear, monthStarts, months, number, year } from "./format.js";

const height = 92;
const left = 42;
const right = 6;
const bottom = 19;

// niceTop returns a round number of at least max for the end of the axis.
function niceTop(max) {
  if (max <= 0) {
    return 1;
  }
  const power = 10 ** Math.floor(Math.log10(max));
  return [1, 2, 2.5, 5, 10].find((f) => f * power >= max) * power;
}

// linePath returns the path of values, at most one point per pixel of width.
export function linePath(values, x, y, width) {
  const stride = Math.max(Math.ceil(values.length / width), 1);
  const points = [];
  for (let i = 0; i < values.length; i += stride) {
    points.push(i);
  }
  if (points.at(-1) !== values.length - 1) {
    points.push(values.length - 1);
  }
  return points.map((i, n) => `${n ? "L" : "M"}${x(i).toFixed(1)},${y(values[i]).toFixed(1)}`).join("");
}

// timeLabels returns the labels of the time axis between two ticks: months for about a year, else years.
export function timeLabels(from, to) {
  const labels = [];
  for (let y = year(from); y <= year(to); y++) {
    const start = (y - 1) * daysPerYear;
    if (to - from > 2 * daysPerYear) {
      labels.push({ tick: start + 1, text: `Year ${y}` });
    } else {
      monthStarts.forEach((day, m) => labels.push({ tick: start + day, text: months[m] }));
    }
  }
  return labels.filter((l) => l.tick >= from && l.tick <= to);
}

// Charts holds the charts of the panel. place returns the HTML of a chart, draw draws all of them when that HTML is on
// the page.
export class Charts {
  constructor() {
    this.clear();
  }

  clear() {
    this.list = [];
  }

  // place adds a chart of lines [{name, values, digits}] with one value per day from the tick from on. The time axis
  // ends at the tick to. marks are ticks with a vertical line.
  place({ title, unit, lines, from = 0, to, marks = [] }) {
    const index = this.list.push({ lines, from, to, marks }) - 1;
    return html`<section class="chart" data-chart="${index}">
      <h3>${title}${unit && html` <small>[${unit}]</small>`}</h3>
      <div class="values"></div>
      <svg role="img" aria-label="${title}"></svg>
    </section>`;
  }

  // at returns the chart under the element and the tick at clientX, or null.
  at(element, clientX) {
    const svg = element.closest(".chart svg");
    if (!svg) {
      return null;
    }
    const chart = this.list[Number(svg.closest(".chart").dataset.chart)];
    const box = svg.getBoundingClientRect();
    const part = (clientX - box.left - left) / (box.width - left - right);
    return { chart, tick: Math.round(chart.from + part * (chart.to - chart.from)) };
  }

  // draw draws the charts in the element panel with the day tick marked.
  draw(panel, tick) {
    for (const element of panel.querySelectorAll(".chart")) {
      drawChart(element, this.list[Number(element.dataset.chart)], tick);
    }
  }
}

function drawChart(element, { lines, from, to, marks }, tick) {
  const svg = element.querySelector("svg");
  const width = svg.clientWidth || 300;
  const plot = width - left - right;
  const floor = height - bottom;
  const top = niceTop(lines.reduce((max, l) => l.values.reduce((a, b) => Math.max(a, b), max), 0));
  const toX = (t) => left + ((t - from) * plot) / Math.max(to - from, 1);
  const toY = (v) => floor - (v * (floor - 8)) / top;
  const colour = (i) => `var(--series-${i + 1})`;

  const digits = top <= 1 ? 1 : top % 2 ? 1 : 0;
  const grid = [0, top / 2, top].map(
    (v) => html`<line class="grid" x1="${left}" x2="${width}" y1="${toY(v)}" y2="${toY(v)}"/>
      <text x="${left - 6}" y="${toY(v) + 4}" text-anchor="end">${number(v, v ? digits : 0)}</text>`,
  );
  let free = 0; // the next label starts here or further right
  const labels = timeLabels(from, to).map(({ tick: t, text }) => {
    const x = toX(t);
    if (x < free || x > width - 26) {
      return null;
    }
    free = x + (plot < 200 ? 56 : 40);
    return html`<text x="${x}" y="${height - 4}">${text}</text>`;
  });
  const events = marks.map((t) => html`<line class="mark" x1="${toX(t)}" x2="${toX(t)}" y1="8" y2="${floor}"/>`);
  const index = tick - from;
  const paths = lines.map(({ values }, i) => {
    if (values.length === 0) {
      return null;
    }
    const path = linePath(values, (n) => toX(from + n), toY, plot);
    const area = `${path}L${toX(from + values.length - 1)},${floor}L${toX(from)},${floor}Z`;
    return html`${lines.length === 1 && html`<path d="${area}" fill="${colour(i)}" opacity="0.1"/>`}
      <path class="line" d="${path}" stroke="${colour(i)}"/>`;
  });
  const points = lines.map(
    ({ values }, i) =>
      values[index] !== undefined &&
      html`<circle cx="${toX(tick)}" cy="${toY(values[index])}" r="4" fill="${colour(i)}"/>`,
  );
  const cursor =
    tick >= from && tick <= to && html`<line class="cursor" x1="${toX(tick)}" x2="${toX(tick)}" y1="4" y2="${floor}"/>`;
  svg.innerHTML = html`${grid}${labels}${events}${paths}${cursor}${points}`.text;

  element.querySelector(".values").innerHTML = html`${lines.map(
    ({ name, values, digits: d }, i) => html`<span><i style="background:${colour(i)}"></i>${name}
      <b>${values[index] === undefined ? "–" : number(values[index], d)}</b></span>`,
  )}`.text;
}
