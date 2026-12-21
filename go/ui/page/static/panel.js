// The panel beside the map: the numbers of the population, the list of colonies, and the details of a colony or a
// flower patch.

import { Charts } from "./charts.js";
import { html, date, dayOfYear, daysPerYear, number } from "./format.js";
import { colonySize } from "./record.js";

const big = (values) =>
  html`<dl class="big">${values.map(
    ([value, label]) => html`<div><dt>${label}</dt><dd>${number(value)}</dd></div>`,
  )}</dl>`;

// bar draws the part from to to (0 to 1) of a bar.
const bar = (from, to, colour) =>
  html`<i style="left:${from * 100}%;width:${(to - from) * 100}%;background:${colour}"></i>`;

const sum = (values) => values.reduce((a, b) => a + b, 0);

const hectares = (patch) => `${number(patch.area / 1e4, 2)} ha`;

// visibleColonies are the colonies of the shown day without the hidden species.
function visibleColonies(record, screen) {
  return record.day(screen.tick).colonies.filter((c) => !screen.hidden.has(c.species));
}

export class Panel {
  // element shows the panel. actions are called for clicks: choose(target), jump(tick), table().
  constructor(element, actions) {
    this.element = element;
    this.charts = new Charts();
    this.shown = ""; // the HTML of the panel without the drawn charts
    this.pressed = false;
    element.addEventListener("click", (event) => {
      const at = this.charts.at(event.target, event.clientX);
      const target = event.target.closest("[data-colony], [data-patch], [data-tick], [data-action]");
      const { colony, patch, tick, action } = target?.dataset ?? {};
      if (at) {
        actions.jump(at.tick);
      } else if (colony) {
        actions.choose({ colony: Number(colony) });
      } else if (patch) {
        actions.choose({ patch: Number(patch) });
      } else if (tick) {
        actions.jump(Number(tick));
      } else if (action === "table") {
        actions.table();
      }
    });
    // A click needs the same element at press and release, so the panel does not change in between.
    element.addEventListener("pointerdown", () => {
      this.pressed = true;
    });
    for (const name of ["pointerup", "pointercancel"]) {
      window.addEventListener(name, () => {
        if (this.pressed) {
          setTimeout(() => {
            this.pressed = false;
            this.draw(this.record, this.screen);
          });
        }
      });
    }
  }

  draw(record, screen) {
    this.record = record;
    this.screen = screen;
    if (this.pressed) {
      return;
    }
    this.charts.clear();
    const { text } = this.view();
    if (text !== this.shown) {
      this.shown = text;
      const { scrollTop } = this.element;
      const focused = this.element.contains(document.activeElement) ? { ...document.activeElement.dataset } : {};
      this.element.innerHTML = text;
      this.element.scrollTop = scrollTop;
      for (const [key, value] of Object.entries(focused)) {
        this.element.querySelector(`button[data-${key}="${value}"]`)?.focus({ preventScroll: true });
      }
    }
    this.charts.draw(this.element, screen.tick);
  }

  view() {
    const { selected, tab } = this.screen;
    if (selected?.colony !== undefined) {
      return this.colony(selected.colony);
    }
    if (selected) {
      return this.patch(selected.patch);
    }
    return tab === "colonies" ? this.colonies() : this.population();
  }

  // species names a species with the dot of its colour.
  species(name) {
    return html`<i class="dot" style="background:${this.record.colour(name)}"></i> ${name}`;
  }

  population() {
    const { totals } = this.record.day(this.screen.tick);
    const { table } = this.screen;
    return html`${big([
      [totals.colonies, "colonies"],
      [totals.workers, "workers"],
      [totals.hibernating, "queens hibernating"],
    ])}
    <p class="row">
      <span class="soft">Click a ${table ? "row" : "chart"} to go to a day.</span>
      <button type="button" data-action="table">${table ? "Show charts" : "Show table"}</button>
    </p>
    ${table ? this.table() : this.populationCharts()}`;
  }

  populationCharts() {
    const { series, length } = this.record;
    const line = (key, name, digits = 0) => ({ name, digits, values: series[key] });
    const place = (title, unit, ...lines) => this.charts.place({ title, unit, lines, to: length });
    const cuckoos = [series.cuckoos, series.cuckooSearching].some((values) => values.some((v) => v > 0));
    return html`
      ${place("Colonies", "", line("colonies", "Colonies"))}
      ${place("Adults in colonies", "bees", line("workers", "Workers"), line("males", "Males"), line("queens", "Queens"))}
      ${place("Brood", "bees", line("eggs", "Eggs"), line("larvae", "Larvae"), line("pupae", "Pupae"))}
      ${cuckoos &&
      place("Cuckoo bumblebees", "bees", line("cuckoos", "In colonies"), line("cuckooSearching", "Queens searching"))}
      <div class="two">
        ${place("Queens hibernating", "", line("hibernating", "Queens"))}
        ${place("Queens searching", "", line("searching", "Queens"))}
        ${place("Nectar left", "l", line("nectar", "Landscape", 2))}
        ${place("Pollen left", "kg", line("pollen", "Landscape", 2))}
        ${place("Energy stores", "kJ", line("energy", "Colonies"))}
        ${place("Pollen stores", "g", line("pollenStore", "Colonies"))}
        ${place("Foraging trips", "per day", line("trips", "Trips"))}
      </div>`;
  }

  // table lists the latest day and every 10th day before it.
  table() {
    const { series, latest, first } = this.record;
    const columns = [
      ["colonies", "Colonies"],
      ["workers", "Workers"],
      ["males", "Males"],
      ["eggs", "Eggs"],
      ["larvae", "Larvae"],
      ["pupae", "Pupae"],
    ];
    const ticks = [];
    for (let tick = latest; tick >= first; tick -= tick % 10 || 10) {
      ticks.push(tick);
    }
    return html`<div class="wide"><table>
      <thead><tr><th>Day</th>${columns.map(([, name]) => html`<th class="number">${name}</th>`)}</tr></thead>
      <tbody>${ticks.map(
        (tick) => html`<tr class="link" data-tick="${tick}">
          <td>${this.record.date(tick)}</td>
          ${columns.map(([key]) => html`<td class="number">${number(series[key][tick])}</td>`)}
        </tr>`,
      )}</tbody>
    </table></div>`;
  }

  colonies() {
    const list = visibleColonies(this.record, this.screen).sort((a, b) => colonySize(b) - colonySize(a));
    if (list.length === 0) {
      return html`<p class="soft">No colony lives on this day.</p>`;
    }
    return html`<h2>${list.length} ${list.length === 1 ? "colony" : "colonies"}</h2>
      <p class="soft">Largest first, brood included. Click one to follow it.</p>
      <table>
        <thead><tr>
          <th>No.</th><th>Species</th><th class="number">Bees</th><th class="number">Founded</th>
        </tr></thead>
        <tbody>${list.map(
          (c) => html`<tr class="link" data-colony="${c.id}">
            <td><button type="button" data-colony="${c.id}">${c.id}</button></td>
            <td>${this.species(c.species)}${c.cuckooQueen && html` <small>with cuckoo queen</small>`}</td>
            <td class="number">${number(colonySize(c))}</td>
            <td class="number">${this.record.date(c.founded)}</td>
          </tr>`,
        )}</tbody>
      </table>`;
  }

  colony(id) {
    const { record, screen } = this;
    const { species, founded } = record.founded.get(id);
    const { from, colonies, cuckoo, died } = record.life(id);
    const now = record.day(screen.tick).byId.get(id);
    const last = colonies.at(-1);
    let state = `Founded on ${record.date(founded)}.`;
    if (screen.tick < founded) {
      state = `Not founded yet on this day, but on ${record.date(founded)}.`;
    } else if (died && screen.tick >= died) {
      state += ` Died on ${record.date(died)}.`;
    }
    const head = html`<h2>Colony ${id}</h2><p>${this.species(species)}</p><p>${state}</p>`;
    if (!last) {
      return head; // it died before the first day with all data
    }

    const events = [
      [founded, "Founded by a queen that found a nest site here"],
      [last.firstWorkers, "First workers"],
      [last.queenProduction, "First eggs that become queens"],
      [last.maleEggs, "The queen starts to lay male eggs"],
      [last.competitionPoint, "Competition point: workers compete with the queen, new eggs no longer develop"],
      [cuckoo, "A cuckoo bumblebee queen is in the nest"],
      [died, "The colony has died"],
    ]
      .filter(([tick]) => tick > 0)
      .sort((a, b) => a[0] - b[0]);
    const line = (key, name, digits = 0) => ({ name, digits, values: colonies.map((c) => c[key]) });
    const to = Math.max(founded + 180, died || record.latest);
    const marks = events.map(([tick]) => tick);
    const place = (title, unit, ...lines) => this.charts.place({ title, unit, lines, from, to, marks });
    return html`${head}
      ${now &&
      big([
        [colonySize(now), "bees with brood"],
        [now.workers, "workers"],
        [now.known.length, "known patches"],
      ])}
      ${now && now.queens === 0 && html`<p>No adult queen is in the colony.</p>`}
      ${place("Adults", "bees", line("workers", "Workers"), line("males", "Males"), line("queens", "Queens"))}
      ${place("Brood", "bees", line("eggs", "Eggs"), line("larvae", "Larvae"), line("pupae", "Pupae"))}
      ${cuckoo > 0 && place("Cuckoo bumblebees", "bees", line("cuckoos", "With brood"))}
      ${place("Energy store", "kJ", line("energy", "Store", 1), line("idealEnergy", "Aimed at", 1))}
      ${place("Pollen store", "g", line("pollen", "Store", 1), line("idealPollen", "Aimed at", 1))}
      <h3>Life of the colony</h3>
      <p class="soft">The dashed lines in the charts show these days.</p>
      <table><tbody>${events.map(
        ([tick, text]) => html`<tr class="link" data-tick="${tick}">
          <td><button type="button" data-tick="${tick}">${record.date(tick)}</button></td><td>${text}</td>
        </tr>`,
      )}</tbody></table>
      ${now && this.knownPatches(now)}`;
  }

  knownPatches(colony) {
    const { patches, habitats } = this.record.landscape(this.screen.tick);
    const known = [...colony.known].sort((a, b) => b[1] + b[2] - a[1] - a[2]);
    if (known.length === 0) {
      return html`<h3>Known flower patches</h3><p class="soft">Its bees know no patch on this day.</p>`;
    }
    return html`<h3>Bees that know a flower patch</h3>
      <table>
        <thead><tr><th>Patch</th><th class="number">For nectar</th><th class="number">For pollen</th></tr></thead>
        <tbody>${known.map(
          ([i, nectar, pollen]) => html`<tr class="link" data-patch="${i}">
            <td><button type="button" data-patch="${i}">${habitats[patches[i].habitat].name}</button></td>
            <td class="number">${number(nectar)}</td><td class="number">${number(pollen)}</td>
          </tr>`,
        )}</tbody>
      </table>`;
  }

  patch(index) {
    const { record, screen } = this;
    const { patches, habitats } = record.landscape(screen.tick);
    const patch = patches[index];
    const food = record.food(screen.tick);
    const flowers = patch.flowers
      .map((flower, i) => ({ ...flower, food: food.get(patch.first + i) }))
      .sort((a, b) => Boolean(b.food) - Boolean(a.food) || a.start - b.start);
    const open = flowers.filter((f) => f.food);
    const left = (name, key, max, unit) => {
      const now = sum(open.map((f) => f.food[key]));
      const full = sum(open.map((f) => f[max]));
      return html`<span>${name}</span>
        <span class="bar">${bar(0, full > 0 ? now / full : 0, `var(--${key})`)}</span>
        <b>${number(now, 1)} of ${number(full, 1)} ${unit}</b>`;
    };
    return html`<h2>${habitats[patch.habitat].name}</h2>
      <p>${hectares(patch)}, ${open.length} of ${flowers.length} flower species in flower.</p>
      <h3>Left at the end of the day</h3>
      ${open.length > 0
        ? html`<div class="rows">
            ${left("Nectar", "nectar", "nectarMax", "ml")}${left("Pollen", "pollen", "pollenMax", "g")}
          </div>`
        : html`<p class="soft">Nothing is in flower.</p>`}
      ${this.visitors(index)}
      <h3>Flowers through the year</h3>
      <div class="rows">${flowers.map((f) => this.flower(f))}</div>`;
  }

  // visitors lists the colonies whose bees know the patch.
  visitors(index) {
    const list = visibleColonies(this.record, this.screen)
      .map((c) => ({ c, known: c.known.find(([i]) => i === index) }))
      .filter(({ known }) => known)
      .sort((a, b) => b.known[1] + b.known[2] - a.known[1] - a.known[2]);
    if (list.length === 0) {
      return html`<h3>Bees that know this patch</h3><p class="soft">No colony knows it on this day.</p>`;
    }
    const all = (i) => number(sum(list.map(({ known }) => known[i])));
    return html`<h3>Bees that know this patch</h3>
      <table>
        <thead><tr>
          <th>Colony</th><th>Species</th><th class="number">For nectar</th><th class="number">For pollen</th>
        </tr></thead>
        <tbody>${list.map(
          ({ c, known }) => html`<tr class="link" data-colony="${c.id}">
            <td><button type="button" data-colony="${c.id}">${c.id}</button></td>
            <td>${this.species(c.species)}</td>
            <td class="number">${number(known[1])}</td><td class="number">${number(known[2])}</td>
          </tr>`,
        )}</tbody>
        <tfoot><tr>
          <th colspan="2">${list.length} ${list.length === 1 ? "colony" : "colonies"}</th>
          <th class="number">${all(1)}</th><th class="number">${all(2)}</th>
        </tr></tfoot>
      </table>`;
  }

  // flower shows when a flower species is in flower and what is left of it.
  flower({ name, start, stop, food }) {
    const day = dayOfYear(this.screen.tick);
    const colour = food ? "var(--open)" : "var(--closed)";
    return html`<span class="${food && "open"}">${name || "No flower species"}</span>
      <span class="bar" title="${date(start)} to ${date(stop)}">
        ${stop >= start && bar((start - 1) / daysPerYear, stop / daysPerYear, colour)}
        ${day > 0 && html`<u style="left:${((day - 0.5) / daysPerYear) * 100}%"></u>`}
      </span>
      <span>${food
        ? `${number(food.nectar, 1)} ml, ${number(food.pollen, 2)} g`
        : html`<small>from ${date(start)}</small>`}</span>`;
  }
}

function tip(title, rows) {
  return html`<b>${title}</b>${rows.map(([name, value]) => html`<span>${name} <em>${value}</em></span>`)}`;
}

// patchTip describes a flower patch under the pointer.
export function patchTip(record, screen, index) {
  const { patches, habitats } = record.landscape(screen.tick);
  const patch = patches[index];
  return tip(habitats[patch.habitat].name, [
    ["Area", hectares(patch)],
    ["In flower", `${record.inFlower(screen.tick)[index]} of ${patch.flowers.length} species`],
  ]);
}

// colonyTip describes a colony under the pointer.
export function colonyTip(record, screen, id) {
  const c = record.day(screen.tick).byId.get(id);
  const list = (...values) => values.map((v) => number(v)).join(", ");
  return tip(`Colony ${id}, ${c.species}`, [
    ["Workers, males, queens", list(c.workers, c.males, c.queens)],
    ["Eggs, larvae, pupae", list(c.eggs, c.larvae, c.pupae)],
    ...(c.cuckoos > 0 ? [["Cuckoo bumblebees", number(c.cuckoos)]] : []),
    ["Energy store", `${number(c.energy, 1)} of ${number(c.idealEnergy, 1)} kJ`],
    ["Pollen store", `${number(c.pollen, 1)} of ${number(c.idealPollen, 1)} g`],
  ]);
}

// chartTip gives the values of a chart at the tick under the pointer.
export function chartTip(record, { chart, tick }) {
  return tip(
    record.date(tick),
    chart.lines.map(({ name, values, digits }) => {
      const value = values[tick - chart.from];
      return [name, value === undefined ? "–" : number(value, digits)];
    }),
  );
}
