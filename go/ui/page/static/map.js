// The map: flower patches, colonies and badgers on a canvas. Positions of the model are in metres, y upwards.

const ground = "#8c8c8c";
const border = "#3a4048";
const background = "#1d2024";
const text = "#e6e8eb";
const inFlower = "#f5b72a";
const cuckoo = "#e050e0";
const badger = "#303030";
const nest = "#c89b5a";

const minRadius = 3; // keeps tiny patches visible [px]
const newColonyDays = 3; // a colony has a ring for this many days after its foundation

function circle(ctx, x, y, radius) {
  ctx.beginPath();
  ctx.arc(x, y, radius, 0, 2 * Math.PI);
}

function fillCircle(ctx, x, y, radius, colour, alpha = 1) {
  circle(ctx, x, y, radius);
  ctx.globalAlpha = alpha;
  ctx.fillStyle = colour;
  ctx.fill();
  ctx.globalAlpha = 1;
}

function strokeCircle(ctx, x, y, radius, width, colour, alpha = 1) {
  circle(ctx, x, y, radius);
  ctx.globalAlpha = alpha;
  ctx.lineWidth = width;
  ctx.strokeStyle = colour;
  ctx.stroke();
  ctx.globalAlpha = 1;
}

// dimmed returns the colour #rrggbb at half its brightness.
function dimmed(colour) {
  const parts = [1, 3, 5].map((i) => parseInt(colour.slice(i, i + 2), 16) >> 1);
  return `rgb(${parts.join(" ")})`;
}

// drawNest draws a clump of three wax pots.
function drawNest(ctx, x, y, radius, colour) {
  const pot = radius * 0.55;
  ctx.beginPath();
  for (let i = 0; i < 3; i++) {
    const angle = (i * 2 * Math.PI) / 3 - Math.PI / 2; // 120° apart, the first on top
    const cx = x + 0.48 * radius * Math.cos(angle);
    const cy = y + 0.48 * radius * Math.sin(angle);
    ctx.moveTo(cx + pot, cy);
    ctx.arc(cx, cy, pot, 0, 2 * Math.PI);
  }
  ctx.fillStyle = colour;
  ctx.fill();
  ctx.lineWidth = 1.5;
  ctx.strokeStyle = background;
  ctx.stroke();
}

function drawBadger(ctx, x, y) {
  fillCircle(ctx, x, y, 6, badger);
  ctx.beginPath();
  ctx.moveTo(x, y - 5);
  ctx.lineTo(x, y + 5);
  ctx.lineWidth = 2;
  ctx.strokeStyle = text;
  ctx.stroke();
  strokeCircle(ctx, x, y, 6, 1.5, text);
}

function drawColony(ctx, x, y, colony, colour, tick) {
  // grows with the number of bees, brood included, up to 400 bees
  const radius = 3.5 + 6 * Math.sqrt(Math.min(colony.size, 400) / 400);
  if (tick - colony.founded <= newColonyDays) {
    strokeCircle(ctx, x, y, radius + 5, 2, inFlower);
  }
  if (colony.cuckooQueen) {
    strokeCircle(ctx, x, y, radius + 2.5, 2, cuckoo);
  }
  drawNest(ctx, x, y, radius, colour);
  if (colony.cuckooQueen) {
    fillCircle(ctx, x, y, Math.max(2, radius * 0.4), cuckoo);
  }
}

// drawScaleBar draws a bar with a round length in metres at the left end of the lower edge.
function drawScaleBar(ctx, left, bottom, scale) {
  const target = 120 / scale; // metres for about 120 px
  const power = 10 ** Math.floor(Math.log10(target));
  const metres = power * [5, 2, 1].find((f) => f * power <= target);
  const x = left + 14;
  const y = bottom - 18;
  const length = metres * scale;
  ctx.beginPath();
  ctx.moveTo(x, y - 5);
  ctx.lineTo(x, y);
  ctx.lineTo(x + length, y);
  ctx.lineTo(x + length, y - 5);
  ctx.lineWidth = 2;
  ctx.strokeStyle = text;
  ctx.stroke();
  ctx.font = "13px system-ui, sans-serif";
  ctx.fillStyle = text;
  ctx.fillText(metres >= 1000 ? `${metres / 1000} km` : `${metres} m`, x, y - 10);
}

// drawMap draws the landscape with the state of the day, as large as the canvas allows.
export function drawMap(canvas, landscape, state) {
  const width = canvas.clientWidth;
  const height = canvas.clientHeight;
  if (width === 0 || height === 0) {
    return;
  }
  const ratio = window.devicePixelRatio || 1;
  canvas.width = Math.round(width * ratio);
  canvas.height = Math.round(height * ratio);
  const ctx = canvas.getContext("2d");
  ctx.scale(ratio, ratio);

  const { minX, maxX, minY, maxY } = landscape.bounds;
  const scale = Math.min(width / (maxX - minX), height / (maxY - minY)); // pixels per metre
  const mapWidth = (maxX - minX) * scale;
  const mapHeight = (maxY - minY) * scale;
  const left = width - mapWidth; // at the right, so that the legend covers less of the map
  const top = (height - mapHeight) / 2;
  const toX = (x) => left + (x - minX) * scale;
  const toY = (y) => top + (maxY - y) * scale;

  ctx.fillStyle = ground;
  ctx.fillRect(left, top, mapWidth, mapHeight);
  ctx.save();
  ctx.beginPath();
  ctx.rect(left, top, mapWidth, mapHeight);
  ctx.clip();

  landscape.patches.forEach((patch, i) => {
    const x = toX(patch.x);
    const y = toY(patch.y);
    const radius = Math.max(patch.radius * scale, minRadius);
    fillCircle(ctx, x, y, radius, dimmed(patch.colour));
    if (state.inFlower[i] > 0) {
      fillCircle(ctx, x, y, radius, inFlower, 0.2 + (0.55 * state.inFlower[i]) / patch.layers);
    }
    strokeCircle(ctx, x, y, radius, 2, patch.colour);
  });
  for (const [x, y] of state.badgers) {
    strokeCircle(ctx, toX(x), toY(y), landscape.badgerRange * scale, 1, text, 0.3);
    drawBadger(ctx, toX(x), toY(y));
  }
  const colours = new Map(landscape.species.map((s) => [s.name, s.colour]));
  for (const colony of state.colonies) {
    drawColony(ctx, toX(colony.x), toY(colony.y), colony, colours.get(colony.species) ?? nest, state.tick);
  }
  drawScaleBar(ctx, left, top + mapHeight, scale);
  ctx.restore();

  ctx.lineWidth = 1;
  ctx.strokeStyle = border;
  ctx.strokeRect(left + 0.5, top + 0.5, mapWidth - 1, mapHeight - 1);
}

// symbol returns a canvas with a symbol of the map for the legend.
function symbol(draw) {
  const size = 20;
  const canvas = document.createElement("canvas");
  const ratio = window.devicePixelRatio || 1;
  canvas.width = canvas.height = size * ratio;
  canvas.style.width = canvas.style.height = `${size}px`;
  const ctx = canvas.getContext("2d");
  ctx.scale(ratio, ratio);
  draw(ctx, size / 2);
  return canvas;
}

// drawLegend fills the list with the symbols that the map shows.
export function drawLegend(list, landscape, state) {
  const rows = landscape.habitats.map((h) => [
    (ctx, c) => strokeCircle(ctx, c, c, 6, 2, h.colour),
    `${h.name} (${h.patches})`,
  ]);
  rows.push([
    (ctx, c) => {
      fillCircle(ctx, c, c, 6, inFlower, 0.75);
    },
    "in flower, the stronger, the more flower species",
  ]);
  if (landscape.species.length < 2) {
    rows.push([(ctx, c) => drawNest(ctx, c, c, 7, nest), "colony, larger with more bees"]);
  } else {
    for (const s of landscape.species) {
      rows.push([(ctx, c) => drawNest(ctx, c, c, 7, s.colour), `colony of ${s.name}`]);
    }
  }
  rows.push([
    (ctx, c) => {
      strokeCircle(ctx, c, c, 9, 1.5, inFlower);
      drawNest(ctx, c, c, 5, nest);
    },
    `founded in the last ${newColonyDays} days`,
  ]);
  if (state.colonies.some((c) => c.cuckooQueen)) {
    rows.push([
      (ctx, c) => drawColony(ctx, c, c, { size: 40, founded: -Infinity, cuckooQueen: true }, nest, 0),
      "with a cuckoo bumblebee queen",
    ]);
  }
  if (state.badgers.length > 0) {
    rows.push([(ctx, c) => drawBadger(ctx, c, c), "badger and the range it digs in"]);
  }
  const labels = rows.map(([, label]) => label).join("\n");
  if (list.dataset.labels === labels) {
    return; // shows these symbols already
  }
  list.dataset.labels = labels;
  list.replaceChildren(
    ...rows.map(([draw, label]) => {
      const item = document.createElement("li");
      item.append(symbol(draw), label);
      return item;
    }),
  );
}
