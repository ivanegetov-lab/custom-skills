---
name: visualize-infographic
description: Generate a branded LinkedIn infographic as a self-contained HTML file. Use when the user wants to create an infographic, visual framework, numbered list, reference guide, or comparison table for LinkedIn. Triggers on requests like "create an infographic", "make a visual for LinkedIn", "turn this into an infographic", "visualize this framework". For the centerpiece layout hero silhouette, supports two commission paths — a Gemini MD prompt file (manual) or direct codex CLI image-gen (automated). Respects "run codex" / "use codex image gen" to trigger the automated path.
argument-hint: "[--layout framework-grid|staircase|reference-table|magazine|cheat-sheet|progression|flow-diagram|centerpiece] [--card-style three-section|title-body-tip|numbered-steps|visualized-card] [--visual bar-chart|mockup|config-block|stat-bar|chat-bubble] [--sections what-how-best|why-apply-mistake|what-why-action] [--columns 2|3] [--levels 2-5] [--highlight 'words'] [--subtitle 'text'] [--hero-icon 'name'] [--include-checklist] [--include-hero] [--footer-cta 'text'] <content>"
allowed-tools: Bash, Read, Write, Glob, Grep, Edit
---

Generate a branded LinkedIn infographic as a self-contained HTML file. The HTML uses the user's personal brand (warm cream, coral accent, DM Serif Display + Inter) and is ready to open in a browser and screenshot.

## CRITICAL DESIGN CONSTRAINT

**The infographic must be sized for LinkedIn in PORTRAIT orientation.** Standard sizes used by top creators (Josh Sanders, Chris Donnelly):
- **1080 × 1350px** (4:5) — displays fully without "see more". Use for 4-6 sections.
- **1080 × 1500-1920px** (taller portrait) — use for 7-9 sections. This is what most top creators use. LinkedIn shows with a "see more" tap but users are used to this.

The infographic must FILL the vertical space — not be squat/short. Use the height for readable fonts, generous padding, and breathing room. **Never cram content small to fit a short height.** If you have 8 sections, go tall (1500-1920px) with large readable fonts rather than squeezing into 1350px with tiny text.

**READABILITY IS PARAMOUNT.** Match the font sizes of top LinkedIn creators:
- Title: 60-65px serif
- Card titles: 24-26px serif
- Body text: 14-15px sans-serif
- Label badges: 10-11px
- Best practice / callout text: 13px

These sizes are NON-NEGOTIABLE. If content doesn't fit at these sizes, reduce the amount of text or drop optional sections (checklist, subtitle) — never shrink the fonts.

Additional design rules:
- **No subtitle by default** — most top creators don't use them. Only add if explicitly requested.
- Sub-section text should be 1-2 sentences MAX
- Use numbered steps (① ② ③) for "How to implement" sections
- Each card gets 3 sub-sections: "What it is" + "How to implement" (with numbered steps) + "Best practice" callout
- **Mostly 2-column rows** — only use ONE 3-column row per infographic for variety. Too many 3-col rows makes the image too short/squat.
- Use a **full-width card** for the last section as a "closer" with a different format (e.g., inline-badges)
- End with a **dark quote bar** before the footer for a strong visual close
- The last element before footer should always be a dark-background element (quote or closer)

## Usage

- `/visualize-infographic The 5 pillars of operational excellence` — default framework-grid
- `/visualize-infographic --layout staircase How to build a maintenance program in 6 steps`
- `/visualize-infographic --layout reference-table --columns 3 Claude features comparison`
- `/visualize-infographic --layout magazine --card-style three-section --sections why-apply-mistake Content about maintenance systems`
- `/visualize-infographic --highlight "Don't Mean" --subtitle "Most PM checklists are broken" --include-checklist Content here`
- `/visualize-infographic --layout cheat-sheet The Complete Guide to CMMS Implementation`
- `/visualize-infographic --layout progression --levels 3 How maintenance managers evolve from reactive to predictive`
- `/visualize-infographic --layout flow-diagram 4 emails every maintenance manager should send to execs`
- `/visualize-infographic --layout centerpiece --hero-icon user 7 things your maintenance team wishes you knew`
- `/visualize-infographic --card-style visualized-card --visual bar-chart 5 habits that slash your maintenance backlog`

## Arguments

The argument string is available as `$ARGUMENTS`. Parse it according to these rules:

### Flags (all optional)

| Flag | Default | Description |
|------|---------|-------------|
| `--layout L` | `framework-grid` | Overall layout: `framework-grid`, `staircase`, `reference-table`, `magazine`, `cheat-sheet`, `progression`, `flow-diagram`, `centerpiece` |
| `--card-style S` | `three-section` | Card internal structure: `three-section`, `title-body-tip`, `numbered-steps`, `arrow-bullets`, `inline-badges`, `definition-list`, `visualized-card` |
| `--visual V` | `bar-chart` | Visual variant for `visualized-card`: `bar-chart`, `mockup`, `config-block`, `stat-bar`, `chat-bubble` |
| `--sections P` | `what-how-best` | Label pattern for three-section cards: `what-how-best`, `why-apply-mistake`, `what-why-action` |
| `--columns N` | auto (3 for ≤9, 4 for 10+) | Grid columns for framework-grid |
| `--levels N` | `3` | Number of levels for progression layout (2-5) |
| `--hero-icon N` | `user-circle` | Lucide icon name used as the central hero silhouette for `centerpiece` layout |
| `--title T` | (auto from content) | Main title text |
| `--highlight H` | (none) | Word(s) in title to highlight with accent background |
| `--subtitle S` | (none) | Italic subtitle below title |
| `--include-checklist` | `false` | Add dark-background checklist section at bottom |
| `--include-hero` | `false` | Add hero image slot |
| `--footer-cta T` | `Follow` | CTA button text in footer |
| `--output DIR` | `./` | Output directory for HTML file |

### Everything else is the content

After extracting flags, join the remaining text as the content to visualize.

## Brand Tokens (hardcoded)

These are ALWAYS used. Never change them.

```
BRAND:
  bg: "#EDEBE6"
  dark: "#2D2D2D"
  accent: "#F06050"
  cardBg: "#1A1A1A"
  cardText: "#F0EDE8"
  white: "#FFFFFF"
  muted: "#5A5A5A"
  lightBorder: "#D5D3CE"
  sectionBg: "#E3E1DC"

FONTS:
  display: "'DM Serif Display', Georgia, serif"
  body: "'Inter', sans-serif"

AUTHOR:
  name: "Ivan Getov"
  tagline: "I help plants and manufacturing teams perform better\nby fixing the system, not blaming the people."
  photoUrl: "../profile.png"  # HTML lives in infographics/, so reference goes up one dir

WIDTH: 1197px
MAX HEIGHT: ~1500px (tall portrait, matches top LinkedIn creators)
```

## SVG Icons — Dynamic from Lucide (1,900+ icons)

Every card MUST have an icon. Icons are sourced from the **Lucide** icon library (1,900+ clean line-art icons) installed at:
`/Users/igetov/Tools/life-os/Learning Infographic/node_modules/lucide-static/icons/`

**Folder layout (IMPORTANT — changed 2026-04-19):** The Learning Infographic project now uses a clean subfolder structure. HTML files live in `infographics/`, scripts live in `scripts/`, shared resources (`icons/`, `profile.png`, `node_modules/`) stay at project root. That means generated HTML references resources via `../` (one directory up from `infographics/`).

**Place each icon in the top-right of each card** using `<img>` tags pointing to `../icons/`:

```html
<img src="../icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">
```

Icons are **56px × 56px** at **opacity 0.3** for simple Lucide line-art icons. The `onerror` handler hides the icon gracefully if the file doesn't exist.

**Custom numbered SVG icons:** When the user provides custom SVGs named `1.svg`, `2.svg`, `3.svg`, etc. (one per card), reference them by number and apply a CSS color filter to tint to brand coral plus higher opacity for better visibility:

```html
<img src="../icons/[N].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.7;filter:brightness(0) saturate(100%) invert(43%) sepia(79%) saturate(600%) hue-rotate(323deg) brightness(103%) contrast(92%);" onerror="this.style.display='none'">
```

- **Simple Lucide line icons:** `opacity:0.3`, no filter (they render as dark gray by default)
- **Custom detailed illustrations (filled SVGs):** `opacity:0.7`, coral filter above — the filter converts black fill to `#F06050`

**Custom icons:** The user can drop any SVG into the `icons/` folder and it will be picked up automatically by filename.

**Default icons:** Lucide SVGs are copied to the `icons/` folder as defaults. Run this from project root to populate defaults for any icon:
```bash
cp "node_modules/lucide-static/icons/[name].svg" "icons/[name].svg"
```

### How to get icon SVGs

Use the `get-icons.mjs` utility in the Learning Infographic project. It now lives in `scripts/`:

```bash
# Get SVG markup for specific icons (cleaned, 20x20, ready to inline)
cd "/Users/igetov/Tools/life-os/Learning Infographic"
node scripts/get-icons.mjs wrench target eye users clock

# Search for icons by keyword
node scripts/get-icons.mjs --search shield
node scripts/get-icons.mjs --search chart
node scripts/get-icons.mjs --search factory

# Get as JSON map (useful for bulk extraction)
node scripts/get-icons.mjs --json wrench target eye users
```

**During HTML generation, you MUST:**
1. Decide which icon names to use for each section (see guide below)
2. Run `node scripts/get-icons.mjs --json [icon1] [icon2] ...` to get all SVG markup at once
3. Inline the SVGs directly into the HTML

### Icon selection guide — match icons to content keywords:

| Content topic | Lucide icon name(s) |
|--------------|-------------------|
| simplicity / reduce / cut | `scissors`, `filter`, `minimize-2` |
| standards / rules / visible | `eye`, `flag`, `book-open`, `file-check` |
| team / people / hire | `users`, `user-plus`, `user-check`, `hand-helping` |
| time / urgency / speed | `clock`, `timer`, `pause`, `gauge` |
| improvement / growth | `trending-up`, `arrow-up-right`, `sprout` |
| accountability / ownership | `link`, `shield`, `hand-metal`, `scale` |
| feedback / loop / iterate | `repeat`, `refresh-cw`, `message-circle`, `rotate-ccw` |
| culture / foundation | `anchor`, `heart`, `building`, `landmark` |
| inspect / search / audit | `search`, `scan`, `magnifying-glass` |
| document / checklist | `clipboard`, `clipboard-check`, `file-text`, `list-checks` |
| warning / risk / failure | `alert-triangle`, `alert-circle`, `shield-alert`, `siren` |
| success / achieve | `check-circle`, `award`, `trophy`, `medal`, `star` |
| idea / innovation | `lightbulb`, `lamp`, `sparkles`, `brain` |
| data / metrics / analytics | `bar-chart`, `chart-line`, `chart-bar`, `activity` |
| tools / maintenance / repair | `wrench`, `hammer`, `settings`, `cog`, `factory` |
| direction / strategy | `compass`, `map`, `route`, `navigation` |
| protect / safety / security | `shield`, `shield-check`, `lock`, `hard-hat` |
| energy / power / impact | `zap`, `bolt`, `flame`, `rocket` |
| money / cost / revenue | `dollar-sign`, `coins`, `wallet`, `piggy-bank` |
| communication / connect | `message-square`, `phone`, `radio`, `megaphone` |
| learning / education | `graduation-cap`, `book`, `pen-tool`, `notebook` |
| process / workflow / system | `git-branch`, `workflow`, `layers`, `network` |
| comparison / contrast | `columns`, `split`, `diff`, `arrows-left-right` |

Browse all 1,900+ icons: search with `node get-icons.mjs --search <keyword>`

## Steps

### Step 1: Validate content

- If no content is provided, ask the user what they want to turn into an infographic and stop.
- Report: `Generating self-contained HTML infographic...`

### Step 2: Analyze the content

Before generating HTML, deeply analyze the input to extract structure. Write out the analysis explicitly.

1. **Title**: Compelling title (under 60 characters)
2. **Highlight Word(s)**: 1-3 words for accent background
3. **Subtitle**: 1 sentence supporting line
4. **Section count** → determines column count:
   - 3-4 sections → 2 columns
   - 5-9 sections → 3 columns
   - 10-12 sections → 4 columns
5. **Sections**: For each section extract:
   - **Number**: Sequential identifier
   - **Title**: 2-4 words
   - **Icon**: Select from SVG library above
   - **Sub-section 1** (What/Why/What): 1-2 sentences MAX
   - **Sub-section 2** (How/Apply/Why): 1-2 sentences MAX
   - **Sub-section 3** (Best practice/Mistake/Action): 1 sentence MAX (this goes in the callout)
6. **Checklist items** (if --include-checklist): 6-8 SHORT items (under 50 characters each)
7. **Grid plan**: Based on section count, plan which grid pattern to use (see Visual Variety section). Assign card styles to each row:
   - 2-column rows → `three-section` or `definition-list` (full detail)
   - 3-column rows → `arrow-bullets` or `inline-badges` (compact)
   - Full-width → `quote`, `comparison`, or `callout`
   - Plan which card style each section uses — **no two adjacent cards should use the same style if possible**

**CRITICAL**: Keep all text CONCISE. If the original content has long paragraphs, distill them to their essence. Each sub-section should be 1-2 sentences. The callout (sub-section 3) should be 1 punchy sentence. This is a cheat sheet, not an essay.

#### If `--layout cheat-sheet`:

Extract 8-15 mini-sections from the content. For each section:
- **Title**: 2-5 words (category name)
- **Card style**: Pick from existing card templates (three-section, arrow-bullets, inline-badges, definition-list). Vary styles across sections.
- **Card variant**: primary (white), dark (#1A1A1A), or muted (#E3E1DC). Use primary for most, dark for 1-2 key sections, muted for 1-2 secondary.
- **Content type**: numbered list, bullet points, paragraph, or key-value pairs
- **Grid span**: 1 (standard) or 2 (wide) columns. Plan an irregular grid where some sections span 2 cols.
- **Items**: 3-8 short items per section (each under 80 characters)
- **Icon**: Lucide icon name for the card

Plan the grid layout: use a 3-column CSS grid where sections can span 1-2 columns. Aim for visual variety. Place wider sections (2-col span) strategically to break up the grid rhythm. Group related sections near each other. Use section heading dividers to separate logical categories.

#### If `--card-style visualized-card`:

Extract 3-5 sections. For each section:
- **Title**: 2-3 words (punchy)
- **Hook line**: 1 sentence that sets up why this matters (≤80 chars)
- **Visual variant** (choose per card OR use the flag default):
  - `bar-chart` → 3-4 labeled horizontal bars showing a comparison or breakdown. Supply: `bars: [{label, value, color}]`. Values can be raw numbers or percentages; the longest bar fills 100% of the track. Use coral for emphasis, dark for neutral, muted for deemphasis.
  - `mockup` → miniature UI (toggle rows, chat bubble, search bar, config editor). Supply: `mockupType: toggles|chat|search|inputs` and 2-4 rows of content.
  - `config-block` → terminal/editor style window with `key: value` lines. Supply: `lines: [{key, value}]`. Draw 3 macOS traffic-light dots at the top.
  - `stat-bar` → single horizontal progress bar with a stat label ("80% of daily usage"). Supply: `percent`, `label`, `caption`.
  - `chat-bubble` → coral-accented speech bubble with a short quoted line. Supply: `quote`, `attribution`.
- **Stat-pill pair** (optional, matches Hills format): `{leftLabel, leftValue, rightLabel, rightValue}` — e.g., `WASTES: 3 follow-ups / SAVES: 1 edited msg`. Omit for cleaner variant.
- **Tagline**: 3-5 word punchy closer bolded below the card (e.g., "Don't sprint. Pace.")

Best paired with `framework-grid` at `--columns 3` or wider 2-column rows. Pick 1 visual variant as the default and stick with it across the row for rhythm; vary between rows.

#### If `--layout flow-diagram`:

Extract 3-5 sequential steps. For each step:
- **Step number**: 1 to N (rendered inside a hand-drawn circle)
- **Title**: 2-4 words in SMALL CAPS bold (e.g., "VALUE NEWSLETTER")
- **Qualifier**: parenthetical cadence/timing (e.g., "(weekly)", "(2-4 weeks out)", "(5-10 emails)")
- **Body**: 1-2 short sentences in handwritten tone (≤120 chars)
- **Outcome pill**: 2-3 word coral pill tag (e.g., "→ BUILDS TRUST", "→ DRIVES SALES")
- **Illustration icon**: Lucide icon name that visually represents the step (e.g., `mail` for newsletter, `megaphone` for launch, `rocket` for sales push)

Also extract:
- **Main title**: Large bold serif title with an optional coral underline scribble on one word
- **Subtitle**: 1 sentence setting up the system (e.g., "Most coaches only send one. Here's the full system.")
- **Attribution line**: Short byline at bottom (defaults to "Ivan Getov — Maintenance & Reliability")

Flow-diagram is a vertical stack — no columns, no grid. Each card is full-width with a weaving arrow between cards.

#### If `--layout centerpiece`:

Extract exactly **6 items** (plus an optional 7th overlay item). For each item:
- **Number**: 1-6 (7 if overlay used)
- **Title**: 2-5 words
- **Body**: 1-2 short sentences
- **Action bullet**: ONE single `→` action line (e.g., "Ask: 'What could go wrong?'")

Also extract:
- **Main title**: Large bold serif with a coral/dark numeric badge at the start if the count is prominent (e.g., the "7" in "7 Things Your Team Wishes You Knew")
- **Byline**: Small italic attribution directly below title
- **Hero icon**: Lucide icon used as the large central silhouette (defaults to `user-circle`). Rendered at 240px, color `#1A1A1A`, opacity 1.0 — this is the focal point.
- **Closing line**: 1 sentence printed on the footer band above the standard footer

Centerpiece fits 6-card listicles where a single identity or persona sits at the center. If the input has more than 7 items, switch to `framework-grid` instead.

#### If `--layout progression`:

Extract 2-5 ascending levels from the content. For each level:
- **Level number**: 1 (lowest/beginner) to N (highest/advanced)
- **Title**: The level name (e.g., "The Writer", "The Editor", "The Thinker")
- **Subtitle**: What this level means (e.g., "Using AI to do the work for you")
- **Bullet points**: 4-6 "What This Looks Like" items describing behaviors at this level
- **Bar chart data**: 3-5 categories with percentage allocations showing "Where Your Time Goes" at this level (percentages must sum to ~100%)
- **Transition label**: Text between this level and the next (e.g., "The first shift: From writing to editing")

Also extract:
- **Vertical annotation**: A phrase for the right-side vertical text (e.g., "The direction every founder should be moving")
- **Context question**: A subtitle below the main title (e.g., "Where are you operating vs where you need to be.")

### Step 3: Generate the HTML

Generate a single self-contained HTML file. The file MUST:
- Load Google Fonts via `<link>` tags (DM Serif Display + Inter)
- Use ONLY inline styles (no external CSS files)
- Be exactly 1197px wide
- Be tall portrait (~1400-1600px for 7-9 sections) — never short/squat
- Include SVG icons in every card
- Work when opened directly in a browser

**SPACING RULES — matching top LinkedIn creators (Sanders/Donnelly):**
- Root padding: `40px 44px 20px`
- Title font-size: `62px`, line-height: `1.1`, margin-bottom: `16px`
- No subtitle by default
- Card grid gap: `12px`, margin-bottom: `12px`
- Card padding: `20px 22px 16px`
- Card border-radius: `14px`, border: `1px solid #D5D3CE`
- Card accent top bar: `4px` height, `#F06050`
- Number badge: `32px` circle, `#F06050` background, white text, font-size: `16px`, border-radius: `50%`
- Card title font-size: `34px` serif, line-height: `1.1` (for 2-col cards)
- Sub-section label font-size: `10px`, padding: `2px 8px`, border-radius: `3px`
- Sub-section body font-size: `15px`, line-height: `1.5` (for 2-col cards)
- Numbered steps: use ① ② ③ characters, font-size: `15px`
- Best practice callout: background `rgba(240,96,80,0.08)`, border-radius: `6px`, padding: `8px 12px`, font-size: `14px`
- Best practice badge: inline, `9px`, `#F06050` bg
- Icon in card: positioned top-right corner (`top:14px;right:14px`). Size: `56px` for 2-col cards, `42px` for 3-col cards. **Opacity and color depend on icon type:**
  - Lucide line-art icons: `opacity:0.3`, no filter (renders as subtle dark watermark)
  - Custom filled SVG illustrations (e.g. `1.svg`, `2.svg`): `opacity:0.7` + coral filter: `filter:brightness(0) saturate(100%) invert(43%) sepia(79%) saturate(600%) hue-rotate(323deg) brightness(103%) contrast(92%)`

**FOOTER — compact dark bar (Sanders-style):**

IMPORTANT: The footer MUST always use this exact format. The name "Ivan Getov" is inline within the tagline text, rendered at 22px serif, white (#FFFFFF), full opacity. The surrounding text is 14px, white, opacity 0.7. Do NOT repeat the name separately. This is non-negotiable.

```html
<div style="background:#1A1A1A;border-radius:10px;padding:14px 24px;display:flex;align-items:center;gap:14px;">
  <img src="../profile.png" alt="Ivan Getov" style="width:36px;height:36px;border-radius:50%;object-fit:cover;border:2px solid #F06050;flex-shrink:0;">
  <div style="font-size:14px;flex:1;line-height:1.4;"><span style="color:rgba(255,255,255,0.5);">Follow </span><span style="font-family:'DM Serif Display',Georgia,serif;font-size:22px;color:#FFFFFF;font-weight:400;">Ivan Getov</span><span style="color:rgba(255,255,255,0.5);"> for more on manufacturing, leadership, maintenance &amp; reliability.</span></div>
  <div style="background:#F06050;color:#fff;padding:8px 20px;border-radius:6px;font-weight:700;font-size:12px;white-space:nowrap;">[FOOTER CTA]</div>
</div>
```

**CHECKLIST (optional — only include if explicitly requested):**
- Padding: `14px 24px`
- Title: `16px`
- Item font-size: `10.5px`
- Gap between items: `6px`

---

## VISUAL VARIETY — Critical Design Principle

**Never make all cards identical.** Top LinkedIn creators (Sanders, Donnelly) vary card format, size, and grid layout within a single infographic. This creates visual rhythm and keeps the eye moving.

### How to achieve variety:

**1. Vary the grid across rows — don't use one uniform grid.**

Instead of a single `grid-template-columns: repeat(2, 1fr)` for everything, break the cards into multiple grid containers with different column counts:

```html
<!-- Row 1: 2 large cards -->
<div style="display:grid;grid-template-columns:repeat(2,1fr);gap:12px;margin-bottom:12px;">
  [Card 1 — three-section style]
  [Card 2 — three-section style]
</div>

<!-- Row 2: 3 medium cards -->
<div style="display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin-bottom:12px;">
  [Card 3 — arrow-bullets style]
  [Card 4 — arrow-bullets style]
  [Card 5 — arrow-bullets style]
</div>

<!-- Row 3: 2 large cards -->
<div style="display:grid;grid-template-columns:repeat(2,1fr);gap:12px;margin-bottom:12px;">
  [Card 6 — three-section style]
  [Card 7 — three-section style]
</div>

<!-- Row 4: 1 full-width card or 2 cards -->
<div style="display:grid;grid-template-columns:1fr;gap:12px;margin-bottom:12px;">
  [Card 8 — full-width callout or comparison]
</div>
```

**2. Mix card styles within the same infographic.**

Don't use the same card template for all cards. Alternate between styles:
- Cards 1-2: `three-section` (full detail, 2 columns)
- Cards 3-5: `arrow-bullets` or `inline-badges` (more compact, 3 columns)
- Cards 6-7: `three-section` or `definition-list` (back to 2 columns)
- Card 8: full-width quote, comparison, or callout

**3. Suggested grid patterns based on section count:**

IMPORTANT: The infographic must be TALL PORTRAIT to match LinkedIn creator standards (~1080x1400-1600). Use mostly 2-column rows to maintain height. Only use ONE 3-column row per infographic for variety — too many 3-col rows makes it too short/squat.

| Sections | Grid Pattern | Why it works |
|----------|-------------|-------------|
| 4 | 2 + 2 | Simple, balanced |
| 5 | 2 + 3 | First row anchors, second row scans fast |
| 6 | 2 + 2 + 1(wide) + closer | Tall, variety at end |
| 7 | 2 + 3 + 2 | Classic Sanders pattern |
| 8 | 2 + 3 + 2 + 1(wide) + closer | **Best pattern for 8.** Tall portrait, visual variety, strong finish |
| 9 | 2 + 3 + 2 + 2 | Sanders "9 Steps" pattern |
| 10 | 2 + 3 + 2 + 2 + 1(wide) | Balanced variety |

The **8-section pattern `2 + 3 + 2 + 1(wide) + closer`** is the proven best layout:
- Row 1: 2 large `three-section` cards (detailed, readable)
- Row 2: 3 compact `arrow-bullets` cards (visual variety, scannable)
- Row 3: 2 large `three-section` cards (back to detailed)
- Row 4: 1 full-width card using `inline-badges` style (different format as closer)
- Dark quote bar at bottom before footer

**4. When using 3-column rows, use a more compact card style.**

3-column cards have less width, so use `arrow-bullets` or `inline-badges` style (not `three-section` which needs width). Reduce card title to 20px and body to 13px for 3-column cards.

**3-column card sizing adjustments:**
- Card title: `34px` (SAME as 2-col — keep titles consistent everywhere)
- Body text: `14px` (instead of 15px)
- Callout text: `13px` (instead of 14px)
- Card padding: `16px 18px 14px` (instead of 20px 22px 16px)
- Number badge: `28px` (instead of 32px)
- Icon: `42px` (instead of 56px)
- **Title row padding:** Add `padding-right: 52px` to the number+title flex row — prevents long titles from overlapping the corner icon in narrow 3-column cards

**5. Use the last card as a "closer" — different from the rest.**

The final card/section should feel different. Options:
- Full-width dark callout with a key quote
- Full-width comparison (before/after)
- A single-column "bottom line" summary card

This visual break signals "end of framework" and leaves a strong impression.

---

## HTML Skeleton

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>[INFOGRAPHIC TITLE]</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display&family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
</head>
<body style="margin: 0; padding: 40px; background: #ccc; display: flex; justify-content: center;">

<div id="infographic-root" style="
  width: 1197px;
  background: #EDEBE6;
  font-family: 'Inter', sans-serif;
  color: #2D2D2D;
  padding: 40px 44px 20px;
  position: relative;
  box-sizing: border-box;
">

  <!-- TITLE -->
  <div style="text-align:center;margin-bottom:16px;">
    <h1 style="font-family:'DM Serif Display',Georgia,serif;font-size:62px;font-weight:400;line-height:1.1;letter-spacing:-1px;margin:0;">
      [TITLE with <span style="background:#F06050;color:#fff;padding:2px 20px;border-radius:8px;display:inline-block;">HIGHLIGHT</span>]
    </h1>
  </div>

  <!-- SECTION HEADING (optional) -->
  <div style="display:flex;align-items:center;gap:10px;margin-bottom:12px;">
    <div style="height:1px;flex:1;background:#D5D3CE;"></div>
    <h2 style="font-family:'DM Serif Display',Georgia,serif;font-size:18px;font-weight:400;letter-spacing:0.5px;color:#2D2D2D;white-space:nowrap;margin:0;">
      [HEADING]
    </h2>
    <div style="height:1px;flex:1;background:#D5D3CE;"></div>
  </div>

  <!-- CARD GRID -->
  <div style="display:grid;grid-template-columns:repeat([COLS],1fr);gap:12px;margin-bottom:12px;">
    [CARDS]
  </div>

  <!-- CHECKLIST (only if explicitly requested) -->
  [CHECKLIST HTML]

  <!-- FOOTER — compact dark bar -->
  <div style="background:#1A1A1A;border-radius:10px;padding:14px 24px;display:flex;align-items:center;gap:14px;">
    <img src="../profile.png" alt="Ivan Getov" style="width:36px;height:36px;border-radius:50%;object-fit:cover;border:2px solid #F06050;flex-shrink:0;">
    <div style="font-size:14px;flex:1;line-height:1.4;"><span style="color:rgba(255,255,255,0.5);">Follow </span><span style="font-family:'DM Serif Display',Georgia,serif;font-size:22px;color:#FFFFFF;font-weight:400;">Ivan Getov</span><span style="color:rgba(255,255,255,0.5);"> for more on manufacturing, leadership, maintenance &amp; reliability.</span></div>
    <div style="background:#F06050;color:#fff;padding:8px 20px;border-radius:6px;font-weight:700;font-size:12px;white-space:nowrap;">[FOOTER CTA]</div>
  </div>

</div>
</body>
</html>
```

---

## Card Templates (COMPACT versions)

### Card — three-section style (DEFAULT — matches Sanders/Donnelly)

```html
<div style="background:#fff;border-radius:14px;border:1px solid #D5D3CE;padding:20px 22px 16px;position:relative;overflow:hidden;">
  <!-- Accent top bar -->
  <div style="position:absolute;top:0;left:0;right:0;height:4px;background:#F06050;"></div>

  <!-- Icon top-right — loaded from icons/ folder -->
  <img src="../icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

  <!-- Number + Title -->
  <div style="display:flex;align-items:flex-start;gap:10px;margin-bottom:10px;">
    <div style="background:#F06050;color:#fff;width:32px;height:32px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:16px;flex-shrink:0;font-family:'Inter',sans-serif;margin-top:4px;">[N]</div>
    <div style="font-family:'DM Serif Display',Georgia,serif;font-weight:400;font-size:34px;color:#2D2D2D;line-height:1.1;">[TITLE]</div>
  </div>

  <!-- Sub-section 1: "What it is" -->
  <div style="margin-bottom:8px;">
    <div style="display:inline-block;background:#F06050;color:#fff;font-size:10px;font-weight:700;padding:2px 8px;border-radius:3px;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:4px;">[LABEL 1]</div>
    <div style="font-size:15px;color:#5A5A5A;line-height:1.5;">[1-2 sentences]</div>
  </div>

  <!-- Sub-section 2: "How to implement" with numbered steps -->
  <div style="margin-bottom:8px;">
    <div style="display:inline-block;background:#2D2D2D;color:#fff;font-size:10px;font-weight:700;padding:2px 8px;border-radius:3px;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:4px;">[LABEL 2]</div>
    <div style="font-size:15px;color:#5A5A5A;line-height:1.5;">
      ① [Step 1]<br>
      ② [Step 2]<br>
      ③ [Step 3]
    </div>
  </div>

  <!-- Sub-section 3: "Best practice" callout -->
  <div style="background:rgba(240,96,80,0.08);border-radius:6px;padding:8px 12px;font-size:14px;color:#5A5A5A;line-height:1.4;">
    <span style="display:inline-block;background:#F06050;color:#fff;font-size:9px;font-weight:700;padding:1px 6px;border-radius:3px;text-transform:uppercase;letter-spacing:0.5px;margin-right:4px;vertical-align:middle;">[LABEL 3]</span>
    [1 punchy sentence]
  </div>
</div>
```

### Card — title-body-tip style

```html
<div style="background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:12px 12px 10px;position:relative;overflow:hidden;">
  <div style="position:absolute;top:0;left:0;right:0;height:3px;background:#F06050;"></div>
  <img src="../icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

  <div style="display:flex;align-items:center;gap:8px;margin-bottom:6px;">
    <div style="background:#1A1A1A;color:#fff;width:28px;height:28px;border-radius:6px;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:14px;flex-shrink:0;">[N]</div>
    <div style="font-family:'DM Serif Display',Georgia,serif;font-weight:400;font-size:34px;color:#2D2D2D;line-height:1.1;">[TITLE]</div>
  </div>

  <div style="font-size:14px;color:#5A5A5A;line-height:1.4;margin-bottom:6px;">[DESCRIPTION — 2-3 sentences]</div>

  <div style="background:rgba(240,96,80,0.06);border-left:3px solid #F06050;border-radius:0 4px 4px 0;padding:5px 8px;font-size:10px;color:#F06050;font-weight:600;line-height:1.3;">[TIP — 1 sentence]</div>
</div>
```

### Card — numbered-steps style

```html
<div style="background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:12px 12px 10px;position:relative;overflow:hidden;">
  <div style="position:absolute;top:0;left:0;right:0;height:3px;background:#F06050;"></div>
  <img src="../icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

  <div style="display:flex;align-items:center;gap:8px;margin-bottom:6px;">
    <div style="background:#1A1A1A;color:#fff;width:28px;height:28px;border-radius:6px;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:14px;flex-shrink:0;">[N]</div>
    <div style="font-family:'DM Serif Display',Georgia,serif;font-weight:400;font-size:34px;color:#2D2D2D;line-height:1.1;">[TITLE]</div>
  </div>

  <div style="display:flex;flex-direction:column;gap:3px;">
    <div style="display:flex;gap:6px;align-items:flex-start;">
      <div style="width:16px;height:16px;border-radius:50%;background:#EDEBE6;color:#2D2D2D;font-size:9px;font-weight:700;display:flex;align-items:center;justify-content:center;flex-shrink:0;margin-top:1px;">[n]</div>
      <div style="font-size:10px;color:#5A5A5A;line-height:1.35;">[STEP]</div>
    </div>
    <!-- repeat for each step -->
  </div>
</div>
```

---

## Dark Checklist (compact)

```html
<div style="background:#1A1A1A;border-radius:10px;padding:14px 24px;margin-bottom:10px;">
  <h3 style="font-family:'DM Serif Display',Georgia,serif;font-size:16px;font-weight:400;text-align:center;margin:0 0 2px;color:#fff;">[HEADING]</h3>
  <p style="text-align:center;font-size:9px;color:#F0EDE8;opacity:0.6;margin:0 0 10px;">[SUBHEADING]</p>
  <div style="display:flex;justify-content:center;gap:40px;">
    <div style="display:flex;flex-direction:column;gap:6px;">
      [ITEMS — first half]
      <div style="display:flex;gap:8px;align-items:center;font-size:10.5px;line-height:1.3;color:#F0EDE8;">
        <div style="width:16px;height:16px;border-radius:4px;background:#F06050;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
          <svg width="10" height="10" viewBox="0 0 12 12" fill="none"><path d="M2.5 6L5 8.5L9.5 3.5" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
        </div>
        <span>[ITEM TEXT — keep under 50 chars]</span>
      </div>
    </div>
    <div style="display:flex;flex-direction:column;gap:6px;">
      [ITEMS — second half, same structure]
    </div>
  </div>
</div>
```

---

## Staircase Layout (compact)

For staircase, use the same compact card styles but arranged in zigzag. Cards alternate left/right with a central timeline. Remove the number badge from cards — the central circle has the number.

```html
<div style="position:relative;padding:0 10px;margin-bottom:10px;">
  <div style="position:absolute;left:50%;top:0;bottom:0;width:3px;background:repeating-linear-gradient(to bottom,#D5D3CE 0px,#D5D3CE 16px,transparent 16px,transparent 24px);transform:translateX(-50%);"></div>

  <!-- LEFT step (odd) -->
  <div style="display:flex;align-items:center;margin-bottom:8px;">
    <div style="width:calc(50% - 22px);padding-right:12px;">[CARD without number badge]</div>
    <div style="width:32px;height:32px;border-radius:50%;background:#F06050;color:#fff;font-weight:900;font-size:13px;display:flex;align-items:center;justify-content:center;flex-shrink:0;z-index:1;border:3px solid #EDEBE6;font-family:'Inter',sans-serif;">[N]</div>
    <div style="width:calc(50% - 22px);"></div>
  </div>

  <!-- RIGHT step (even) -->
  <div style="display:flex;align-items:center;margin-bottom:8px;">
    <div style="width:calc(50% - 22px);"></div>
    <div style="width:32px;height:32px;border-radius:50%;background:#F06050;color:#fff;font-weight:900;font-size:13px;display:flex;align-items:center;justify-content:center;flex-shrink:0;z-index:1;border:3px solid #EDEBE6;font-family:'Inter',sans-serif;">[N]</div>
    <div style="width:calc(50% - 22px);padding-left:12px;">[CARD without number badge]</div>
  </div>
</div>
```

---

## Reference Table Layout (compact)

```html
<div style="position:relative;margin-bottom:10px;">
  <div style="position:absolute;left:0;top:0;bottom:0;width:5px;border-radius:3px;background:linear-gradient(to bottom,#28A745,#F0C040,#F06050,#E040A0,#8050E0);"></div>
  <div style="margin-left:12px;">
    <!-- Header -->
    <div style="display:grid;grid-template-columns:140px repeat([N],1fr);background:#D5D3CE;border-radius:8px 8px 0 0;padding:10px 12px;gap:12px;">
      <div></div>
      <div style="font-family:'DM Serif Display',Georgia,serif;font-size:13px;font-weight:400;font-style:italic;color:#2D2D2D;">[COL HEADER]</div>
      <!-- repeat -->
    </div>
    <!-- Rows -->
    <div style="display:grid;grid-template-columns:140px repeat([N],1fr);padding:8px 12px;gap:12px;border-bottom:1px solid #D5D3CE;background:[#fff or #EDEBE6 alternating];">
      <div style="display:flex;align-items:center;gap:6px;">
        <span style="font-size:16px;">[EMOJI]</span>
        <span style="font-weight:700;font-size:11px;color:#2D2D2D;">[NAME]</span>
      </div>
      <div style="font-size:14px;color:#5A5A5A;line-height:1.4;">[CELL]</div>
      <!-- repeat -->
    </div>
  </div>
</div>
```

---

## Card — arrow-bullets style

Ultra-compact bullet-fragment style inspired by Josh Sanders. Each point is a `›` arrow followed by a short fragment (not a full sentence). Best for pillars, principles, or lists of attributes.

```html
<div style="background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:12px 12px 10px;position:relative;overflow:hidden;">
  <div style="position:absolute;top:0;left:0;right:0;height:3px;background:#F06050;"></div>
  <img src="../icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

  <div style="display:flex;align-items:center;gap:8px;margin-bottom:8px;">
    <div style="background:#1A1A1A;color:#fff;width:28px;height:28px;border-radius:6px;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:14px;flex-shrink:0;font-family:'Inter',sans-serif;">[N]</div>
    <div style="font-family:'DM Serif Display',Georgia,serif;font-weight:400;font-size:34px;color:#2D2D2D;line-height:1.1;">[TITLE]</div>
  </div>

  <!-- Arrow-bullet points -->
  <div style="display:flex;flex-direction:column;gap:4px;margin-bottom:8px;">
    <div style="font-size:14px;color:#5A5A5A;line-height:1.4;display:flex;gap:5px;">
      <span style="color:#F06050;font-weight:700;flex-shrink:0;">›</span>
      <span>[Short fragment — not a full sentence]</span>
    </div>
    <div style="font-size:14px;color:#5A5A5A;line-height:1.4;display:flex;gap:5px;">
      <span style="color:#F06050;font-weight:700;flex-shrink:0;">›</span>
      <span>[Another fragment]</span>
    </div>
    <div style="font-size:14px;color:#5A5A5A;line-height:1.4;display:flex;gap:5px;">
      <span style="color:#F06050;font-weight:700;flex-shrink:0;">›</span>
      <span>[Third fragment]</span>
    </div>
  </div>

  <!-- "How to implement" footer (optional) -->
  <div style="background:rgba(240,96,80,0.06);border-left:3px solid #F06050;border-radius:0 4px 4px 0;padding:5px 8px;font-size:10px;color:#F06050;font-weight:600;line-height:1.3;">
    <span style="font-size:8px;text-transform:uppercase;letter-spacing:0.5px;display:block;margin-bottom:1px;opacity:0.7;">How to implement</span>
    [1 actionable sentence in italic]
  </div>
</div>
```

### Card — inline-badges style

Compact card where labels (`Goal`, `Tip`, `Action`) sit inline with their content on the same line. Inspired by Josh Sanders "7 Types" format. Best for describing categories, post types, or content formats.

```html
<div style="background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:12px 12px 10px;position:relative;overflow:hidden;">
  <div style="position:absolute;top:0;left:0;right:0;height:3px;background:#F06050;"></div>
  <img src="../icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

  <div style="display:flex;align-items:center;gap:8px;margin-bottom:6px;">
    <div style="background:#1A1A1A;color:#fff;width:28px;height:28px;border-radius:6px;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:14px;flex-shrink:0;">[N]</div>
    <div style="font-family:'DM Serif Display',Georgia,serif;font-weight:400;font-size:34px;color:#2D2D2D;line-height:1.1;">[TITLE]</div>
  </div>

  <div style="font-size:14px;color:#5A5A5A;line-height:1.4;margin-bottom:6px;">[1-sentence description]</div>

  <!-- Inline badge rows -->
  <div style="display:flex;flex-direction:column;gap:4px;">
    <div style="font-size:10px;color:#5A5A5A;line-height:1.4;">
      <span style="display:inline-block;background:#F06050;color:#fff;font-size:8px;font-weight:700;padding:1px 5px;border-radius:2px;text-transform:uppercase;letter-spacing:0.3px;margin-right:4px;vertical-align:middle;">Goal</span>
      [Goal text inline]
    </div>
    <div style="font-size:10px;color:#5A5A5A;line-height:1.4;">
      <span style="display:inline-block;background:#2D2D2D;color:#fff;font-size:8px;font-weight:700;padding:1px 5px;border-radius:2px;text-transform:uppercase;letter-spacing:0.3px;margin-right:4px;vertical-align:middle;">Tip</span>
      [Tip text inline]
    </div>
    <div style="font-size:10px;color:#5A5A5A;line-height:1.4;">
      <span style="display:inline-block;background:#E3E1DC;color:#2D2D2D;font-size:8px;font-weight:700;padding:1px 5px;border-radius:2px;text-transform:uppercase;letter-spacing:0.3px;margin-right:4px;vertical-align:middle;">Action</span>
      [Action text inline]
    </div>
  </div>
</div>
```

### Card — definition-list style

Ultra-compact card where each line is `**Bold Label:** description`. No badges, no colored pills — just bold text + content. Inspired by Sanders "LinkedIn Hook" scorecard. Best for definitions, rules, or criteria lists.

```html
<div style="background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:12px 12px 10px;position:relative;overflow:hidden;">
  <div style="position:absolute;top:0;left:0;right:0;height:3px;background:#F06050;"></div>
  <img src="../icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

  <div style="display:flex;align-items:center;gap:8px;margin-bottom:8px;">
    <div style="background:#1A1A1A;color:#fff;width:28px;height:28px;border-radius:6px;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:14px;flex-shrink:0;">[N]</div>
    <div style="font-family:'DM Serif Display',Georgia,serif;font-weight:400;font-size:34px;color:#2D2D2D;line-height:1.1;">[TITLE]</div>
  </div>

  <div style="display:flex;flex-direction:column;gap:4px;margin-bottom:8px;">
    <div style="font-size:14px;color:#5A5A5A;line-height:1.4;">
      <strong style="color:#2D2D2D;">[Label]:</strong> [Description text]
    </div>
    <div style="font-size:14px;color:#5A5A5A;line-height:1.4;">
      <strong style="color:#2D2D2D;">[Label]:</strong> [Description text]
    </div>
    <div style="font-size:14px;color:#5A5A5A;line-height:1.4;">
      <strong style="color:#2D2D2D;">[Label]:</strong> [Description text]
    </div>
  </div>

  <!-- Optional action/score footer -->
  <div style="background:rgba(240,96,80,0.06);border-left:3px solid #F06050;border-radius:0 4px 4px 0;padding:5px 8px;font-size:10px;color:#F06050;font-weight:600;line-height:1.3;">
    <span style="font-size:8px;text-transform:uppercase;letter-spacing:0.5px;display:block;margin-bottom:1px;opacity:0.7;">Action</span>
    [Actionable instruction]
  </div>
</div>
```

---

## Magazine Layout (compact)

The most flexible and visually interesting layout. Uses a 3-column grid with variable card spans. Mix DIFFERENT card types within the same infographic for visual variety.

**Key principle: NO two adjacent cards should use the same format.** Alternate between card types to create visual rhythm — exactly like the Sanders and Donnelly reference infographics.

### Magazine card types available:

**Regular cards (1 col)** — any card style from above

**Wide comparison card (span 2)** — side-by-side good/bad or before/after:
```html
<div style="grid-column:span 2;background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:12px;position:relative;overflow:hidden;">
  <div style="position:absolute;top:0;left:0;right:0;height:3px;background:#F06050;"></div>
  <h3 style="font-family:'DM Serif Display',Georgia,serif;font-size:14px;font-weight:400;margin:0 0 8px;">[TITLE]</h3>
  <div style="display:grid;grid-template-columns:1fr 1fr;gap:8px;">
    <div style="background:#EDEBE6;border-radius:8px;padding:10px;">
      <div style="font-weight:700;font-size:10px;color:#DC3545;margin-bottom:4px;text-transform:uppercase;letter-spacing:0.5px;display:flex;align-items:center;gap:4px;">
        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="#DC3545" stroke-width="3" stroke-linecap="round"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>
        [LEFT LABEL]
      </div>
      <div style="font-size:10px;color:#5A5A5A;line-height:1.4;">[LEFT CONTENT]</div>
    </div>
    <div style="background:#EDEBE6;border-radius:8px;padding:10px;">
      <div style="font-weight:700;font-size:10px;color:#28A745;margin-bottom:4px;text-transform:uppercase;letter-spacing:0.5px;display:flex;align-items:center;gap:4px;">
        <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="#28A745" stroke-width="3" stroke-linecap="round"><polyline points="20 6 9 17 4 12"/></svg>
        [RIGHT LABEL]
      </div>
      <div style="font-size:10px;color:#5A5A5A;line-height:1.4;">[RIGHT CONTENT]</div>
    </div>
  </div>
</div>
```

**Quote/callout card (1 col or span 2):**
```html
<div style="background:#1A1A1A;border-radius:10px;padding:14px 16px;color:#F0EDE8;">
  <div style="font-family:'DM Serif Display',Georgia,serif;font-size:14px;font-style:italic;line-height:1.35;margin-bottom:6px;">"[QUOTE TEXT]"</div>
  <div style="font-size:9px;color:#F06050;font-weight:600;text-transform:uppercase;letter-spacing:0.5px;">[LABEL]</div>
</div>
```

**Stat/number callout card (1 col):**
```html
<div style="background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:14px 12px;text-align:center;">
  <div style="font-family:'DM Serif Display',Georgia,serif;font-size:36px;color:#F06050;margin-bottom:2px;line-height:1;">[NUMBER/STAT]</div>
  <div style="font-size:10px;color:#5A5A5A;line-height:1.35;">[STAT DESCRIPTION]</div>
</div>
```

**Funnel/progression card (1 col)** — shows a vertical flow of stages:
```html
<div style="background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:12px;position:relative;overflow:hidden;">
  <div style="position:absolute;top:0;left:0;right:0;height:3px;background:#F06050;"></div>
  <div style="font-family:'DM Serif Display',Georgia,serif;font-weight:400;font-size:13px;color:#2D2D2D;margin-bottom:8px;">[TITLE]</div>
  <div style="display:flex;flex-direction:column;gap:4px;">
    <!-- Each stage -->
    <div style="display:flex;align-items:center;gap:6px;">
      <div style="width:8px;height:8px;border-radius:50%;background:#F06050;flex-shrink:0;"></div>
      <div style="font-size:10px;font-weight:700;color:#2D2D2D;flex-shrink:0;width:70px;">[STAGE]</div>
      <div style="font-size:10px;color:#5A5A5A;">[DESCRIPTION]</div>
    </div>
    <!-- Arrow between stages -->
    <div style="margin-left:3px;color:#D5D3CE;font-size:10px;line-height:1;">↓</div>
    <!-- repeat for each stage -->
  </div>
</div>
```

**Full-width intro callout bar (span 3)** — a summary or context-setting row:
```html
<div style="grid-column:span 3;background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:10px 16px;display:flex;align-items:center;gap:10px;">
  <div style="display:inline-block;background:#F06050;color:#fff;font-size:8px;font-weight:700;padding:2px 8px;border-radius:3px;text-transform:uppercase;letter-spacing:0.5px;white-space:nowrap;flex-shrink:0;">[LABEL]</div>
  <div style="font-size:14px;color:#5A5A5A;line-height:1.4;">[CONTEXT TEXT]</div>
</div>
```

**Full-width labeled-grid section (span 3)** — a section with 3 labeled columns inside:
```html
<div style="grid-column:span 3;background:#fff;border-radius:10px;border:1px solid #D5D3CE;padding:12px;overflow:hidden;position:relative;">
  <div style="position:absolute;top:0;left:0;right:0;height:3px;background:#F06050;"></div>
  <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:10px;">
    <!-- Column 1 -->
    <div>
      <div style="display:inline-block;background:#F06050;color:#fff;font-size:8px;font-weight:700;padding:1px 6px;border-radius:2px;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:6px;">[COL 1 LABEL]</div>
      <div style="display:flex;flex-direction:column;gap:4px;">
        <div style="font-size:10px;color:#5A5A5A;line-height:1.4;display:flex;gap:5px;">
          <span style="color:#F06050;font-weight:700;flex-shrink:0;">›</span>
          <span>[Point]</span>
        </div>
        <!-- repeat -->
      </div>
    </div>
    <!-- Column 2 -->
    <div>
      <div style="display:inline-block;background:#2D2D2D;color:#fff;font-size:8px;font-weight:700;padding:1px 6px;border-radius:2px;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:6px;">[COL 2 LABEL]</div>
      <div style="display:flex;flex-direction:column;gap:4px;">
        <div style="font-size:10px;color:#5A5A5A;line-height:1.4;display:flex;gap:5px;">
          <span style="color:#F06050;font-weight:700;flex-shrink:0;">›</span>
          <span>[Point]</span>
        </div>
      </div>
    </div>
    <!-- Column 3 -->
    <div>
      <div style="display:inline-block;background:#E3E1DC;color:#2D2D2D;font-size:8px;font-weight:700;padding:1px 6px;border-radius:2px;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:6px;">[COL 3 LABEL]</div>
      <div style="display:flex;flex-direction:column;gap:4px;">
        <div style="font-size:10px;color:#5A5A5A;line-height:1.4;display:flex;gap:5px;">
          <span style="color:#F06050;font-weight:700;flex-shrink:0;">›</span>
          <span>[Point]</span>
        </div>
      </div>
    </div>
  </div>
</div>
```

### Magazine layout rules:
- Start with a full-width intro callout or wide comparison card to set context
- Alternate between single-column and multi-column cards
- Use quote cards or stat cards to break up dense text sections
- Never place more than 2 consecutive same-width cards
- Use the labeled-grid for content that has parallel structure (what/how/example)
- Mix card styles within the layout — use arrow-bullets, inline-badges, three-section, AND definition-list in the same infographic
- The grid should feel varied but balanced — like an editorial magazine spread

---

## Cheat Sheet Layout (Jonathan Parsons style)

Dense, multi-section reference sheet. Great for "ultimate guides", "complete cheat sheets", "everything you need to know about X". Uses a 3-column CSS grid with sections that span 1-2 columns for an irregular, magazine-like density.

**Reference:** `/Users/igetov/Tools/life-os/Learning Infographic/reference-formats/1774868580650.jpeg`

### Cheat Sheet Color System — BRAND CONSISTENT

The cheat-sheet layout MUST use the same brand palette as all other layouts. No rainbow colors. Sections are differentiated by **card styles and grouping**, not by color.

```
CHEAT_COLORS (all on-brand):
  primary:   { bg: "#FFFFFF", header: "#F06050", headerText: "#fff" }   /* white card, coral header — most sections */
  dark:      { bg: "#1A1A1A", header: "#1A1A1A", headerText: "#F0EDE8" } /* dark card — key sections, summaries */
  muted:     { bg: "#E3E1DC", header: "#2D2D2D", headerText: "#fff" }   /* muted cream card, dark header — secondary sections */
```

Use `primary` for most sections (white cards with coral accent bar and headers). Use `dark` for 1-2 key sections to create visual contrast. Use `muted` for 1-2 secondary/context sections. This keeps the cheat-sheet visually varied while staying 100% on-brand.

Section headings (divider bars between groups) can optionally separate the cheat sheet into logical categories, just like framework-grid uses them.

### Cheat Sheet Design Rules

- **Width:** 1197px (same as all layouts)
- **Height:** Tall portrait, 1600-2200px depending on section count. Cheat sheets are DENSE but still readable.
- **Background:** `#EDEBE6` (brand cream)
- **Grid:** 3-column CSS grid. Sections can span 1, 2, or 3 columns.
- **Cards use standard brand styling:** white background, `1px solid #D5D3CE` border, `14px` border-radius, `4px` coral accent top bar. Same as framework-grid cards.
- **Font sizes (compact but readable):**
  - Main title: `48px` serif (slightly smaller than framework-grid since more content)
  - Card titles: `24-26px` serif (slightly smaller than framework-grid's 34px to fit more sections)
  - Body text: `13px` sans-serif, line-height `1.5`
  - Numbered items: `13px`, with `15px` bold number
  - Sub-headers within sections: `14px` bold
  - Label badges: `10px` (same as framework-grid)
- **Section padding:** `16px`
- **Section border-radius:** `14px` (same as framework-grid)
- **Grid gap:** `10px`
- **Each section has:**
  - White card background with coral accent top bar (brand standard)
  - Number badge (coral circle) and serif title (same as framework-grid)
  - Content area with numbered lists, bullets, or key-value pairs
  - Lucide SVG icon in top-right (26px, opacity 0.2)
  - Use any card style from the card templates (three-section, arrow-bullets, inline-badges, definition-list)

### Cheat Sheet Grid Planning

Plan sections across the 3-column grid with varying spans:

```
Example for 12 sections:
Row 1: [Section 1 - span 1] [Section 2 - span 1] [Section 3 - span 1]
Row 2: [Section 4 - span 2 --------] [Section 5 - span 1]
Row 3: [Section 6 - span 1] [Section 7 - span 2 --------]
Row 4: [Section 8 - span 1] [Section 9 - span 1] [Section 10 - span 1]
Row 5: [Section 11 - span 3 (full width) --------------------]
Row 6: [Section 12 - span 2 --------] [empty or small callout]
```

Rules for span planning:
- Never have more than 2 consecutive rows with identical column patterns
- At least 2-3 sections should span 2 columns (the most important/detailed ones)
- Use 1 full-width (span 3) section for a key summary or tools list
- Alternate wide sections between left-aligned and right-aligned

### Cheat Sheet Card Approach

Cheat-sheet cards use the **exact same card templates** as framework-grid (three-section, arrow-bullets, inline-badges, definition-list). The difference is:
- **More sections** (8-15 vs 4-10)
- **Slightly smaller titles** (24-26px instead of 34px) to fit more cards
- **3-column grid** with irregular spans for density
- **Section headings** (divider bars) to group related sections
- **Mix more card styles** across the grid for visual variety

Use the existing card templates from above. For span-2 and span-3 cards, simply add `grid-column:span 2` or `grid-column:span 3` to the card's outer div.

For full-width summary sections, use the dark callout style:

```html
<!-- Full-width dark summary (span 3) -->
<div style="grid-column:span 3;background:#1A1A1A;border-radius:14px;padding:20px 24px;color:#F0EDE8;">
  <div style="font-family:'DM Serif Display',Georgia,serif;font-size:20px;font-weight:400;margin-bottom:8px;color:#F0EDE8;">[SUMMARY TITLE]</div>
  <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:16px;">
    <!-- 3-column content inside dark card -->
  </div>
</div>
```

### Cheat Sheet HTML Skeleton

```html
<div id="infographic-root" style="
  width: 1197px;
  background: #EDEBE6;
  font-family: 'Inter', sans-serif;
  color: #2D2D2D;
  padding: 32px 36px 20px;
  position: relative;
  box-sizing: border-box;
">
  <!-- TITLE -->
  [Title template]

  <!-- MAIN GRID -->
  <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-bottom:12px;">
    [All section cards with varying spans]
  </div>

  <!-- FOOTER — same compact dark bar -->
  [Standard footer]
</div>
```

### Cheat Sheet Quality Rules

- Subtitles are REQUIRED for cheat sheets (unlike framework-grid)
- All cards use brand colors (white cards with coral accents, dark cards for emphasis)
- At least 2 sections must span 2 columns
- Mix card styles (three-section, arrow-bullets, definition-list) for variety
- Use 1-2 dark cards and 1-2 muted cards to break up the white
- No section should have more than 8 items (split into two sections if needed)
- Card titles use 24-26px serif (slightly smaller than framework-grid's 34px)
- Body text stays at 13px minimum
- The overall height should be 1600-2200px (these are dense)
- Section heading dividers group related sections logically

---

## Progression Layout (Josh S. style)

Ascending levels/tiers displayed as a **staircase** with data visualization. Each level shows what that stage looks like and where time is spent. Great for "maturity models", "skill progressions", "evolution of X", "levels of leadership/maintenance".

**Reference:** `/Users/igetov/Tools/life-os/Learning Infographic/reference-formats/1775388465981.jpeg`

### Progression Design Rules

- **Width:** 1197px
- **Height:** ~1500-1800px (tall portrait, one level per ~350-400px of height)
- **Background:** `#EDEBE6` (brand cream)
- **Levels stack bottom-to-top:** Level 1 at the bottom, highest level at the top
- **Each level is indented progressively** to create a staircase effect (Level 1 starts at x=0, Level 2 at x=~80px, Level 3 at x=~160px)
- **Vertical annotation** on the right edge, rotated 90deg
- **Transition labels** between levels (left side, overlapping the step boundary)

### Progression Color System

Levels use a warm gradient from light (bottom) to rich (top):

```
PROGRESSION_COLORS (3 levels):
  Level 1: { bg: "#FFF5E6", accent: "#E8A838", bar: "#E8A838" }  /* warm sand */
  Level 2: { bg: "#FFE8CC", accent: "#DD7B2E", bar: "#DD7B2E" }  /* warm amber */
  Level 3: { bg: "#FFDAB3", accent: "#C85A24", bar: "#C85A24" }  /* warm copper */

PROGRESSION_COLORS (4 levels):
  Level 1: { bg: "#FFF8EE", accent: "#E8A838", bar: "#E8A838" }
  Level 2: { bg: "#FFE8CC", accent: "#DD7B2E", bar: "#DD7B2E" }
  Level 3: { bg: "#FFDAB3", accent: "#C85A24", bar: "#C85A24" }
  Level 4: { bg: "#FFCC99", accent: "#B04A1C", bar: "#B04A1C" }

PROGRESSION_COLORS (5 levels):
  Level 1: { bg: "#FFFAF0", accent: "#EDB84D", bar: "#EDB84D" }
  Level 2: { bg: "#FFF0D6", accent: "#E8A838", bar: "#E8A838" }
  Level 3: { bg: "#FFE4BD", accent: "#DD7B2E", bar: "#DD7B2E" }
  Level 4: { bg: "#FFD6A3", accent: "#C85A24", bar: "#C85A24" }
  Level 5: { bg: "#FFC98A", accent: "#B04A1C", bar: "#B04A1C" }
```

### Progression Level Card Template

Each level has two columns: "What This Looks Like" (bullet list) and "Where Your Time Goes" (horizontal bar charts).

```html
<!-- Single level card -->
<div style="display:flex;gap:0;margin-bottom:0;position:relative;">

  <!-- Level badge (left side) -->
  <div style="width:100px;flex-shrink:0;display:flex;flex-direction:column;justify-content:center;align-items:center;padding:20px 0;">
    <div style="font-family:'DM Serif Display',Georgia,serif;font-size:16px;color:#5A5A5A;margin-bottom:4px;">Level</div>
    <div style="font-family:'DM Serif Display',Georgia,serif;font-size:48px;font-weight:400;color:[LEVEL_ACCENT];line-height:1;">[N]</div>
  </div>

  <!-- Main card -->
  <div style="flex:1;background:[LEVEL_BG];border-radius:16px;padding:28px 32px;position:relative;overflow:hidden;">

    <!-- Title row -->
    <div style="margin-bottom:16px;">
      <h3 style="font-family:'DM Serif Display',Georgia,serif;font-size:32px;font-weight:400;color:#2D2D2D;margin:0 0 4px;line-height:1.15;">[LEVEL TITLE]</h3>
      <p style="font-family:'Inter',sans-serif;font-size:14px;color:#5A5A5A;margin:0;font-style:italic;">[LEVEL SUBTITLE]</p>
    </div>

    <!-- Two-column content -->
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:24px;">

      <!-- Left: What This Looks Like -->
      <div>
        <div style="display:inline-block;background:[LEVEL_ACCENT];color:#fff;font-size:10px;font-weight:700;padding:3px 10px;border-radius:4px;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:10px;">What This Looks Like</div>
        <div style="display:flex;flex-direction:column;gap:6px;">
          <!-- Bullet item -->
          <div style="display:flex;gap:8px;align-items:flex-start;">
            <div style="color:[LEVEL_ACCENT];font-size:14px;flex-shrink:0;margin-top:1px;">&#x2022;</div>
            <div style="font-family:'Inter',sans-serif;font-size:14px;color:#2D2D2D;line-height:1.5;">[Bullet text]</div>
          </div>
          <!-- Repeat 4-6 bullets -->
        </div>
      </div>

      <!-- Right: Where Your Time Goes (bar charts) -->
      <div>
        <div style="display:inline-block;background:[LEVEL_ACCENT];color:#fff;font-size:10px;font-weight:700;padding:3px 10px;border-radius:4px;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:10px;">Where Your Time Goes</div>
        <div style="display:flex;flex-direction:column;gap:10px;">
          <!-- Single bar -->
          <div>
            <div style="display:flex;justify-content:space-between;margin-bottom:3px;">
              <span style="font-family:'Inter',sans-serif;font-size:12px;color:#5A5A5A;">[CATEGORY]</span>
              <span style="font-family:'Inter',sans-serif;font-size:14px;font-weight:800;color:#2D2D2D;">[PERCENT]%</span>
            </div>
            <div style="height:10px;background:rgba(0,0,0,0.08);border-radius:5px;overflow:hidden;">
              <div style="height:100%;width:[PERCENT]%;background:[LEVEL_ACCENT];border-radius:5px;"></div>
            </div>
          </div>
          <!-- Repeat for 3-5 categories -->
        </div>
      </div>

    </div>
  </div>
</div>
```

### Progression Transition Label Template

Between each level, show the shift description:

```html
<!-- Transition label (between levels) -->
<div style="display:flex;align-items:center;padding:8px 0 8px 30px;position:relative;">
  <div style="display:flex;align-items:center;gap:8px;">
    <div style="width:24px;height:24px;border-radius:50%;background:#F06050;display:flex;align-items:center;justify-content:center;">
      <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="3" stroke-linecap="round"><line x1="12" y1="19" x2="12" y2="5"/><polyline points="5 12 12 5 19 12"/></svg>
    </div>
    <div style="font-family:'Inter',sans-serif;font-size:13px;font-weight:700;color:#F06050;font-style:italic;">[TRANSITION TEXT — e.g., "The hardest shift: From producing to thinking"]</div>
  </div>
</div>
```

### Progression Vertical Annotation

Rotated text on the right edge of the infographic:

```html
<!-- Vertical annotation — right edge -->
<div style="position:absolute;right:12px;top:50%;transform:rotate(90deg) translateX(-50%);transform-origin:center center;white-space:nowrap;font-family:'Inter',sans-serif;font-size:13px;font-weight:600;color:#5A5A5A;letter-spacing:1px;opacity:0.5;">
  [ANNOTATION TEXT] →
</div>
```

### Progression HTML Skeleton

Levels are rendered **top-to-bottom in the HTML** (highest level first), so the visual reads top = advanced, bottom = beginner.

```html
<div id="infographic-root" style="
  width: 1197px;
  background: #EDEBE6;
  font-family: 'Inter', sans-serif;
  color: #2D2D2D;
  padding: 40px 44px 20px;
  position: relative;
  box-sizing: border-box;
">
  <!-- TITLE -->
  <div style="text-align:center;margin-bottom:8px;">
    <h1 style="font-family:'DM Serif Display',Georgia,serif;font-size:52px;font-weight:400;line-height:1.15;letter-spacing:-0.5px;margin:0;color:#2D2D2D;">
      [TITLE with <span style="background:#F06050;color:#fff;padding:2px 16px;border-radius:6px;display:inline-block;">HIGHLIGHT</span>]
    </h1>
    <p style="font-family:'Inter',sans-serif;font-size:15px;color:#5A5A5A;margin:8px 0 0;line-height:1.4;font-style:italic;">[Context question — e.g., "Where are you operating vs where you need to be."]</p>
  </div>

  <!-- VERTICAL ANNOTATION -->
  [Vertical annotation div — position:absolute on right edge]

  <!-- LEVEL N (highest — top of page) -->
  [Level card template]

  <!-- TRANSITION LABEL -->
  [Transition template]

  <!-- LEVEL N-1 -->
  [Level card template]

  <!-- TRANSITION LABEL -->
  [Transition template]

  <!-- LEVEL 1 (lowest — bottom of page) -->
  [Level card template]

  <!-- Spacer -->
  <div style="height:12px;"></div>

  <!-- FOOTER — same compact dark bar -->
  [Standard footer]
</div>
```

### Progression Quality Rules

- Levels must be displayed highest-to-lowest (top = most advanced)
- Each level MUST have both "What This Looks Like" bullets AND "Where Your Time Goes" bar charts
- Bar chart percentages within a level must roughly sum to 100%
- Transition labels between every pair of adjacent levels
- The vertical annotation on the right edge is required
- Level badges on the left side show the level number prominently
- Use the warm color gradient (lightest at bottom, richest at top)
- 3 levels is the default. 2-5 levels are supported.
- Title uses a context-setting question as subtitle (always included for progression)
- The staircase indent effect comes from the level badge + card layout. Each level's card is the same width. The visual "step" comes from the level badge column.

---

## Card — visualized-card style (Charlie Hills style)

**Reference:** `/Users/igetov/Tools/life-os/Learning Infographic/reference-formats/1775677326678.jpeg`

A high-density card that embeds a mini visual (chart/mockup/config) plus an optional stat-pill pair and a bolded tagline. Use when a card needs to *show* the idea, not just describe it. Slots into `framework-grid` or `cheat-sheet` without changing the outer grid.

### Common card shell

```html
<div style="background:#fff;border-radius:12px;border:1px solid #D5D3CE;padding:16px 16px 12px;position:relative;overflow:hidden;display:flex;flex-direction:column;min-height:320px;">
  <!-- Number + Title row -->
  <div style="display:flex;align-items:flex-start;gap:10px;margin-bottom:6px;">
    <div style="background:#F06050;color:#fff;width:26px;height:26px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:13px;flex-shrink:0;font-family:'Inter',sans-serif;margin-top:2px;">[N]</div>
    <div style="font-family:'DM Serif Display',Georgia,serif;font-weight:400;font-size:22px;color:#2D2D2D;line-height:1.1;">[TITLE]</div>
  </div>

  <!-- Hook line -->
  <div style="font-size:13px;color:#5A5A5A;line-height:1.45;margin-bottom:12px;">[1 sentence hook]</div>

  <!-- VISUAL SLOT — swap in one of the 5 variants below -->
  <div style="margin-bottom:10px;">
    [VISUAL VARIANT]
  </div>

  <!-- OPTIONAL: Stat-pill pair -->
  <div style="display:grid;grid-template-columns:1fr 1fr;gap:6px;margin-top:auto;margin-bottom:10px;">
    <div style="background:#EDEBE6;border-radius:6px;padding:6px 8px;">
      <div style="font-size:8px;font-weight:800;color:#5A5A5A;text-transform:uppercase;letter-spacing:0.6px;margin-bottom:2px;">[LEFT LABEL]</div>
      <div style="font-size:11px;font-weight:700;color:#2D2D2D;line-height:1.2;">[LEFT VALUE]</div>
    </div>
    <div style="background:rgba(240,96,80,0.1);border-radius:6px;padding:6px 8px;">
      <div style="font-size:8px;font-weight:800;color:#F06050;text-transform:uppercase;letter-spacing:0.6px;margin-bottom:2px;">[RIGHT LABEL]</div>
      <div style="font-size:11px;font-weight:700;color:#2D2D2D;line-height:1.2;">[RIGHT VALUE]</div>
    </div>
  </div>
</div>

<!-- Bolded tagline printed BELOW the card (outside the card shell) -->
<div style="text-align:left;font-size:14px;font-weight:800;color:#2D2D2D;margin-top:6px;margin-bottom:4px;">[TAGLINE]</div>
```

### Visual variant: bar-chart

```html
<div style="background:#FAF7F2;border-radius:8px;padding:10px 12px;">
  <div style="display:flex;justify-content:space-between;margin-bottom:6px;font-size:8px;font-weight:700;color:#5A5A5A;text-transform:uppercase;letter-spacing:0.6px;">
    <span>[LEFT HEADER]</span><span>[RIGHT HEADER]</span>
  </div>
  <!-- Repeat per bar (3-4 bars) -->
  <div style="margin-bottom:6px;">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:2px;">
      <span style="font-size:10px;color:#5A5A5A;">[BAR LABEL]</span>
      <span style="font-size:10px;font-weight:700;color:#2D2D2D;">[VALUE]</span>
    </div>
    <div style="height:8px;background:rgba(0,0,0,0.06);border-radius:4px;overflow:hidden;">
      <div style="height:100%;width:[PERCENT]%;background:#F06050;border-radius:4px;"></div>
    </div>
  </div>
  <!-- Optional muted (dark) bar for deemphasis: background:#2D2D2D -->
</div>
```

### Visual variant: mockup (toggles / chat / search / inputs)

```html
<!-- Toggle rows mockup -->
<div style="background:#FAF7F2;border-radius:8px;padding:10px;display:flex;flex-direction:column;gap:6px;">
  <div style="display:flex;align-items:center;justify-content:space-between;background:#fff;border:1px solid #E3E1DC;border-radius:6px;padding:6px 8px;">
    <span style="font-size:10px;color:#2D2D2D;font-weight:600;">[TOGGLE LABEL]</span>
    <div style="width:22px;height:12px;background:#D5D3CE;border-radius:6px;position:relative;">
      <div style="position:absolute;top:1px;left:1px;width:10px;height:10px;background:#fff;border-radius:50%;"></div>
    </div>
    <span style="background:#EDEBE6;color:#5A5A5A;font-size:8px;font-weight:700;padding:1px 5px;border-radius:3px;">OFF</span>
  </div>
  <div style="display:flex;align-items:center;justify-content:space-between;background:#fff;border:1px solid #E3E1DC;border-radius:6px;padding:6px 8px;">
    <span style="font-size:10px;color:#2D2D2D;font-weight:600;">[TOGGLE LABEL]</span>
    <div style="width:22px;height:12px;background:#F06050;border-radius:6px;position:relative;">
      <div style="position:absolute;top:1px;right:1px;width:10px;height:10px;background:#fff;border-radius:50%;"></div>
    </div>
    <span style="background:rgba(240,96,80,0.15);color:#F06050;font-size:8px;font-weight:700;padding:1px 5px;border-radius:3px;">ON</span>
  </div>
</div>

<!-- Chat bubble mockup -->
<div style="background:#FAF7F2;border-radius:8px;padding:10px;display:flex;flex-direction:column;gap:5px;">
  <div style="align-self:flex-start;background:#fff;border:1px solid #E3E1DC;border-radius:10px 10px 10px 2px;padding:6px 10px;font-size:10px;color:#2D2D2D;max-width:80%;">[USER MSG]</div>
  <div style="align-self:flex-end;background:#F06050;color:#fff;border-radius:10px 10px 2px 10px;padding:6px 10px;font-size:10px;max-width:80%;">[REPLY]</div>
</div>

<!-- Search / input row mockup -->
<div style="background:#FAF7F2;border-radius:8px;padding:10px;">
  <div style="background:#fff;border:1px solid #E3E1DC;border-radius:6px;padding:6px 8px;font-size:10px;color:#5A5A5A;display:flex;align-items:center;gap:6px;">
    <img src="../icons/search.svg" style="width:12px;height:12px;opacity:0.6;" onerror="this.style.display='none'">
    <span>[PLACEHOLDER TEXT]</span>
  </div>
</div>
```

### Visual variant: config-block

```html
<div style="background:#1A1A1A;border-radius:8px;padding:0;overflow:hidden;font-family:'SFMono-Regular',Menlo,Consolas,monospace;">
  <!-- Traffic lights header -->
  <div style="background:#2D2D2D;padding:6px 10px;display:flex;align-items:center;gap:4px;">
    <div style="width:8px;height:8px;border-radius:50%;background:#FF5F57;"></div>
    <div style="width:8px;height:8px;border-radius:50%;background:#FEBC2E;"></div>
    <div style="width:8px;height:8px;border-radius:50%;background:#28C840;"></div>
    <div style="flex:1;text-align:center;font-size:9px;color:#8A8A8A;">[FILENAME]</div>
  </div>
  <!-- Key:value lines -->
  <div style="padding:10px 12px;display:flex;flex-direction:column;gap:4px;">
    <div style="font-size:10px;line-height:1.3;"><span style="color:#F06050;font-weight:700;">[KEY]:</span> <span style="color:#F0EDE8;">[VALUE]</span></div>
    <!-- Repeat 3-5 lines -->
  </div>
</div>
```

### Visual variant: stat-bar

```html
<div style="background:#FAF7F2;border-radius:8px;padding:12px;">
  <div style="display:flex;align-items:baseline;justify-content:space-between;margin-bottom:6px;">
    <span style="font-family:'DM Serif Display',Georgia,serif;font-size:28px;color:#F06050;line-height:1;">~[NUMBER]</span>
    <span style="font-size:10px;color:#5A5A5A;font-weight:600;">[UNIT]</span>
  </div>
  <div style="height:8px;background:rgba(0,0,0,0.06);border-radius:4px;overflow:hidden;margin-bottom:4px;">
    <div style="height:100%;width:[PERCENT]%;background:#F06050;border-radius:4px;"></div>
  </div>
  <div style="font-size:10px;color:#5A5A5A;font-style:italic;">[CAPTION — e.g., "80% of daily usage"]</div>
</div>
```

### Visual variant: chat-bubble

```html
<div style="background:#FAF7F2;border-radius:8px;padding:12px;">
  <div style="background:#fff;border:1px solid #E3E1DC;border-radius:10px;padding:10px 12px;font-family:'DM Serif Display',Georgia,serif;font-style:italic;font-size:14px;color:#2D2D2D;line-height:1.35;position:relative;">
    "[QUOTE]"
    <div style="position:absolute;bottom:-6px;left:14px;width:12px;height:12px;background:#fff;border-right:1px solid #E3E1DC;border-bottom:1px solid #E3E1DC;transform:rotate(45deg);"></div>
  </div>
  <div style="font-size:9px;color:#F06050;font-weight:700;text-transform:uppercase;letter-spacing:0.5px;margin-top:10px;">— [ATTRIBUTION]</div>
</div>
```

### visualized-card quality rules

- Don't mix more than 2 visual variants inside a single row — variety between rows is fine, but a row should read as a set
- Keep card heights balanced: set `min-height:320px` on every card in a visualized-card row so short-visual cards don't shrink
- Stat pills are optional. Skip them when the visual already tells the full story (chat-bubble, config-block)
- The bolded tagline lives OUTSIDE the card, below it. Do not put it inside
- Bars and percent fills must be real data extracted from the content, not decorative — if the input doesn't imply numbers, use `mockup`, `config-block`, or `chat-bubble` instead
- Coral (`#F06050`) is reserved for emphasis. In bar-chart, the KEY comparison bar is coral; others are muted/dark
- No rainbow colors. Everything stays in the brand palette.

---

## Flow Diagram Layout (Mohammed Kasujee style)

**Reference:** `/Users/igetov/Tools/life-os/Learning Infographic/reference-formats/1776412127372.jpeg`

Hand-drawn, sketchy, casual feel. A vertical stack of 3-5 cards with weaving coral arrows between them and outcome pill badges on each card. Best for linear "here's the system, step by step" content where each step produces a distinct outcome.

### Fonts

Flow-diagram uses a **handwritten body font** to match the aesthetic. Add this Google Fonts link to the HTML head:

```html
<link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display&family=Inter:wght@400;500;600;700;800;900&family=Kalam:wght@400;700&display=swap" rel="stylesheet">
```

Use `'Kalam', 'Inter', sans-serif` for card bodies and `'DM Serif Display', Georgia, serif` for the title and card titles. Title gets a coral brush-style underline via a child span.

### Flow Diagram Design Rules

- **Width:** 1197px
- **Height:** ~1600-2000px (depends on step count; each card ~280-320px tall)
- **Background:** `#EDEBE6` (brand cream)
- **Cards:** Full-width, `3px solid #2D2D2D` border, `18px` border-radius, subtle `4px 4px 0 0 rgba(0,0,0,0.15)` offset shadow (sketchy feel), optional very-slight rotation between `-0.4deg` and `0.4deg` per card for organic feel
- **Card background:** `#FFFFFF`
- **Step number circle:** 48px circle, `3px solid #2D2D2D`, white background, DM Serif 26px, centered
- **Title:** 24px, Inter 900 SMALL CAPS, letter-spacing 1px
- **Qualifier (parenthetical):** 14px, Kalam 400 italic, color `#5A5A5A`
- **Body text:** 16px Kalam 400, line-height 1.5, color `#2D2D2D`
- **Outcome pill:** right-aligned, `#2D2D2D` background (or `#F06050` for key outcomes), white text, 12px Inter 800 uppercase, `8px 14px` padding, border-radius 20px, leading `→` arrow. Use coral (`#F06050`) for the first and last cards, dark (`#2D2D2D`) for middle cards
- **Illustration icon:** Lucide SVG, 64px, positioned right side of card, opacity 1.0, stroke color `#2D2D2D`
- **Weaving arrow:** SVG path between each pair of cards, 80-100px tall, alternates left-to-right and right-to-left, coral color, `stroke-width:4`, rounded endpoints, arrowhead marker

### Flow Diagram Card Template

```html
<!-- Single step card -->
<div style="background:#fff;border:3px solid #2D2D2D;border-radius:18px;padding:22px 26px;box-shadow:4px 4px 0 0 rgba(0,0,0,0.15);transform:rotate(-0.3deg);position:relative;margin-bottom:8px;">
  <div style="display:flex;align-items:flex-start;gap:18px;">
    <!-- Step number circle -->
    <div style="width:48px;height:48px;border-radius:50%;border:3px solid #2D2D2D;background:#fff;display:flex;align-items:center;justify-content:center;font-family:'DM Serif Display',Georgia,serif;font-size:26px;color:#2D2D2D;flex-shrink:0;">[N]</div>

    <!-- Content column -->
    <div style="flex:1;">
      <div style="margin-bottom:8px;">
        <span style="font-family:'Inter',sans-serif;font-weight:900;font-size:24px;color:#2D2D2D;text-transform:uppercase;letter-spacing:1px;">[TITLE]</span>
        <span style="font-family:'Kalam',cursive;font-size:14px;color:#5A5A5A;font-style:italic;margin-left:6px;">([QUALIFIER])</span>
      </div>
      <div style="font-family:'Kalam',cursive;font-size:16px;color:#2D2D2D;line-height:1.5;margin-bottom:12px;">[BODY — 1-2 short sentences]</div>
      <div style="display:inline-flex;align-items:center;gap:6px;background:#F06050;color:#fff;padding:8px 14px;border-radius:20px;font-family:'Inter',sans-serif;font-weight:800;font-size:12px;text-transform:uppercase;letter-spacing:0.8px;">
        <span>→</span><span>[OUTCOME]</span>
      </div>
    </div>

    <!-- Illustration icon -->
    <div style="flex-shrink:0;width:80px;display:flex;align-items:center;justify-content:center;">
      <img src="../icons/[icon-name].svg" style="width:64px;height:64px;opacity:1;filter:brightness(0);" onerror="this.style.display='none'">
    </div>
  </div>
</div>
```

### Flow Diagram Weaving Arrow Template

Place between each pair of adjacent cards. Alternate direction (left-to-right on odd transitions, right-to-left on even).

**Path shape:** use `Q...T...` smooth-continuation to get the graceful S-curve sweep from one side, across the middle, and down to the opposite side. This matches the Kasujee reference and looks more hand-drawn than a simple single-arc cubic. The `T` command reflects the previous control point, creating an organic weave.

**Arrowhead approach — weave the curve, finish with a short straight-down segment, then draw an explicit filled triangle. NO markers, NO open V.**

Why not markers: `marker-end` with `orient="auto"` produced bad results on diagonal Q…T… tangents — triangles got clipped by the viewBox, `refX`/`refY` tuning was fragile, and the marker rotation never matched the line cap cleanly.

Why not open V whiskers: when the end tangent is diagonal, one whisker ends up collinear with the incoming curve and visually disappears into it. The arrowhead reads as a single stub rather than an arrow.

**Working pattern**: extend the Q…T… weave with a short vertical `L` segment so the end tangent is straight down, then draw a coral-filled triangle pointing down at the endpoint. The triangle's back overlaps the line end (line terminates ~12 units before the tip), so they read as one continuous arrow shape. `overflow:visible` on the SVG is still required because the triangle extends a bit past the viewBox.

```html
<!-- Arrow going left-to-right (after odd cards) -->
<div style="height:84px;position:relative;margin:-4px 0;">
  <svg width="100%" height="84" viewBox="0 0 1100 84" xmlns="http://www.w3.org/2000/svg" style="overflow:visible;">
    <!-- weave sweep + short straight-down terminal segment -->
    <path d="M 110 0 Q 110 40, 550 40 T 1005 58 L 1005 70" stroke="#F06050" stroke-width="4" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
    <!-- filled triangle pointing down; back at y=60 overlaps line end at y=70 -->
    <polygon points="1005,82 992,60 1018,60" fill="#F06050"/>
  </svg>
</div>

<!-- Arrow going right-to-left (after even cards) -->
<div style="height:84px;position:relative;margin:-4px 0;">
  <svg width="100%" height="84" viewBox="0 0 1100 84" xmlns="http://www.w3.org/2000/svg" style="overflow:visible;">
    <path d="M 990 0 Q 990 40, 550 40 T 95 58 L 95 70" stroke="#F06050" stroke-width="4" fill="none" stroke-linecap="round" stroke-linejoin="round"/>
    <polygon points="95,82 82,60 108,60" fill="#F06050"/>
  </svg>
</div>
```

**Path anatomy**:
- `M <startX> 0` — start at the top edge
- `Q <startX> 40, 550 40` — quarter-curve outward from start, arriving at mid-point going horizontal
- `T <endX> 58` — T-continuation reflects the control, sweeping across to the opposite side
- `L <endX> 70` — final straight-down segment. This is the critical piece: it resets the end tangent to vertical so the triangle's orientation is predictable.

**Triangle anatomy** (tip at endX,82; back at y=60):
- tip: (endX, 82) — 12 units past the line end at (endX, 70)
- back-left: (endX - 13, 60)
- back-right: (endX + 13, 60)
- 26 units wide × 22 units tall. Big enough to read as a solid arrowhead.
- The line's end at y=70 with 2px round cap sits INSIDE the triangle (which spans y=60 to y=82 at the center), so the two shapes merge visually with no gap.

**Rules:**
- Always use the `Q…T…L` pattern so the end tangent is vertical.
- Always use a filled `<polygon>` for the tip — open V paths fail when a whisker aligns with the incoming curve.
- Keep `overflow:visible` on the SVG.
- Do NOT use `marker-end`. It's been tried and failed multiple times; this explicit approach is the canonical solution.

Make each marker id unique (`arrowR1`, `arrowL1`, `arrowR2`, `arrowL2`, etc.) so multiple arrows render correctly in one document.

### Flow Diagram HTML Skeleton

```html
<div id="infographic-root" style="
  width: 1197px;
  background: #EDEBE6;
  font-family: 'Inter', sans-serif;
  color: #2D2D2D;
  padding: 48px 44px 24px;
  position: relative;
  box-sizing: border-box;
">
  <!-- TITLE -->
  <div style="text-align:center;margin-bottom:12px;">
    <h1 style="font-family:'DM Serif Display',Georgia,serif;font-size:58px;font-weight:400;line-height:1.1;margin:0;color:#2D2D2D;">
      [TITLE — with <span style="position:relative;display:inline-block;">HIGHLIGHT<span style="position:absolute;left:-4px;right:-4px;bottom:2px;height:12px;background:#F06050;opacity:0.45;border-radius:50% 30% 50% 40% / 50% 60% 40% 50%;z-index:-1;"></span></span>]
    </h1>
    <p style="font-family:'Kalam',cursive;font-size:18px;color:#2D2D2D;margin:14px 0 0;">[SUBTITLE]</p>
  </div>

  <!-- STEPS + ARROWS (alternate) -->
  [Card 1]
  [Arrow R→L]
  [Card 2]
  [Arrow L→R]
  [Card 3]
  [Arrow R→L]
  [Card 4]

  <!-- Attribution line -->
  <div style="text-align:center;margin:20px 0 12px;font-family:'Kalam',cursive;font-size:14px;color:#5A5A5A;font-style:italic;">[ATTRIBUTION]</div>

  <!-- FOOTER — standard compact dark bar -->
  [Standard footer]
</div>
```

### Flow Diagram Quality Rules

- 3-5 steps only. Anything longer becomes hard to follow and the page gets too tall
- Arrows MUST alternate direction (left/right/left/right) to create the weaving feel
- First and last outcome pills use coral; middle ones use dark (`#2D2D2D`) for hierarchy
- Each card MUST have an illustration icon (64px), not the usual 56px watermark-style icon — icons here are primary visual elements
- Kalam handwritten font is REQUIRED for body and qualifier. Never swap it for Inter
- Subtle card rotation (-0.5deg to 0.5deg) and offset shadow are required for the sketchy feel — don't flatten
- No number badge in the top-left corner of the card. The 48px circled number lives INSIDE the card, left-aligned with body content
- Title can use a coral organic-shape highlight behind one word (see template). Keep it loose, not a clean rectangle

---

## Centerpiece Layout (Dora Vanourek style)

**Reference:** `/Users/igetov/Tools/life-os/Learning Infographic/reference-formats/1776494977143.jpeg`

Radial layout with a large hero silhouette in the center and 6 numbered cards arranged around it (3 top, 3 bottom). Best for listicles tied to a persona or single identity ("7 things your [audience] wishes you knew", "5 habits of [archetype]"). Compact, high-impact, scroll-stopping.

### Centerpiece Design Rules

- **Width:** 1197px
- **Height:** ~1400-1500px (squarer than other layouts — this one is deliberately less tall)
- **Background:** `#EDEBE6` (brand cream)
- **Grid:** 3 cols × 3 rows. Center cell holds the hero illustration. Surrounding 6 cells hold the cards. Optional 7th card overlays the center-left at medium z-index.
- **Hero illustration:** Lucide icon at 240px, color `#1A1A1A`, opacity 1.0. Placed in the center grid cell with `display:flex;align-items:center;justify-content:center`. The user may later drop a commissioned silhouette PNG into `icons/hero-[name].png` to replace it
- **Cards:** White background, `1px solid #D5D3CE`, `14px` border-radius, subtle shadow `0 2px 6px rgba(0,0,0,0.04)`. No coral accent top bar here — card color comes from the numbered header pill
- **Card number header:** pill-shaped `#F06050` background spanning top-left, white text, DM Serif 20px `[N].`
- **Card title:** 18px Inter 800, color `#2D2D2D`, line-height 1.2
- **Card body:** 13px Inter 400, color `#5A5A5A`, line-height 1.5
- **Action bullet:** single `→` line, 12px Inter 700, color `#F06050`, italic

### Centerpiece Card Template

```html
<div style="background:#fff;border:1px solid #D5D3CE;border-radius:14px;padding:16px 16px 14px;box-shadow:0 2px 6px rgba(0,0,0,0.04);display:flex;flex-direction:column;gap:6px;min-height:220px;">
  <div style="display:flex;align-items:baseline;gap:6px;margin-bottom:2px;">
    <span style="font-family:'DM Serif Display',Georgia,serif;font-size:22px;color:#F06050;line-height:1;">[N].</span>
    <span style="font-family:'Inter',sans-serif;font-weight:800;font-size:18px;color:#2D2D2D;line-height:1.15;">[TITLE]</span>
  </div>
  <div style="font-size:13px;color:#5A5A5A;line-height:1.5;">[BODY — 1-2 short sentences]</div>
  <div style="margin-top:auto;font-size:12px;font-weight:700;color:#F06050;font-style:italic;line-height:1.4;">→ [ACTION LINE]</div>
</div>
```

### Centerpiece Hero Template

```html
<div style="grid-column:2;grid-row:2;display:flex;align-items:center;justify-content:center;">
  <img src="../icons/[hero-icon].svg" style="width:240px;height:240px;filter:brightness(0);" onerror="this.style.display='none'">
</div>
```

The `filter:brightness(0)` turns the default Lucide stroke black to make it silhouette-like. If a commissioned PNG is dropped in (`icons/hero-[name].png`), remove the filter.

#### Commissioning the hero silhouette

The default Lucide icon is the placeholder. For a real commissioned silhouette, there are two paths — same pattern as the carousel skill:

- **Path A — Gemini MD file (manual).** Write a single image-prompt for the hero silhouette to `Learning Infographic/icons/hero-[name]-prompt.md` using the style bible at `/Users/igetov/Tools/life-os/config/illustration-style-bible.md`. Tell the user to paste into Gemini and save the PNG to `Learning Infographic/icons/hero-[name].png`. Default when the user says "write the prompt" / "generate Gemini prompt" / nothing specific.
- **Path B — codex CLI (automated).** Triggered when the user says "run codex" / "use codex image gen" / "commission the hero via codex". Claude writes a single prompt to `/tmp/codex-hero-[name].txt` (preamble + one slide block with absolute save path) and runs:
  ```bash
  codex exec --full-auto --skip-git-repo-check - < /tmp/codex-hero-[name].txt
  ```
  Save path inside the prompt: `/Users/igetov/Tools/life-os/Learning Infographic/icons/hero-[name].png`. After the run, if the file is opaque, apply the `_key-alpha.py` logic from the carousel skill to key the near-white background to alpha (drop the script next to the PNG, edit the `SLIDES` list to the single hero filename, run, delete the script).

Once the PNG is in place, remove `filter:brightness(0)` from the Centerpiece Hero Template and swap the `src` to `../icons/hero-[name].png`.

### Centerpiece HTML Skeleton

```html
<div id="infographic-root" style="
  width: 1197px;
  background: #EDEBE6;
  font-family: 'Inter', sans-serif;
  color: #2D2D2D;
  padding: 40px 44px 24px;
  position: relative;
  box-sizing: border-box;
">
  <!-- TITLE with big numeric badge -->
  <div style="text-align:center;margin-bottom:18px;display:flex;align-items:center;justify-content:center;gap:14px;">
    <div style="background:#F06050;color:#fff;font-family:'DM Serif Display',Georgia,serif;font-size:54px;width:72px;height:72px;display:flex;align-items:center;justify-content:center;border-radius:8px;line-height:1;">[COUNT]</div>
    <h1 style="font-family:'DM Serif Display',Georgia,serif;font-size:52px;font-weight:400;line-height:1.05;margin:0;color:#2D2D2D;text-align:left;">[TITLE REMAINDER]</h1>
  </div>
  <div style="text-align:center;font-size:14px;color:#5A5A5A;font-style:italic;margin-bottom:18px;">[BYLINE]</div>

  <!-- 3×3 RADIAL GRID -->
  <div style="display:grid;grid-template-columns:1fr 1fr 1fr;grid-template-rows:auto auto auto;gap:14px;margin-bottom:18px;">
    [Card 1 — row 1 col 1]
    [Card 2 — row 1 col 2]
    [Card 3 — row 1 col 3]

    [Card 4 — row 2 col 1]
    [Hero hero template — row 2 col 2]
    [Card 5 — row 2 col 3]

    [Card 6 — row 3 col 2 spanning 3 cols? — OR move cards 5/6/7 to bottom row]
  </div>

  <!-- Closing line band above footer -->
  <div style="background:#fff;border:1px solid #D5D3CE;border-radius:10px;padding:12px 18px;text-align:center;font-size:14px;color:#2D2D2D;font-style:italic;margin-bottom:10px;">[CLOSING LINE]</div>

  <!-- FOOTER — standard compact dark bar -->
  [Standard footer]
</div>
```

### Recommended card placement for 6 items

```
Row 1: [Card 1] [Card 2] [Card 3]
Row 2: [Card 4] [ HERO ] [Card 5]
Row 3: [      ] [Card 6] [      ]
```

For the 7-card variant, place `Card 4` and `Card 5` on row 2 flanking the hero, and put three cards (`Card 6`, `Card 7`, plus one more) in row 3. If you have exactly 7 items, do 3-top / 1-middle-left + hero + 1-middle-right / 3-bottom but collapse the bottom row to `repeat(3,1fr)` so cards stay evenly sized.

### Centerpiece Quality Rules

- Exactly 6 cards for the clean variant. 7 requires explicit layout overrides
- Hero must be in the exact center cell (row 2, col 2). Don't offset it
- All 6 cards must have identical heights (`min-height:220px`) so the grid feels balanced
- The main title should feature a big coral numeric badge matching the count (e.g., a coral "7" block before "Things Your Team Wishes You Knew") — this is the signature move of this layout
- Every card ends with a single `→` action line in coral italic. No multi-bullet lists
- Byline below the title is REQUIRED (e.g., "by Ivan Getov")
- Closing line above footer is REQUIRED — 1 sentence that summarizes or lands the payoff
- If the content has more than 7 items, switch to `framework-grid`. Centerpiece does not scale past 7

---

## Step 4: Write the HTML file

Write the HTML to the **`infographics/`** subfolder of the Learning Infographic project:
`/Users/igetov/Tools/life-os/Learning Infographic/infographics/infographic-[slug]-[YYYY-MM-DD].html`

The project layout (as of 2026-04-19):

```
Learning Infographic/
├── scripts/              (export-png.mjs, export-gif.mjs, get-icons.mjs, test-frame.mjs)
├── infographics/         (← write new HTML files here)
├── reference-formats/    (reference screenshots for layouts)
├── assets/               (misc assets)
├── icons/                (shared Lucide SVG pool — referenced via ../icons/ from HTML)
├── output/               (generated PNGs — referenced via ../output/ NOT needed, script writes here)
├── node_modules/
├── profile.png           (referenced via ../profile.png from HTML)
├── package.json
└── package-lock.json
```

**Critical:** Because HTML files live in `infographics/`, all resource references MUST use `../` paths:
- `src="../icons/[name].svg"` (NOT `src="icons/..."`)
- `src="../profile.png"` (NOT `src="profile.png"`)

## Step 5: Export to PNG

Run the export script from project root, passing the path to the HTML file:

```bash
cd "/Users/igetov/Tools/life-os/Learning Infographic" && node scripts/export-png.mjs infographics/infographic-[slug]-[YYYY-MM-DD].html
```

This runs puppeteer headless, waits for Google Fonts to load, and screenshots `#infographic-root`. The PNG is saved to the root-level `output/` directory with the HTML's basename.

**IMPORTANT:** If `profile.png` is missing at the project root, the footer avatar won't render. Copy from the sibling LinkedIn Infographic project if needed:
```bash
cp "/Users/ivangetov/Programming Projects/LinkedIn Infographic/public/profile.png" "/Users/igetov/Tools/life-os/Learning Infographic/profile.png" 2>/dev/null
```

After export, show the PNG to the user using the Read tool so they can see the result immediately.

## Step 5b: Export SVG Icons

After exporting the PNG, save each SVG icon used in the infographic as a standalone file in the root-level icons directory:
`/Users/igetov/Tools/life-os/Learning Infographic/icons/`

(HTML files reference this as `../icons/[name].svg` because they live in `infographics/`.)

Name each file with a numbered prefix matching its card number and a descriptive name:
- `01-shield-check.svg`, `02-file-check.svg`, `03-hard-hat.svg`, etc.

Each SVG file should be a clean standalone SVG with `xmlns="http://www.w3.org/2000/svg"` and `viewBox="0 0 24 24"` at the native 24x24 size (the HTML scales them up). This lets the user browse the icons folder and swap in custom replacements with matching filenames. When regenerating an infographic, check if custom icons already exist in this folder and use those instead of the defaults.

## Step 6: Report

```
## Infographic Generated

**HTML:** [html path]
**PNG:** [png path]
**Layout:** [layout] | **Cards:** [card-style] | **Sections:** [count]

**Suggestions:** [alternatives to try]
```

---

## Section Label Reference

| --sections | Label 1 | Label 2 | Label 3 |
|-----------|---------|---------|---------|
| `what-how-best` | What it is | How to implement | Best practices |
| `why-apply-mistake` | Why it matters | Apply it | Common mistake |
| `what-why-action` | What | Why it matters | Action step |

## Quality Checklist

Before writing HTML, verify:
- [ ] Title is 62px serif — large and readable
- [ ] No subtitle (unless explicitly requested)
- [ ] Card titles are 34px serif for ALL cards (same size everywhere) — easy to scan
- [ ] Body text is 15px for 2-col, 14px for 3-col — comfortable reading size
- [ ] Numbered steps use ① ② ③ characters
- [ ] Every card has a 26px SVG icon (opacity 0.2) in top-right
- [ ] Number badges are coral circles (not dark squares)
- [ ] Footer is a compact dark bar with name visible
- [ ] Layout uses 2 columns for framework-grid
- [ ] Portrait orientation — content fills vertical space naturally (don't force a height)
- [ ] All fonts match Sanders/Donnelly reference sizes — NEVER shrink fonts to fit
- [ ] Grid varies across rows (mix 2-col and 3-col rows, not uniform throughout)
- [ ] Only ONE 3-column row — rest are 2-column to maintain tall portrait shape
- [ ] Card styles vary (don't use the same template for all cards)
- [ ] 3-column cards use smaller fonts (20px title, 13px body) than 2-column cards (26px title, 14px body)
- [ ] Last section uses a full-width card with a different format (inline-badges or definition-list)
- [ ] Dark quote bar before footer for a strong visual close
- [ ] Final output is tall portrait (~1080×1400-1600 at 1x) — NOT short/squat

### Additional checks for `cheat-sheet` layout:
- [ ] All cards use brand colors (white/cream/dark, coral accents). NO rainbow pastels.
- [ ] At least 2 sections span 2 columns for visual variety
- [ ] Mix of card styles (three-section, arrow-bullets, definition-list)
- [ ] 1-2 dark cards for visual contrast
- [ ] Card titles are 24-26px serif (smaller than framework-grid's 34px)
- [ ] Body text is 13px minimum
- [ ] Grid uses 3 columns with irregular span patterns (not uniform)
- [ ] Subtitle is included (required for cheat sheets)
- [ ] No section has more than 8 items (split if needed)

### Additional checks for `progression` layout:
- [ ] Levels displayed highest-to-lowest (top = most advanced)
- [ ] Each level has BOTH "What This Looks Like" bullets AND "Where Your Time Goes" bar charts
- [ ] Bar chart percentages within each level roughly sum to 100%
- [ ] Transition labels exist between every pair of adjacent levels
- [ ] Vertical annotation text on the right edge
- [ ] Warm color gradient (lightest at bottom, richest at top)
- [ ] Context-setting subtitle below the main title

### Additional checks for `visualized-card` style:
- [ ] Every card has exactly one visual slot (bar-chart / mockup / config-block / stat-bar / chat-bubble)
- [ ] Visual data comes from the source content — no decorative fake numbers
- [ ] All cards in a row share the same visual variant for rhythm
- [ ] Stat-pill pair is optional; only used when it adds information the visual doesn't
- [ ] Bold tagline sits BELOW the card shell, not inside
- [ ] Card `min-height` is set (≥320px) so neighbors don't collapse to different heights
- [ ] Only coral (`#F06050`) is used for emphasis — no rainbow in bars or mockup accents

### Additional checks for `flow-diagram` layout:
- [ ] Kalam font loaded in Google Fonts link
- [ ] 3-5 step cards only — no more
- [ ] Weaving arrows alternate direction (R/L/R/L) between cards
- [ ] Each arrow has a unique marker id (arrowR1, arrowL1, arrowR2, ...)
- [ ] Each card has a 48px hand-drawn circled number inside the card (NOT the standard top-left badge)
- [ ] Each card has a 64px illustration icon on the right with `filter:brightness(0)` for sketch feel
- [ ] First and last outcome pills use coral; middle pills use dark (`#2D2D2D`)
- [ ] Subtle `-0.4deg` to `0.4deg` rotation applied to cards + 4px offset shadow
- [ ] Title uses organic coral shape highlight (not a clean rectangle) behind one word
- [ ] Subtitle is in Kalam, not Inter

### Additional checks for `centerpiece` layout:
- [ ] Exactly 6 cards (or 7 with explicit layout overrides)
- [ ] Hero illustration sits in center cell (row 2, col 2) at 240px
- [ ] Main title includes a large coral numeric badge matching the list count
- [ ] Byline is present directly below the title
- [ ] All cards share identical `min-height` (220px) for balanced grid
- [ ] Every card ends with ONE `→` coral italic action line — no multi-bullet lists
- [ ] Closing-line band exists above the footer
- [ ] If content exceeds 7 items, switch to `framework-grid` instead of cramming
- [ ] No accent top bar on the cards — visual hierarchy comes from the coral number + hero only
