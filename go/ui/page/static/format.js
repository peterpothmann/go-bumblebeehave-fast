// Text of the page: HTML, numbers and dates.

class Html {
  constructor(text) {
    this.text = text;
  }
}

const entities = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" };

function toHtml(value) {
  if (value instanceof Html) {
    return value.text;
  }
  if (Array.isArray(value)) {
    return value.map(toHtml).join("");
  }
  if (value === null || value === undefined || value === false) {
    return "";
  }
  return String(value).replace(/[&<>"']/g, (c) => entities[c]);
}

// html is the tag of a template with HTML. It escapes the values, except those made with html. Lists are joined, null
// and false are left out.
export function html(parts, ...values) {
  return new Html(parts.map((part, i) => (i === 0 ? part : toHtml(values[i - 1]) + part)).join(""));
}

const formats = [0, 1, 2].map(
  (digits) => new Intl.NumberFormat("en", { minimumFractionDigits: digits, maximumFractionDigits: digits }),
);

export function number(value, digits = 0) {
  return formats[digits].format(value);
}

export const daysPerYear = 365;

export const months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

// monthStarts holds the day of the year on which each month starts. The model year has no leap day.
export const monthStarts = [1, 32, 60, 91, 121, 152, 182, 213, 244, 274, 305, 335];

// dayOfYear is 1 to 365, 0 for tick 0, the state before the first day.
export function dayOfYear(tick) {
  return tick > 0 ? ((tick - 1) % daysPerYear) + 1 : 0;
}

export function year(tick) {
  return tick > 0 ? Math.floor((tick - 1) / daysPerYear) + 1 : 1;
}

// date writes a tick or a day of the year as "14 Jun".
export function date(tick) {
  if (tick <= 0) {
    return "Start";
  }
  const day = dayOfYear(tick);
  const month = monthStarts.findLastIndex((start) => start <= day);
  return `${day - monthStarts[month] + 1} ${months[month]}`;
}
