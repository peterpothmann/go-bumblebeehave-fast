// The timeline: bees in colonies over the whole run, the seasons of the species and the shown day.

import { html, daysPerYear, date, dayOfYear, year } from "./format.js";
import { linePath, timeLabels } from "./charts.js";

const margin = 8;
const axis = 18;

// distinct returns the different values of list.
const distinct = (list) => [...new Set(list)];

// seasonText describes the season of a species.
export function seasonText(species) {
  return (
    `${species.name}: queens emerge on ${date(Math.round(species.emergeMean))} ± ` +
    `${Math.round(species.emergeSD)} days, season ends on ${date(species.seasonStop)}`
  );
}

// drawTimeline draws the timeline in the SVG element svg with the day tick. With a species, it shows the season of
// that species alone.
export function drawTimeline(svg, record, tick, species) {
  const width = svg.clientWidth || 600;
  const height = svg.clientHeight || 84;
  const floor = height - axis;
  const { latest, length } = record;
  const toX = (t) => margin + (t * (width - 2 * margin)) / length;
  const bees = record.series.beesInColonies;
  const top = Math.max(bees.reduce((a, b) => Math.max(a, b), 0) * 1.05, 1);
  const toY = (v) => floor - (v * (floor - 20)) / top;

  let free = 0;
  const yearWidth = toX(daysPerYear) - toX(0);
  const labels = timeLabels(0, length).map(({ tick: t, text }) => {
    const x = toX(t);
    const room = x >= free && x < width - 24;
    if (room) {
      free = x + 44;
    }
    return html`<line class="axis" x1="${x}" x2="${x}" y1="${floor}" y2="${floor + 5}"/>
      ${room && html`<text x="${x + 3}" y="${height - 3}">${text}</text>`}`;
  });

  // one species: mean ± standard deviation, all species: from the first to the last mean
  const all = record.info.species;
  const one = species ?? (all.length === 1 ? all[0] : null);
  const means = all.map((s) => s.emergeMean);
  const emerge = one
    ? [one.emergeMean - one.emergeSD, one.emergeMean + one.emergeSD]
    : [Math.min(...means), Math.max(...means)];
  const stops = one ? [one.seasonStop] : distinct(all.map((s) => s.seasonStop));
  const colour = species ? (species.cuckoo ? "var(--cuckoo)" : record.colour(species.name)) : "var(--season)";
  const seasons = [];
  for (let start = 0; all.length > 0 && start < length; start += daysPerYear) {
    const from = toX(start + Math.max(emerge[0], 1));
    const named = start === 0 && yearWidth > 420;
    const right = from < 100; // no room for the text at the left
    const to = toX(start + emerge[1]);
    seasons.push(html`<rect x="${from}" y="12" width="${Math.max(to - from, 2)}" height="4" rx="2" fill="${colour}"/>
      ${named && html`<text x="${right ? to + 6 : from - 6}" y="18" text-anchor="${right ? "start" : "end"}">Queens emerge</text>`}
      ${stops.map(
        (day, i) => html`<line class="stop" x1="${toX(start + day)}" x2="${toX(start + day)}" y1="6" y2="${floor}" stroke="${colour}"/>
          ${named && i === 0 && html`<text x="${toX(start + day) - 5}" y="18" text-anchor="end">Season ends</text>`}`,
      )}`);
  }

  const path = linePath(bees, toX, toY, width);
  svg.innerHTML = html`
    <rect class="ahead" x="${toX(latest)}" y="0" width="${Math.max(toX(length) - toX(latest), 0)}" height="${floor}"/>
    ${record.first > 0 && html`<rect class="gone" x="${toX(0)}" y="0" width="${toX(record.first) - toX(0)}" height="${floor}"/>`}
    <line class="axis" x1="${margin}" x2="${width - margin}" y1="${floor}" y2="${floor}"/>
    ${labels}
    <path class="area" d="${path}L${toX(latest)},${floor}L${toX(0)},${floor}Z"/>
    <path class="bees" d="${path}"/>
    ${seasons}
    <line class="now" x1="${toX(tick)}" x2="${toX(tick)}" y1="2" y2="${floor}"/>
    <circle class="now" cx="${toX(tick)}" cy="${toY(bees[tick])}" r="7"/>`.text;
  svg.setAttribute("aria-valuemin", record.first);
  svg.setAttribute("aria-valuemax", latest);
  svg.setAttribute("aria-valuenow", tick);
  svg.setAttribute("aria-valuetext", `${date(tick)}, day ${dayOfYear(tick)} of year ${year(tick)}`);
}

// timelineTick returns the tick at clientX.
export function timelineTick(svg, record, clientX) {
  const box = svg.getBoundingClientRect();
  return Math.round(((clientX - box.left - margin) * record.length) / (box.width - 2 * margin));
}
