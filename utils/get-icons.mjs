/**
 * Extracts Lucide SVG icons for inline use in infographic HTML.
 *
 * Usage:
 *   node get-icons.mjs wrench target eye users clock
 *   node get-icons.mjs --list              # list all available icon names
 *   node get-icons.mjs --search team       # search icon names
 *   node get-icons.mjs --json wrench target # output as JSON map
 *
 * Output: cleaned SVGs with width/height set to 20, ready to paste inline.
 */

import fs from "fs";
import path from "path";

// Resolve icons relative to the repo root (parent of utils/)
const REPO_ROOT = path.resolve(path.dirname(new URL(import.meta.url).pathname), "..");
const ICONS_DIR = path.join(REPO_ROOT, "node_modules/lucide-static/icons");

const args = process.argv.slice(2);

if (args.length === 0) {
  console.error("Usage: node get-icons.mjs [--list | --search <term> | --json] <icon-names...>");
  process.exit(1);
}

// --list: print all available icon names
if (args[0] === "--list") {
  const files = fs.readdirSync(ICONS_DIR).filter(f => f.endsWith(".svg"));
  files.forEach(f => console.log(f.replace(".svg", "")));
  process.exit(0);
}

// --search: find icons matching a term
if (args[0] === "--search") {
  const term = (args[1] || "").toLowerCase();
  const files = fs.readdirSync(ICONS_DIR).filter(f => f.endsWith(".svg"));
  const matches = files.filter(f => f.includes(term));
  if (matches.length === 0) {
    console.log(`No icons matching "${term}"`);
  } else {
    matches.forEach(f => console.log(f.replace(".svg", "")));
  }
  process.exit(0);
}

// --json mode
const jsonMode = args[0] === "--json";
const iconNames = jsonMode ? args.slice(1) : args;

function cleanSvg(raw, size = 20) {
  return raw
    // Remove license comment
    .replace(/<!--.*?-->\n?/s, "")
    // Remove class attribute
    .replace(/\s*class="[^"]*"/, "")
    // Remove xmlns (not needed when inlined in HTML)
    .replace(/\s*xmlns="[^"]*"/, "")
    // Set width/height
    .replace(/width="\d+"/, `width="${size}"`)
    .replace(/height="\d+"/, `height="${size}"`)
    // Collapse whitespace
    .replace(/\n\s*/g, " ")
    .trim();
}

const results = {};

for (const name of iconNames) {
  const filePath = path.join(ICONS_DIR, `${name}.svg`);
  if (!fs.existsSync(filePath)) {
    console.error(`Icon not found: ${name}`);
    continue;
  }
  const raw = fs.readFileSync(filePath, "utf-8");
  const cleaned = cleanSvg(raw);
  if (jsonMode) {
    results[name] = cleaned;
  } else {
    console.log(`<!-- ${name} -->`);
    console.log(cleaned);
    console.log();
  }
}

if (jsonMode) {
  console.log(JSON.stringify(results, null, 2));
}
