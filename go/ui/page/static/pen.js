// Pen draws simple shapes on a canvas in the colours of the page.

export class Pen {
  constructor(canvas) {
    this.canvas = canvas;
    this.ctx = canvas.getContext("2d");
    this.colours = new Map(); // CSS colour -> colour for the canvas
  }

  // start adapts the canvas to its size on the screen and fills it with the colour background. It returns false if the
  // canvas is not visible.
  start(background) {
    const { clientWidth: width, clientHeight: height } = this.canvas;
    if (width === 0 || height === 0) {
      return false;
    }
    const ratio = window.devicePixelRatio || 1;
    const [w, h] = [Math.round(width * ratio), Math.round(height * ratio)];
    if (this.canvas.width !== w || this.canvas.height !== h) {
      [this.canvas.width, this.canvas.height] = [w, h];
    }
    this.ctx.setTransform(ratio, 0, 0, ratio, 0, 0);
    this.ctx.fillStyle = this.colour(background);
    this.ctx.fillRect(0, 0, width, height);
    return true;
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

  // nest draws a clump of three wax pots.
  nest(x, y, radius, colour, alpha = 1) {
    const pot = radius * 0.58;
    this.ctx.beginPath();
    for (let i = 0; i < 3; i++) {
      const angle = (i * 2 * Math.PI) / 3 - Math.PI / 2; // 120° apart, the first on top
      const cx = x + 0.5 * radius * Math.cos(angle);
      const cy = y + 0.5 * radius * Math.sin(angle);
      this.ctx.moveTo(cx + pot, cy);
      this.ctx.arc(cx, cy, pot, 0, 2 * Math.PI);
    }
    this.ctx.globalAlpha = alpha;
    this.ctx.lineWidth = 3;
    this.ctx.strokeStyle = this.colour("var(--surface)");
    this.ctx.stroke();
    this.ctx.fillStyle = this.colour(colour);
    this.ctx.fill();
    this.ctx.globalAlpha = 1;
  }

  badger(x, y, alpha = 1) {
    this.fillCircle(x, y, 7, "#26282c", alpha);
    this.line(x, y - 6, x, y + 6, 3, "#ffffff", alpha);
    this.ring(x, y, 7, 1.5, "#ffffff", alpha);
  }
}
