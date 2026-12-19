// randomOf returns random numbers that are the same for the same seed (mulberry32), so that going back in time shows the
// same again.
export function randomOf(seed) {
  let state = seed >>> 0;
  const uniform = () => {
    state = (state + 0x6d2b79f5) >>> 0;
    let t = state;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
  return { between: (from, to) => from + (to - from) * uniform() };
}

export const fraction = (x) => x - Math.floor(x);

export const mix = (a, b, t) => a + (b - a) * t;

// ease goes from 0 to 1 while t does, slowly at both ends.
export function ease(t) {
  const x = Math.min(Math.max(t, 0), 1);
  return x * x * (3 - 2 * x);
}
