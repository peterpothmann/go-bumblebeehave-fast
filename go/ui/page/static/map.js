// The map: flower patches, colonies and badgers on a canvas. Positions of the model are in metres, y upwards.

import { number } from "./format.js";
import { colonySize } from "./record.js";

const minRadius = 3; // keeps tiny patches visible [px]
const newColonyDays = 3; // a colony has a ring for this many days after its foundation
const font = '14px "Source Sans 3", sans-serif';
const boldFont = `600 ${font}`;

// colonyRadius grows with the number of bees, brood included, up to 400 bees [px].
function colonyRadius(colony) {
  return 3.5 + 6 * Math.sqrt(Math.min(colonySize(colony), 400) / 400);
}

// LandMap draws the map and reports what the user does with it. handlers:
//   hover(target, event)  the pointer is over target
//   choose(target)        target was clicked
// A target is {colony: id}, {patch: index} or null.
export class LandMap {
  constructor(canvas, handlers) {
    this.canvas = canvas;
    this.ctx = canvas.getContext("2d");
    this.handlers = handlers;
    this.camera = null; // {x, y} in the centre of the canvas [m] and scale [px/m]
    this.record = null;
    this.colours = new Map(); // CSS colour -> colour for the canvas
    this.listen();
  }

  // colour resolves a CSS colour, which can be a variable, for the canvas.
  colour(css) {
    if (!this.colours.has(css)) {
      const probe = document.createElement("i");
      probe.style.color = css;
      document.body.append(probe);
      this.colours.set(css, getComputedStyle(probe).color);
      probe.remove();
    }
    return this.colours.get(css);
  }

  // recolour forgets the colours, after a change between the light and the dark page.
  recolour() {
    this.colours.clear();
  }

  toX(x) {
    return (x - this.camera.x) * this.camera.scale + this.canvas.clientWidth / 2;
  }

  toY(y) {
    return (this.camera.y - y) * this.camera.scale + this.canvas.clientHeight / 2;
  }

  // point returns the place in the landscape at the position [px].
  point([x, y]) {
    return {
      x: (x - this.canvas.clientWidth / 2) / this.camera.scale + this.camera.x,
      y: this.camera.y - (y - this.canvas.clientHeight / 2) / this.camera.scale,
    };
  }

  // fit shows the whole landscape.
  fit() {
    let [x0, x1, y0, y1] = [Infinity, -Infinity, Infinity, -Infinity];
    for (const p of this.landscape.patches) {
      [x0, x1] = [Math.min(x0, p.x - p.radius), Math.max(x1, p.x + p.radius)];
      [y0, y1] = [Math.min(y0, p.y - p.radius), Math.max(y1, p.y + p.radius)];
    }
    if (x0 > x1) {
      [x0, x1, y0, y1] = [0, 1000, 0, 1000]; // no patches
    }
    const { clientWidth: width, clientHeight: height } = this.canvas;
    // room for the legends at the left and the lower edge, on a small map only at the lower one [px]
    const left = width > 800 ? 160 : 0;
    const bottom = Math.min(110, height / 4);
    const scale = Math.min((width - left - 30) / (x1 - x0), (height - bottom - 30) / (y1 - y0));
    this.camera = { x: (x0 + x1) / 2 - left / 2 / scale, y: (y0 + y1) / 2 - bottom / 2 / scale, scale };
    this.minScale = scale / 3;
    this.fitted = true;
  }

  // resize adapts the map to a new size of the canvas. It keeps the part the user has chosen.
  resize() {
    if (this.fitted) {
      this.fit();
    }
  }

  // zoom changes the scale by factor, the place at position stays where it is.
  zoom(factor, position = [this.canvas.clientWidth / 2, this.canvas.clientHeight / 2]) {
    const before = this.point(position);
    this.camera.scale = Math.max(this.minScale, Math.min(this.camera.scale * factor, 20));
    const after = this.point(position);
    this.camera.x += before.x - after.x;
    this.camera.y += before.y - after.y;
    this.fitted = false;
    this.redraw();
  }

  circle(x, y, radius) {
    this.ctx.beginPath();
    this.ctx.arc(x, y, radius, 0, 2 * Math.PI);
  }

  fillCircle(x, y, radius, colour, alpha = 1) {
    this.circle(x, y, radius);
    this.ctx.globalAlpha = alpha;
    this.ctx.fillStyle = this.colour(colour);
    this.ctx.fill();
    this.ctx.globalAlpha = 1;
  }

  ring(x, y, radius, width, colour, alpha = 1) {
    this.circle(x, y, radius);
    this.ctx.globalAlpha = alpha;
    this.ctx.lineWidth = width;
    this.ctx.strokeStyle = this.colour(colour);
    this.ctx.stroke();
    this.ctx.globalAlpha = 1;
  }

  line(x0, y0, x1, y1, width, colour, alpha = 1) {
    this.ctx.beginPath();
    this.ctx.moveTo(x0, y0);
    this.ctx.lineTo(x1, y1);
    this.ctx.globalAlpha = alpha;
    this.ctx.lineWidth = width;
    this.ctx.strokeStyle = this.colour(colour);
    this.ctx.stroke();
    this.ctx.globalAlpha = 1;
  }

  // plate writes text on a small plate around x, y.
  plate(text, x, y) {
    const box = this.plateBox(text, x, y);
    this.ctx.globalAlpha = 0.9;
    this.ctx.fillStyle = this.colour("var(--surface)");
    this.ctx.fillRect(box.x0, box.y0, box.x1 - box.x0, box.y1 - box.y0);
    this.ctx.globalAlpha = 1;
    this.ctx.textAlign = "center";
    this.ctx.textBaseline = "middle";
    this.ctx.fillStyle = this.colour("var(--ink)");
    this.ctx.fillText(text, x, y);
  }

  plateBox(text, x, y) {
    this.ctx.font = boldFont;
    const half = this.ctx.measureText(text).width / 2 + 4;
    return { x0: x - half, x1: x + half, y0: y - 10, y1: y + 10 };
  }

  // drawNest draws a clump of three wax pots.
  drawNest(x, y, radius, colour) {
    const pot = radius * 0.58;
    this.ctx.beginPath();
    for (let i = 0; i < 3; i++) {
      const angle = (i * 2 * Math.PI) / 3 - Math.PI / 2; // 120° apart, the first on top
      const cx = x + 0.5 * radius * Math.cos(angle);
      const cy = y + 0.5 * radius * Math.sin(angle);
      this.ctx.moveTo(cx + pot, cy);
      this.ctx.arc(cx, cy, pot, 0, 2 * Math.PI);
    }
    this.ctx.lineWidth = 3;
    this.ctx.strokeStyle = this.colour("var(--surface)");
    this.ctx.stroke();
    this.ctx.fillStyle = this.colour(colour);
    this.ctx.fill();
  }

  // drawRange draws the foraging range around a place.
  drawRange({ x, y }) {
    const radius = this.record.info.foragingRange * this.camera.scale;
    this.fillCircle(this.toX(x), this.toY(y), radius, "var(--ink)", 0.05);
    this.ctx.setLineDash([6, 5]);
    this.ring(this.toX(x), this.toY(y), radius, 1.5, "var(--ink)");
    this.ctx.setLineDash([]);
    this.plate(`${number(this.record.info.foragingRange)} m`, this.toX(x), Math.max(this.toY(y) - radius, 14));
  }

  // drawFlows draws lines between colonies and patches whose width shows the number of bees that know the patch. flows:
  // {from, to, nectar, pollen}. It returns the strongest lines for drawFlowLabels.
  drawFlows(flows) {
    const lines = flows
      .flatMap(({ from, to, nectar, pollen }) => [
        { from, to, bees: nectar, side: -1, colour: "var(--nectar)" },
        { from, to, bees: pollen, side: 1, colour: "var(--pollen)" },
      ])
      .filter((l) => l.bees > 0)
      .sort((a, b) => a.bees - b.bees);
    const most = lines.at(-1)?.bees ?? 1;
    for (const { from, to, bees, side, colour } of lines) {
      const [x0, y0, x1, y1] = [this.toX(from.x), this.toY(from.y), this.toX(to.x), this.toY(to.y)];
      const length = Math.hypot(x1 - x0, y1 - y0) || 1;
      const width = 1.5 + (6 * bees) / most;
      const shift = side * (width / 2 + 1); // nectar and pollen side by side
      const [dx, dy] = [(-(y1 - y0) / length) * shift, ((x1 - x0) / length) * shift];
      this.line(x0 + dx, y0 + dy, x1 + dx, y1 + dy, width, colour, 0.45 + (0.5 * bees) / most);
    }
    return lines.slice(-5).reverse();
  }

  // drawFlowLabels writes the number of bees on the lines, each where it covers no other number.
  drawFlowLabels(lines) {
    const taken = [];
    for (const { from, to, bees } of lines) {
      for (const part of [0.55, 0.7, 0.4, 0.85, 0.3, 0.95]) {
        const x = this.toX(from.x + (to.x - from.x) * part);
        const y = this.toY(from.y + (to.y - from.y) * part);
        const box = this.plateBox(number(bees), x, y);
        if (!taken.some((t) => t.x0 < box.x1 && box.x0 < t.x1 && t.y0 < box.y1 && box.y0 < t.y1)) {
          taken.push(box);
          this.plate(number(bees), x, y);
          break;
        }
      }
    }
  }

  // drawPatches draws the flower patches. Pale are those outside of the foraging range around the place centre and those
  // of other habitat types than the one with the index habitat, if there is a centre or habitat. marked is the index of
  // the patch with a ring.
  drawPatches(inFlower, { centre, habitat, marked }) {
    const { patches, habitats } = this.landscape;
    const { foragingRange } = this.record.info;
    const isPale = (p) =>
      (centre && Math.hypot(p.x - centre.x, p.y - centre.y) > foragingRange) ||
      (habitat !== null && p.habitat !== habitat);
    patches.forEach((patch, i) => {
      const [x, y] = [this.toX(patch.x), this.toY(patch.y)];
      const radius = Math.max(patch.radius * this.camera.scale, minRadius);
      const alpha = isPale(patch) ? 0.3 : 1;
      const { colour } = habitats[patch.habitat];
      this.fillCircle(x, y, radius, colour, 0.45 * alpha);
      if (inFlower[i] > 0) {
        this.fillCircle(x, y, radius, "var(--flower)", (0.25 + (0.6 * inFlower[i]) / patch.flowers.length) * alpha);
      }
      this.ring(x, y, radius, 2.5, colour, alpha);
      if (i === marked) {
        this.ring(x, y, radius + 3, 2.5, "var(--ink)");
      }
    });
  }

  drawBadger(x, y) {
    this.ring(x, y, this.record.info.badgerRange * this.camera.scale, 1.5, "var(--ink)", 0.5);
    this.fillCircle(x, y, 7, "#26282c");
    this.line(x, y - 6, x, y + 6, 3, "#ffffff");
    this.ring(x, y, 7, 1.5, "#ffffff");
  }

  drawColony(colony, tick, { marked, dimmed }) {
    const [x, y, radius] = [this.toX(colony.x), this.toY(colony.y), colonyRadius(colony)];
    const alpha = dimmed ? 0.45 : 1;
    if (colony.cuckooQueen) {
      this.ring(x, y, radius + 4, 2.5, "var(--cuckoo)", alpha);
    }
    if (tick - colony.founded < newColonyDays) {
      this.ring(x, y, radius + 8, 2, "var(--nectar)", alpha);
    }
    if (marked) {
      this.ring(x, y, radius + 6, 3, "var(--ink)");
    }
    this.ctx.globalAlpha = alpha;
    this.drawNest(x, y, radius, this.record.colour(colony.species));
    this.ctx.globalAlpha = 1;
  }

  // drawScaleBar draws a bar with a round length at the lower right.
  drawScaleBar() {
    const target = 120 / this.camera.scale; // metres for about 120 px
    const power = 10 ** Math.floor(Math.log10(target));
    const metres = power * [5, 2, 1].find((f) => f * power <= target);
    const right = this.canvas.clientWidth - 16;
    const left = right - metres * this.camera.scale;
    const y = this.canvas.clientHeight - 18;
    this.ctx.beginPath();
    this.ctx.moveTo(left, y - 5);
    this.ctx.lineTo(left, y);
    this.ctx.lineTo(right, y);
    this.ctx.lineTo(right, y - 5);
    this.ctx.lineWidth = 2;
    this.ctx.strokeStyle = this.colour("var(--ink)");
    this.ctx.stroke();
    this.ctx.font = font;
    this.ctx.textAlign = "right";
    this.ctx.textBaseline = "alphabetic";
    this.ctx.fillStyle = this.colour("var(--ink)");
    this.ctx.fillText(metres >= 1000 ? `${metres / 1000} km` : `${metres} m`, right, y - 9);
  }

  // draw shows the day screen.tick of the record. screen also holds the selected and the hovered target, the hidden
  // species and the habitat type to point out.
  draw(record, screen) {
    const { clientWidth: width, clientHeight: height } = this.canvas;
    if (width === 0 || height === 0) {
      return;
    }
    this.record = record;
    this.screen = screen;
    this.landscape = record.landscape(screen.tick);
    if (!this.camera) {
      this.fit();
    }
    const ratio = window.devicePixelRatio || 1;
    const [w, h] = [Math.round(width * ratio), Math.round(height * ratio)];
    if (this.canvas.width !== w || this.canvas.height !== h) {
      [this.canvas.width, this.canvas.height] = [w, h];
    }
    this.ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
    this.ctx.fillStyle = this.colour("var(--ground)");
    this.ctx.fillRect(0, 0, width, height);

    const day = record.day(screen.tick);
    const { hover, selected } = screen;
    this.visible = day.colonies.filter((c) => !screen.hidden.has(c.species));
    // the colony or patch in focus: the hovered one, else the selected one
    const focus = hover ?? selected;
    const colony = day.byId.get(focus?.colony);
    const patch = focus?.patch;
    const { patches } = this.landscape;

    const inFlower = record.inFlower(screen.tick);
    this.drawPatches(inFlower, { centre: colony, habitat: screen.habitat, marked: patch });
    let lines = [];
    if (colony) {
      this.drawRange(colony);
      lines = this.drawFlows(
        colony.known.map(([i, nectar, pollen]) => ({ from: colony, to: patches[i], nectar, pollen })),
      );
    } else if (patch !== undefined) {
      lines = this.drawFlows(
        this.visible.flatMap((c) =>
          c.known
            .filter(([i]) => i === patch)
            .map(([, nectar, pollen]) => ({ from: patches[patch], to: c, nectar, pollen })),
        ),
      );
    }
    for (const [x, y] of day.badgers) {
      this.drawBadger(this.toX(x), this.toY(y));
    }
    for (const c of this.visible) {
      this.drawColony(c, screen.tick, { marked: c === colony, dimmed: colony && c !== colony });
    }
    this.drawFlowLabels(lines);
    this.drawScaleBar();
  }

  redraw() {
    if (this.record) {
      this.draw(this.record, this.screen);
    }
  }

  // find returns the target at the position: the nearest colony, else the smallest patch, or null.
  find([x, y]) {
    let best = null;
    let nearest = Infinity;
    for (const c of this.visible) {
      const distance = Math.hypot(this.toX(c.x) - x, this.toY(c.y) - y);
      if (distance < Math.max(11, colonyRadius(c) + 3) && distance < nearest) {
        best = { colony: c.id };
        nearest = distance;
      }
    }
    if (best) {
      return best;
    }
    // the patches are sorted by size, the last one found is the smallest
    const index = this.landscape.patches.findLastIndex((p) => {
      const radius = Math.max(p.radius * this.camera.scale, minRadius + 2) + 2;
      return Math.hypot(this.toX(p.x) - x, this.toY(p.y) - y) <= radius;
    });
    return index < 0 ? null : { patch: index };
  }

  listen() {
    const { canvas, handlers } = this;
    const pointers = new Map(); // pressed pointers -> position
    let moved = 0; // way since the first one was pressed [px]
    let spread = 0; // distance between two fingers [px]
    const position = (event) => {
      const box = canvas.getBoundingClientRect();
      return [event.clientX - box.left, event.clientY - box.top];
    };
    const release = (event) => {
      pointers.delete(event.pointerId);
      spread = 0;
    };
    canvas.addEventListener("pointerdown", (event) => {
      if (this.record && event.button === 0) {
        canvas.setPointerCapture(event.pointerId);
        pointers.set(event.pointerId, position(event));
        if (pointers.size === 1) {
          moved = 0;
        }
      }
    });
    canvas.addEventListener("pointermove", (event) => {
      if (!this.record) {
        return;
      }
      const at = position(event);
      const before = pointers.get(event.pointerId);
      if (!before) {
        const target = this.find(at);
        canvas.classList.toggle("target", target !== null);
        handlers.hover(target, event);
        return;
      }
      pointers.set(event.pointerId, at);
      if (pointers.size > 1) {
        const [a, b] = [...pointers.values()];
        const distance = Math.hypot(a[0] - b[0], a[1] - b[1]);
        if (spread) {
          this.zoom(distance / spread, [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2]);
        }
        spread = distance;
        moved = Infinity;
        return;
      }
      moved += Math.hypot(at[0] - before[0], at[1] - before[1]);
      if (moved > 5) {
        this.camera.x -= (at[0] - before[0]) / this.camera.scale;
        this.camera.y += (at[1] - before[1]) / this.camera.scale;
        this.fitted = false;
        handlers.hover(null, event); // draws the map
      }
    });
    canvas.addEventListener("pointerup", (event) => {
      const clicked = pointers.has(event.pointerId) && moved <= 5;
      release(event);
      if (!clicked) {
        return;
      }
      handlers.choose(this.find(position(event)));
    });
    canvas.addEventListener("pointercancel", release);
    canvas.addEventListener("pointerleave", (event) => {
      if (this.record) {
        handlers.hover(null, event);
      }
    });
    canvas.addEventListener(
      "wheel",
      (event) => {
        event.preventDefault();
        if (this.record) {
          this.zoom(Math.exp(-event.deltaY / 500), position(event));
        }
      },
      { passive: false },
    );
  }
}
