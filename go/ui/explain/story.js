// Story is the base of the scenes: steps that follow one another, each with a part of the time of the scene.
//
// A step has:
//   title, name       its title and, if that is long, a short one for the timeline
//   from, to          its part of the time of the scene, e.g. in days. The next step starts where it ends
//   seconds           how long it plays
//   show              the part of it (0 to 1) at which its event can be seen best
//   text, facts       what happens, and the rules of the model as [name, value]
//   procedure         the names of the NetLogo procedures
export class Story {
  constructor(steps) {
    this.steps = steps;
    this.starts = []; // of the steps [s]
    this.length = 0; // [s]
    for (const step of steps) {
      this.starts.push(this.length);
      this.length += step.seconds;
    }
    this.position = 0; // [s]
  }

  get index() {
    return this.starts.findLastIndex((start) => start <= this.position);
  }

  get step() {
    return this.steps[this.index];
  }

  // time is the time of the scene at the position.
  get time() {
    const { from, to, seconds } = this.step;
    return from + ((this.position - this.starts[this.index]) / seconds) * (to - from);
  }

  // progress goes from 0 to 1 with the same part for every step.
  get progress() {
    const i = this.index;
    return (i + (this.position - this.starts[i]) / this.steps[i].seconds) / this.steps.length;
  }

  // positionOf returns the position of a progress.
  positionOf(progress) {
    const at = Math.min(Math.max(progress, 0), 0.9999) * this.steps.length;
    const i = Math.floor(at);
    return this.starts[i] + (at - i) * this.steps[i].seconds;
  }

  // positionAt returns the position of a time of the scene.
  positionAt(time) {
    const i = Math.max(this.steps.findLastIndex((step) => step.from <= time), 0);
    const { from, to, seconds } = this.steps[i];
    return this.starts[i] + Math.min(Math.max((time - from) / (to - from), 0), 0.999) * seconds;
  }
}
