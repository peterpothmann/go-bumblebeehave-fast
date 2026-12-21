// Scenery draws what both scenes show: a meadow with flowers, cut open so that the soil and the nest in it can be seen.

import { ease, fraction, mix } from "./random.js";

export const colours = { queen: "var(--species-5)", worker: "var(--species-2)", male: "var(--species-1)" };

// The habitat types of the flower patches: the colour is that of the map of a run (habitat.go), flowers are the places
// [right of the middle, above the ground] of the flowers.
export const habitats = {
  Hedgerow: { colour: "#6f9a3c", flowers: [[-54, 32], [-27, 48], [2, 30], [28, 50], [55, 34]] },
  Grassland: { colour: "#a5c266", flowers: [[-44, 34], [-22, 62], [0, 46], [23, 70], [45, 38]] },
  Woodland: { colour: "#46805f", flowers: [[-62, 22], [-24, 28], [-8, 18], [24, 29], [62, 21]] },
};

export const batch = 12; // eggs that are laid together

// The ages [d] at which brood hatches, pupates and emerges at the earliest, for B. terrestris.
const female = { larva: 5, pupa: 13, adult: 24 }; // hatchingAgeMin, pupationAgeMin, emergenceAgeMin
export const ages = { worker: female, male: female, queen: { larva: 5, pupa: 17, adult: 32 } }; // queenPupationAgeMin, queenEmergenceAgeMin

export class Scenery {
  constructor(pen) {
    this.pen = pen;
  }

  // start clears the picture and sets the places: the ground (part of the height), the nest from left to right (parts of
  // the width) with the room below it [px], its way to the surface at hole (part of the width), and in the nest the rows
  // of brood. A row holds brood from the egg to the age days. start returns false if the picture is not visible.
  start({ ground, left, right, below, hole, rows, days }) {
    if (!this.pen.start("var(--sky)")) {
      return false;
    }
    const { clientWidth: width, clientHeight: height } = this.pen.canvas;
    Object.assign(this, { width, height, small: width < 600 });
    this.ground = Math.round(height * ground);
    this.nest = { left: left * width, right: right * width, top: this.ground + 24, bottom: height - below };
    this.hole = { x: hole * width, y: this.ground };
    const margin = this.small ? 8 : 26;
    const row = Math.min(((this.nest.bottom - this.nest.top) * 0.5) / rows, rows === 1 ? 92 : 68);
    this.days = days;
    this.brood = {
      left: this.nest.left + margin, right: this.nest.right - margin, top: this.nest.bottom - rows * row - 8, row,
    };
    const { ctx } = this.pen;
    ctx.textBaseline = "middle";
    ctx.fillStyle = this.pen.colour("var(--soil)");
    ctx.fillRect(0, this.ground, width, height - this.ground);
    ctx.fillStyle = this.pen.colour("var(--stem)");
    ctx.fillRect(0, this.ground - 3, width, 6);
    return true;
  }

  // label writes a text with a pale edge.
  label(text, x, y, { align = "center", size = 15, weight = 400, alpha = 1, colour = "var(--ink)" } = {}) {
    const { ctx } = this.pen;
    ctx.font = `${weight} ${this.small ? Math.min(size, 13) : size}px "Source Sans 3", sans-serif`;
    ctx.textAlign = align;
    ctx.globalAlpha = alpha;
    ctx.lineJoin = "round";
    ctx.lineWidth = 4;
    ctx.strokeStyle = this.pen.colour("var(--surface)");
    ctx.strokeText(text, x, y);
    ctx.fillStyle = this.pen.colour(colour);
    ctx.fillText(text, x, y);
    ctx.globalAlpha = 1;
  }

  cross(x, y, alpha = 1, size = 7) {
    if (alpha > 0) {
      this.pen.line(x - size, y - size, x + size, y + size, 3.5, "var(--error)", Math.min(alpha, 1));
      this.pen.line(x - size, y + size, x + size, y - size, 3.5, "var(--error)", Math.min(alpha, 1));
    }
  }

  // at returns the place right of the middle of the patch at x (part of the width) and above the ground. right and up are
  // in px of a large picture.
  at(x, right, up) {
    const size = this.small ? 0.6 : 1;
    return { x: x * this.width + right * size, y: this.ground - up * Math.min(size, this.ground / 130) };
  }

  // head returns the place of the flower i (0 to 4) of the patch.
  head({ x, habitat }, i) {
    return this.at(x, ...habitats[habitat].flowers[i]);
  }

  // patch draws a flower patch: a disc on the ground, yellow while in flower as on the map of a run, and its plants.
  // open is 0 (no flowers) to 1.
  patch(patch, open) {
    const { pen, ground } = this;
    const { x, habitat } = patch;
    const { colour } = habitats[habitat];
    const size = this.small ? 0.6 : 1;
    for (const [fill, alpha] of [[colour, 1], ["var(--flower)", 0.65 * open]]) {
      pen.ctx.globalAlpha = alpha;
      pen.ctx.fillStyle = pen.colour(fill);
      pen.ctx.beginPath();
      pen.ctx.ellipse(x * this.width, ground, 76 * size, 11 * size, 0, 0, 2 * Math.PI);
      pen.ctx.fill();
    }
    pen.ctx.globalAlpha = 1;
    if (habitat === "Hedgerow") {
      this.hedge(x);
    } else if (habitat === "Woodland") {
      this.trees(x);
    }
    for (let i = 0; i < 5; i++) {
      const at = this.head(patch, i);
      if (habitat === "Hedgerow") {
        this.flower(at.x, at.y, open); // on the bushes
        continue;
      }
      const top = mix(ground - 8 * size, at.y, 0.35 + 0.65 * open);
      pen.line(at.x, ground, at.x, top, 2, "var(--stem)");
      this.flower(at.x, top, open);
      pen.fillCircle(at.x, top, 1.5, "#a86a00");
    }
  }

  flower(x, y, open) {
    const petal = 5.5 * open * (this.small ? 0.7 : 1);
    if (petal === 0) {
      return;
    }
    for (let p = 0; p < 6; p++) {
      const angle = (p * Math.PI) / 3;
      this.pen.fillCircle(x + petal * Math.cos(angle), y + petal * Math.sin(angle), petal * 0.72, "var(--flower)");
    }
    this.pen.fillCircle(x, y, petal * 0.7, "#a86a00");
  }

  // hedge draws a row of dense bushes.
  hedge(x) {
    const { pen } = this;
    const [left, right] = [this.at(x, -66, 34), this.at(x, 66, 0)];
    pen.ctx.fillStyle = pen.colour("var(--hedge)");
    pen.ctx.fillRect(left.x, left.y, right.x - left.x, right.y - left.y);
    const unit = this.at(x, 1, 0).x - this.at(x, 0, 0).x;
    for (const [i, up] of [34, 42, 38, 45, 37, 41, 33].entries()) {
      const at = this.at(x, -60 + 20 * i, up);
      pen.fillCircle(at.x, at.y, 15 * unit, "var(--hedge)");
    }
    for (const [i, up] of [20, 30, 16, 27, 18, 29].entries()) {
      const at = this.at(x, -52 + 21 * i, up);
      pen.fillCircle(at.x, at.y, 6 * unit, "var(--hedge-light)");
    }
  }

  // trees draws three trees. Their flowers grow below them.
  trees(x) {
    const { pen } = this;
    const unit = this.at(x, 1, 0).x - this.at(x, 0, 0).x;
    for (const [right, up] of [[-46, 60], [46, 58], [0, 68]]) {
      const [foot, crown] = [this.at(x, right, 0), this.at(x, right, up)];
      pen.line(foot.x, foot.y, crown.x, crown.y, 7 * unit, "var(--trunk)");
      for (const [dx, dy] of [[-13, 6], [13, 6], [0, -6]]) {
        pen.fillCircle(crown.x + dx * unit, crown.y + dy * unit, 16 * unit, "var(--tree)");
      }
      pen.fillCircle(crown.x - 5 * unit, crown.y - 7 * unit, 7 * unit, "var(--tree-light)");
    }
  }

  // patchLabel writes above the patch at x its title, and below that who collects food there.
  patchLabel(x, title, who, alpha = 1) {
    const y = this.ground - (this.small ? 58 : 100);
    const at = x * this.width;
    this.label(title, at, y - (this.small ? 15 : 19), { size: 16, weight: 600, alpha });
    this.label(who, at, y, { size: 15, alpha });
  }

  // load draws the food that a bee of the size carries home.
  load(x, y, size, colour, alpha = 1) {
    this.pen.fillCircle(x - size * 0.25, y + size * 0.75, size * 0.5, "var(--head)", alpha);
    this.pen.fillCircle(x - size * 0.25, y + size * 0.75, size * 0.38, colour, alpha);
  }

  // bee draws a bee. size is half of her length.
  bee(x, y, size, caste, alpha = 1) {
    if (alpha <= 0) {
      return;
    }
    const { ctx } = this.pen;
    ctx.globalAlpha = alpha;
    ctx.fillStyle = this.pen.colour("var(--wing)");
    for (const side of [-1, 1]) {
      ctx.beginPath();
      ctx.ellipse(x + side * size * 0.35, y - size * 0.72, size * 0.6, size * 0.32, side * -0.7, 0, 2 * Math.PI);
      ctx.fill();
    }
    ctx.beginPath();
    ctx.ellipse(x, y, size, size * 0.66, 0, 0, 2 * Math.PI);
    ctx.fillStyle = this.pen.colour(colours[caste]);
    ctx.fill();
    ctx.beginPath();
    ctx.arc(x + size * 0.98, y - size * 0.05, size * 0.36, 0, 2 * Math.PI);
    ctx.fillStyle = this.pen.colour("var(--head)");
    ctx.fill();
    ctx.fillStyle = "#22262e";
    ctx.beginPath();
    for (const stripe of [-0.5, 0.08]) {
      ctx.rect(x + stripe * size, y - size * 0.58, size * 0.2, size * 1.16);
    }
    ctx.fill();
    ctx.globalAlpha = 1;
  }

  // chamber draws a hole in the soil with a way to the surface at x.
  chamber({ left, right, top, bottom }, x, alpha = 1) {
    const { ctx } = this.pen;
    ctx.globalAlpha = alpha;
    ctx.fillStyle = this.pen.colour("var(--chamber)");
    ctx.beginPath();
    ctx.roundRect(left, top, right - left, bottom - top, Math.min(22, (right - left) / 4));
    ctx.rect(x - 9, this.ground - 3, 18, top - this.ground + 6);
    ctx.fill();
    ctx.globalAlpha = 1;
  }

  // rowAt returns the top and the bottom of the boxes of a row of brood, below their titles.
  rowAt(row) {
    const top = this.brood.top + row * this.brood.row;
    return { top: top + 20, bottom: top + this.brood.row - 4 };
  }

  // broodRow draws a row in which the brood of the caste gets older from the left to the right.
  broodRow({ row = 0, caste = "worker", alpha = 1 } = {}) {
    const { ctx } = this.pen;
    const { top, bottom } = this.rowAt(row);
    const { larva, pupa, adult } = ages[caste];
    const boxes = [["Eggs", 0, larva], ["Larvae", larva, pupa], ["Pupae", pupa, adult]];
    for (const [name, from, to] of row === 0 ? boxes : boxes.slice(1)) {
      const [x0, x1] = [this.ageTo(from - 0.5), this.ageTo(to - 0.5)];
      ctx.globalAlpha = 0.28 * alpha;
      ctx.fillStyle = this.pen.colour(caste === "queen" ? colours.queen : "var(--wax)");
      ctx.beginPath();
      ctx.roundRect(x0 + 2, top, x1 - x0 - 4, bottom - top, 8);
      ctx.fill();
      ctx.globalAlpha = 1;
      this.label(name + (this.small ? "" : `, ${to - from} days`), (x0 + x1) / 2, top - 11, { size: 14, weight: 600, alpha });
    }
  }

  // ageTo returns the place [px] of brood with the age in a row.
  ageTo(age) {
    const { left, right } = this.brood;
    return mix(left, right, (age + 0.5) / (this.days + 1));
  }

  // cell draws a batch of brood: three eggs, a larva that grows, or a pupa. caste sets the development, shown the colour.
  // row can lie between two rows. size (0 to 1) is less for new eggs. cell returns the place.
  cell({ age, caste = "worker", shown = caste, row = 0, size = age / 0.4 }, alpha = 1) {
    const { pen } = this;
    const { ctx } = pen;
    const { top, bottom } = this.rowAt(row);
    const { larva, pupa } = ages[caste];
    const x = this.ageTo(age);
    const y = (top + bottom) / 2;
    const radius = Math.min((this.ageTo(1) - this.ageTo(0)) * 0.62, (bottom - top - 6) / 2, 15) * mix(0.4, 1, ease(size));
    const colour = colours[shown];
    pen.fillCircle(x, y, radius, "var(--surface)", alpha);
    pen.ring(x, y, radius, 2, "var(--wax)", alpha);
    if (age < larva) {
      for (const [dx, dy] of [[-0.38, 0.2], [0.38, 0.2], [0, -0.38]]) {
        pen.fillCircle(x + dx * radius, y + dy * radius, radius * 0.24, colour, alpha);
      }
    } else if (age < pupa) {
      const bend = radius * mix(0.28, 0.5, (age - larva) / (pupa - larva));
      ctx.beginPath();
      ctx.arc(x, y, bend, 0.6, 0.6 + 1.45 * Math.PI);
      ctx.globalAlpha = alpha;
      ctx.lineCap = "round";
      ctx.lineWidth = bend;
      ctx.strokeStyle = pen.colour(colour);
      ctx.stroke();
      ctx.lineCap = "butt";
      ctx.globalAlpha = 1;
    } else {
      pen.fillCircle(x, y, radius * 0.82, colour, alpha);
      for (const stripe of [-0.28, 0.28]) {
        pen.line(x + stripe * radius, y - radius * 0.7, x + stripe * radius, y + radius * 0.7, radius * 0.2, "var(--chamber)", alpha);
      }
    }
    return { x, y };
  }

  // spot returns the place of the adult bee i in the upper part of the nest, between from and to (parts of its width).
  // The bees are spread evenly.
  spot(i, from, to) {
    const { left, right, top } = this.nest;
    return {
      x: mix(left, right, mix(from, to, fraction(0.31 + i * 0.618034))),
      y: mix(top + (this.small ? 30 : 44), this.brood.top - (this.small ? 16 : 60), fraction(0.17 + i * 0.754878)),
    };
  }

  // flight returns the place after the part t of the way from a place in the nest through the hole to one outside.
  flight(from, to, t) {
    const way = ease(t);
    const { x, y } = this.hole;
    if (way < 0.4) {
      return { x: mix(from.x, x, way / 0.4), y: mix(from.y, y, way / 0.4) };
    }
    const out = (way - 0.4) / 0.6;
    return { x: mix(x, to.x, out), y: mix(y, to.y, out) - 26 * Math.sin(Math.PI * out) };
  }

  // badger draws a badger that stands at the place and looks to the left.
  badger(x, y) {
    const { pen } = this;
    const { ctx } = pen;
    const size = this.small ? 13 : 22;
    const oval = (dx, dy, width, height, turn, colour) => {
      ctx.fillStyle = colour;
      ctx.beginPath();
      ctx.ellipse(x + dx * size, y - dy * size, width * size, height * size, turn, 0, 2 * Math.PI);
      ctx.fill();
    };
    oval(1.3, 0.85, 1.5, 0.7, 0, "#7b7f88");
    for (const leg of [0.5, 2.1]) {
      pen.line(x + leg * size, y - size * 0.4, x + leg * size, y, size * 0.4, "#26282c");
    }
    oval(-0.2, 0.85, 0.85, 0.5, -0.15, "#ffffff");
    pen.line(x - size * 0.95, y - size * 0.72, x + size * 0.45, y - size, size * 0.26, "#26282c");
    pen.fillCircle(x - size, y - size * 0.7, size * 0.14, "#26282c");
    pen.fillCircle(x + size * 0.35, y - size * 1.35, size * 0.2, "#26282c");
  }
}
