---
name: visualize-infographic
description: Generate a branded LinkedIn infographic as a self-contained HTML file. Use when the user wants to create an infographic, visual framework, numbered list, reference guide, or comparison table for LinkedIn. Triggers on requests like "create an infographic", "make a visual for LinkedIn", "turn this into an infographic", "visualize this framework".
argument-hint: "[--layout framework-grid|staircase|reference-table|magazine] [--card-style three-section|title-body-tip|numbered-steps] [--sections what-how-best|why-apply-mistake|what-why-action] [--columns 2|3] [--highlight 'words'] [--subtitle 'text'] [--include-checklist] [--include-hero] [--footer-cta 'text'] <content>"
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

## Arguments

The argument string is available as `$ARGUMENTS`. Parse it according to these rules:

### Flags (all optional)

| Flag | Default | Description |
|------|---------|-------------|
| `--layout L` | `framework-grid` | Overall layout: `framework-grid`, `staircase`, `reference-table`, `magazine` |
| `--card-style S` | `three-section` | Card internal structure: `three-section`, `title-body-tip`, `numbered-steps`, `arrow-bullets`, `inline-badges`, `definition-list` |
| `--sections P` | `what-how-best` | Label pattern for three-section cards: `what-how-best`, `why-apply-mistake`, `what-why-action` |
| `--columns N` | auto (3 for ≤9, 4 for 10+) | Grid columns for framework-grid |
| `--title T` | (auto from content) | Main title text |
| `--highlight H` | (none) | Word(s) in title to highlight with accent background |
| `--subtitle S` | (none) | Italic subtitle below title |
| `--include-checklist` | `false` | Add dark-background checklist section at bottom |
| `--include-hero` | `false` | Add hero image slot |
| `--footer-cta T` | `Follow for more` | CTA button text in footer |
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
  photoUrl: "profile.png"

WIDTH: 1197px
MAX HEIGHT: ~1500px (tall portrait, matches top LinkedIn creators)
```

## SVG Icons — Dynamic from Lucide (1,900+ icons)

Every card MUST have an icon. Icons are sourced from the **Lucide** icon library (1,900+ clean line-art icons) installed at:
`/Users/ivangetov/Programming Projects/Learning Infographic/node_modules/lucide-static/icons/`

**Place each icon in the top-right of each card** using `<img>` tags referencing SVG files in the `icons/` folder:

```html
<img src="icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">
```

Icons are **56px × 56px** at **opacity 0.3** (large and visible, like Sanders references). The `onerror` handler hides the icon gracefully if the file doesn't exist.

**Custom icons:** The user can replace any SVG in the `icons/` folder with their own custom-designed version. The HTML references icons by filename (e.g., `icons/filter.svg`), so dropping a custom `filter.svg` in the folder automatically replaces it.

**Default icons:** Lucide SVGs are copied to the `icons/` folder as defaults. Run this to populate defaults for any icon:
```bash
cp "node_modules/lucide-static/icons/[name].svg" "icons/[name].svg"
```

### How to get icon SVGs

Use the `get-icons.mjs` utility in the Learning Infographic project:

```bash
# Get SVG markup for specific icons (cleaned, 20x20, ready to inline)
cd "/Users/ivangetov/Programming Projects/Learning Infographic"
node get-icons.mjs wrench target eye users clock

# Search for icons by keyword
node get-icons.mjs --search shield
node get-icons.mjs --search chart
node get-icons.mjs --search factory

# Get as JSON map (useful for bulk extraction)
node get-icons.mjs --json wrench target eye users
```

**During HTML generation, you MUST:**
1. Decide which icon names to use for each section (see guide below)
2. Run `node get-icons.mjs --json [icon1] [icon2] ...` to get all SVG markup at once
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
- Icon in card: `26px × 26px`, positioned top-right (`top:16px;right:16px`), `opacity: 0.2`, color: `#5A5A5A`

**FOOTER — compact dark bar (Sanders-style):**
```html
<div style="background:#1A1A1A;border-radius:10px;padding:12px 20px;display:flex;align-items:center;gap:12px;">
  <img src="profile.png" alt="Ivan Getov" style="width:32px;height:32px;border-radius:50%;object-fit:cover;border:2px solid #F06050;flex-shrink:0;">
  <div style="font-family:'DM Serif Display',Georgia,serif;font-size:17px;color:#F0EDE8;">Ivan Getov</div>
  <div style="font-size:12px;color:#F0EDE8;opacity:0.6;flex:1;">I help plants and manufacturing teams perform better by fixing the system, not blaming the people.</div>
  <div style="background:#F06050;color:#fff;padding:7px 18px;border-radius:6px;font-weight:700;font-size:11px;white-space:nowrap;">[FOOTER CTA]</div>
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
- Icon: `22px` (instead of 26px)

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
  <div style="background:#1A1A1A;border-radius:10px;padding:12px 20px;display:flex;align-items:center;gap:12px;">
    <img src="profile.png" alt="Ivan Getov" style="width:32px;height:32px;border-radius:50%;object-fit:cover;border:2px solid #F06050;flex-shrink:0;">
    <div style="font-family:'DM Serif Display',Georgia,serif;font-size:17px;color:#F0EDE8;">Ivan Getov</div>
    <div style="font-size:12px;color:#F0EDE8;opacity:0.6;flex:1;">I help plants and manufacturing teams perform better by fixing the system, not blaming the people.</div>
    <div style="background:#F06050;color:#fff;padding:7px 18px;border-radius:6px;font-weight:700;font-size:11px;white-space:nowrap;">[FOOTER CTA]</div>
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
  <img src="icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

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
  <img src="icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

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
  <img src="icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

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
  <img src="icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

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
  <img src="icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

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
  <img src="icons/[icon-name].svg" style="position:absolute;top:14px;right:14px;width:56px;height:56px;opacity:0.3;" onerror="this.style.display='none'">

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

## Step 4: Write the HTML file

Write the HTML to the **Learning Infographic project directory**:
`/Users/ivangetov/Programming Projects/Learning Infographic/infographic-[slug]-[YYYY-MM-DD].html`

This directory has the export tooling (puppeteer + export script) already set up.

## Step 5: Export to PNG

After writing the HTML file, automatically export it to PNG using the export script:

```bash
cd "/Users/ivangetov/Programming Projects/Learning Infographic" && node export-png.mjs infographic-[slug]-[YYYY-MM-DD].html
```

This runs puppeteer headless, waits for Google Fonts to load, and screenshots `#infographic-root` at 2x resolution. The PNG is saved to the `output/` directory.

**IMPORTANT:** If the user's `profile.png` needs to be in the same directory for the footer to render, ensure it exists. Copy from `public/profile.png` in the sibling LinkedIn Infographic project if needed:
```bash
cp "/Users/ivangetov/Programming Projects/LinkedIn Infographic/public/profile.png" "/Users/ivangetov/Programming Projects/Learning Infographic/profile.png" 2>/dev/null
```

After export, show the PNG to the user using the Read tool so they can see the result immediately.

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
