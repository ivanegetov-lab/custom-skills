---
name: visualize-carousel
description: Generate a branded LinkedIn carousel as a self-contained HTML file, plus a matching Gemini Nano Banana Pro image-prompts MD file for commissioned slide illustrations, then export to PDF. Use when the user wants to create a LinkedIn carousel, slide deck, or multi-slide visual for LinkedIn. Triggers on requests like "create a carousel", "make a slide deck for LinkedIn", "turn this into a carousel", "carousel version of this post".
---

Generate a branded LinkedIn carousel. Each carousel ships as **three deliverables**:

1. **HTML file** — self-contained, one `.carousel-slide` div per slide, all stacked vertically for preview
2. **Image-prompts MD file** — one Gemini Nano Banana Pro prompt per pertinent slide (cover + content slides), ready to copy-paste
3. **PDF** — slices each slide and combines via puppeteer + Python PIL

The design language matches `visualize-infographic`: warm cream (#EDEBE6), coral accent (#F06050), DM Sans + DM Serif Display, Ivan Getov footer.

## The two-phase workflow (critical)

Carousels are commissioned-art-first. Follow this flow every time:

**PHASE 1 — Draft (this skill generates everything below in one run):**
1. HTML file with all slides laid out, using **CSS-SVG placeholder brushstrokes** behind numbers (inline SVG, not the PNG yet — so the preview works immediately without any assets)
2. Image-prompts MD file with one prompt per content slide + cover
3. Initial PDF export (placeholder style, no commissioned art yet)

**User commissions via Gemini Nano Banana Pro:**
- Reads the MD file prompts
- Generates PNGs from each
- Saves to `linked-in carousel/public/commissions/<slug>/slide-NN.png` (and `slide-01-cover.png`)

**PHASE 2 — Swap (triggered when user says "commissions are done" or equivalent):**
1. Replace CSS-SVG brushstrokes with `public/coral-highlight.png` behind every number badge
2. Replace any dark wrong/right cards on content slides with `<img>` tags pointing to commissioned PNGs
3. Update cover slide to use commissioned cover PNG (or keep existing if user chose not to redo)
4. Re-export PDF

Never skip Phase 2 when commissions are done. Never try to generate both phases in one pass — the user needs time to commission.

## CRITICAL DESIGN CONSTRAINTS

**Slide dimensions:**
- **Default: 1080 × 1350 px (4:5 portrait)** — proven to work with the commissioned-image layout below
- **Square: 1080 × 1080 px (1:1)** — use only if `--aspect square` is passed and the content is very tight

**Slide count: 7 slides total is the sweet spot.**
- 1 cover slide
- 5 content slides (numbered 1–5)
- 1 closing slide

If the content has more than 5 points, group or cut — don't sprawl past 5 content slides unless the user explicitly asks for more.

**The 40/60 split is the density rule (learned from Charlie Hills' reference carousel):**
- Top 35%: number + title + step indicator
- Middle 45-50%: **commissioned image** (fills the space where empty whitespace used to live)
- Bottom 15-20%: body text (1-2 lines) + coral stripe + closing line

**Font sizes (non-negotiable at 1080×1350):**
- Cover title: 96px heavy (DM Sans 900)
- Cover highlight pill text: 78px
- Content slide title: 84-96px heavy
- Body text: 32-40px
- Closing line: 42-46px heavy
- Eyebrow labels: 18px 900 weight, 4px letter-spacing, uppercase, coral
- Step indicator: 24px 900 weight, 3px letter-spacing, 35% opacity

**Copy discipline (the thing that got me in trouble):**
- **Use the approved post's actual language verbatim** wherever possible. Never invent new closing lines that replace the voice of the source.
- Keep callbacks: if the cover uses a key phrase ("schedule is fiction"), one content slide should echo it.
- Each closing line gets ONE underlined emphasis word/phrase. One. Never zero, never two.
- If the source post has a quoted word/phrase (like `"No."` — the payoff of "The One Word"), the slide must include that exact quote in big italic serif. Don't paraphrase it.
- 3-beat body structure works: setup → pivot → closing. Don't compress 3 beats into 1 line if the source had them distinct.

## Usage

```
/visualize-carousel <content>
```

### Examples

- `/visualize-carousel The 5 benchmarks for world-class maintenance`
- `/visualize-carousel --template mythbust 5 myths maintenance managers still believe`
- `/visualize-carousel --aspect square The 3-step planner protection system`
- `/visualize-carousel --cover-style minimal The one-thing philosophy`

## Arguments

| Flag | Default | Description |
|------|---------|-------------|
| `--template T` | `framework` | `framework`, `mythbust`, `contrarian`, `listicle`, `story`, `comparison` |
| `--aspect A` | `portrait` | `portrait` (1080×1350) or `square` (1080×1080) |
| `--slides N` | `5` | Number of content slides (3-5 recommended, max 8) |
| `--title T` | auto | Cover slide title |
| `--highlight H` | auto | Word(s) in cover title wrapped in coral pill |
| `--subtitle S` | auto | Cover bottom line |
| `--cover-style C` | `hero` | `hero` (commissioned illustration), `minimal` (no image) |
| `--cta T` | `Ivan Getov` | Closing slide CTA name (highlighted in coral) |
| `--closing-line T` | (none) | Final pre-CTA line (bold, underlined) |
| `--skip-commissions` | `false` | If passed, don't generate the image-prompts MD (rare — only if user explicitly opts out) |

Everything after flags is the content.

## Brand Tokens

```
BRAND:
  bg: "#EDEBE6"          // warm cream
  dark: "#2D2D2D"        // body dark, number text
  accent: "#F06050"      // coral — pills, brushstroke, stripes
  cardBg: "#1A1A1A"      // dark for closing-slide CTA context only
  cardText: "#F0EDE8"
  white: "#FFFFFF"
  muted: "#5A5A5A"
  lightBorder: "#D5D3CE"

FONTS:
  heavy:   "'DM Sans', 'Inter', sans-serif"      // numbers, titles, CTAs — weight 900
  display: "'DM Serif Display', Georgia, serif"  // closing quote italics only
  body:    "'Inter', sans-serif"                 // body copy, eyebrows

AUTHOR:
  name: "Ivan Getov"
  tagline: "I help plants and manufacturing teams perform better\nby fixing the system, not blaming the people."
  photoUrl: "../public/profile.png"

ASSETS (in ./linked-in carousel/public/):
  profile.png            // author photo, 512×512
  coral-highlight.png    // watercolor brushstroke, ~520×520 native, used behind every number badge
  cover-illustration.png // default hero image — may be overridden by commission

PAPER TEXTURE: subtle SVG noise overlay on every slide bg, opacity 0.02
```

## File layout

```
linked-in carousel/
├── carousels/
│   ├── carousel-<slug>-<YYYY-MM-DD>.html              ← skill writes this
│   └── carousel-<slug>-<YYYY-MM-DD>-image-prompts.md  ← skill writes this
├── public/
│   ├── coral-highlight.png                            ← shared brushstroke, never regenerated
│   ├── profile.png                                    ← author photo
│   ├── cover-illustration.png                         ← default hero
│   └── commissions/
│       └── <slug>/
│           ├── slide-01-cover.png                     ← user commissions via Gemini
│           ├── slide-02.png
│           ├── slide-03.png
│           └── ...
├── output/
│   ├── carousel-<slug>-<YYYY-MM-DD>.pdf
│   └── carousel-<slug>-<YYYY-MM-DD>-slides/
│       ├── slide-01.png
│       └── ...
└── export-carousel.mjs                                ← shared export script
```

## Slide HTML templates

### Slide wrapper (every slide uses this)

```html
<div class="carousel-slide" style="
  width: 1080px;
  height: 1350px;
  background: #EDEBE6;
  font-family: 'DM Sans', sans-serif;
  color: #2D2D2D;
  position: relative;
  overflow: hidden;
  margin: 0 auto 32px;
  box-shadow: 0 8px 32px rgba(0,0,0,0.08);
">
  <!-- Paper texture overlay -->
  <div style="position:absolute;inset:0;background-image:url(&quot;data:image/svg+xml,%3Csvg width='6' height='6' viewBox='0 0 6 6' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='%23000000' fill-opacity='0.02'%3E%3Cpath d='M5 0h1L0 5V4zM6 5v1H5z'/%3E%3C/g%3E%3C/svg%3E&quot;);pointer-events:none;z-index:0;"></div>

  <!-- Slide content (z-index:1) -->
  <div style="position:relative;z-index:1;height:100%;display:flex;flex-direction:column;padding:64px 70px 72px;box-sizing:border-box;">
    [CONTENT]
  </div>
</div>
```

### Number badge (brushstroke + number — appears on every content slide)

**Phase 1 (draft) — CSS-SVG placeholder:**
```html
<div style="position:relative;flex-shrink:0;width:280px;height:190px;margin-top:-12px;">
  <svg width="340" height="220" viewBox="0 0 340 220" style="position:absolute;top:-10px;left:-30px;z-index:0;">
    <path d="M18,30 Q28,6 86,16 L290,22 Q340,40 329,110 Q340,170 298,194 L60,200 Q14,196 6,166 Q0,88 18,30 Z" fill="#F06050" opacity="0.88"/>
    <line x1="22" y1="60" x2="310" y2="56" stroke="white" stroke-width="3" opacity="0.15"/>
    <line x1="28" y1="115" x2="306" y2="110" stroke="white" stroke-width="2" opacity="0.1"/>
    <line x1="34" y1="160" x2="290" y2="154" stroke="white" stroke-width="2.4" opacity="0.12"/>
  </svg>
  <span style="position:relative;z-index:2;font-size:112px;font-weight:900;color:#2D2D2D;display:flex;align-items:center;justify-content:center;width:100%;height:100%;letter-spacing:-4px;">[N].</span>
</div>
```

**Phase 2 (post-commission) — PNG swap:**
```html
<div style="position:relative;flex-shrink:0;width:280px;height:190px;margin-top:-12px;">
  <img src="../public/coral-highlight.png" style="position:absolute;top:-10px;left:-30px;width:340px;height:220px;object-fit:contain;z-index:0;" alt="">
  <span style="position:relative;z-index:2;font-size:112px;font-weight:900;color:#2D2D2D;display:flex;align-items:center;justify-content:center;width:100%;height:100%;letter-spacing:-4px;">[N].</span>
</div>
```

**Critical:** Number text color is **#2D2D2D (dark)**, NOT white. The watercolor brushstroke has varying opacity — white text disappears on the lighter parts. Dark text reads as "highlighter mark behind word."

### Step indicator (always use these properties to prevent wrapping)

```html
<div style="font-size:24px;font-weight:900;color:#2D2D2D;opacity:0.35;letter-spacing:3px;margin-top:18px;white-space:nowrap;flex-shrink:0;">0[N] / 05</div>
```

**Never omit** `white-space:nowrap` and `flex-shrink:0` — long titles will squeeze the step indicator onto two lines without them.

### Content slide — full template (the standard pattern we locked in)

```html
<div class="carousel-slide" style="[wrapper styles as above]">
  <!-- Paper texture -->
  [paper texture div]

  <div style="position:relative;z-index:1;height:100%;display:flex;flex-direction:column;padding:64px 70px 72px;box-sizing:border-box;">

    <!-- TOP ROW: number + title (left), step indicator (right) -->
    <div style="display:flex;justify-content:space-between;align-items:flex-start;margin-bottom:20px;">
      <div style="display:flex;align-items:flex-start;gap:22px;">
        [number badge block]
        <h2 style="font-size:96px;font-weight:900;color:#2D2D2D;line-height:0.9;margin:0;letter-spacing:-3px;">[TITLE]</h2>
      </div>
      [step indicator block]
    </div>

    <!-- COMMISSIONED IMAGE: fills the middle -->
    <div style="display:flex;justify-content:center;margin-bottom:24px;">
      <!-- Phase 1: omit this block entirely (placeholder empty space — user sees it's waiting for art) -->
      <!-- Phase 2: -->
      <img src="../public/commissions/<slug>/slide-0[N].png" alt="" style="width:720px;height:720px;object-fit:contain;">
    </div>
    <!-- Tip: for wider subjects (domino chain, 4-figure lineup), use 900×680 or 940×660 -->

    <!-- BODY + CLOSING: justify-content:space-between pushes closing to bottom -->
    <div style="flex:1;display:flex;flex-direction:column;justify-content:space-between;">
      <p style="font-size:38px;color:#2D2D2D;margin:0;line-height:1.4;opacity:0.82;">[BODY — 1-2 sentences, uses source post's voice]</p>
      <div>
        <div style="width:90px;height:6px;background:#F06050;margin-bottom:18px;"></div>
        <p style="font-size:44px;font-weight:800;color:#2D2D2D;margin:0;line-height:1.2;">[CLOSING with <span style="font-weight:900;text-decoration:underline;">one emphasis phrase</span>]</p>
      </div>
    </div>
  </div>
</div>
```

### Variants on the body section

For slide-4-style schedule bullets or structured lists, use coral arrows:

```html
<div style="flex:1;display:flex;flex-direction:column;justify-content:space-between;">
  <div style="display:flex;flex-direction:column;gap:8px;">
    <p style="font-size:28px;color:#2D2D2D;margin:0;line-height:1.4;opacity:0.82;"><span style="color:#F06050;font-weight:900;">→</span> [BULLET 1]</p>
    <p style="font-size:28px;color:#2D2D2D;margin:0;line-height:1.4;opacity:0.82;"><span style="color:#F06050;font-weight:900;">→</span> [BULLET 2]</p>
    <p style="font-size:28px;color:#2D2D2D;margin:0;line-height:1.4;opacity:0.82;"><span style="color:#F06050;font-weight:900;">→</span> [BULLET 3]</p>
  </div>
  <div>
    <div style="width:90px;height:6px;background:#F06050;margin-bottom:18px;"></div>
    <p style="font-size:42px;font-weight:800;color:#2D2D2D;margin:0;line-height:1.2;">[CLOSING]</p>
  </div>
</div>
```

For slides that need a big quoted word (like "No." on a "The One Word" slide):

```html
<div style="flex:1;display:flex;flex-direction:column;justify-content:space-between;">
  <div>
    <p style="font-size:34px;color:#2D2D2D;margin:0 0 10px;line-height:1.35;opacity:0.82;">[SETUP LINE ending in a colon]</p>
    <p style="font-size:76px;color:#2D2D2D;margin:0;line-height:1;font-weight:900;font-style:italic;">"[THE WORD/PHRASE]"</p>
  </div>
  <div>
    <div style="width:90px;height:6px;background:#F06050;margin-bottom:18px;"></div>
    <p style="font-size:42px;font-weight:800;color:#2D2D2D;margin:0;line-height:1.2;">[CLOSING]</p>
  </div>
</div>
```

### Cover slide template

```html
<div class="carousel-slide" style="[wrapper styles]">
  [paper texture div]

  <div style="position:relative;z-index:1;height:100%;display:flex;flex-direction:column;justify-content:space-between;align-items:center;padding:70px 70px 70px;text-align:center;box-sizing:border-box;">

    <!-- Top: eyebrow + title -->
    <div style="display:flex;flex-direction:column;align-items:center;">
      <div style="font-family:'Inter',sans-serif;font-size:18px;font-weight:900;letter-spacing:4px;color:#F06050;text-transform:uppercase;margin-bottom:18px;">[EYEBROW — e.g., "Maintenance Playbook · No. 01"]</div>
      <h1 style="font-size:96px;font-weight:900;color:#2D2D2D;line-height:0.95;margin:0;letter-spacing:-4px;">[TOP LINE]</h1>
      <div style="display:inline-block;background:#F06050;padding:10px 48px;margin-top:20px;transform:rotate(-1deg);">
        <span style="font-size:78px;font-weight:900;color:#FFFFFF;letter-spacing:-3px;display:block;transform:rotate(0deg);">[HIGHLIGHT]</span>
      </div>
    </div>

    <!-- Middle: commissioned hero (640×640 fits well) -->
    <img src="../public/commissions/<slug>/slide-01-cover.png" alt="" style="width:640px;height:640px;object-fit:contain;">

    <!-- Bottom: sub-line + swipe cue -->
    <div style="display:flex;flex-direction:column;align-items:center;">
      <div style="width:140px;height:3px;background:#2D2D2D;opacity:0.12;margin-bottom:18px;"></div>
      <p style="font-size:34px;color:#2D2D2D;margin:0 0 14px;font-weight:400;opacity:0.6;line-height:1.25;">[SUB-PREFIX]</p>
      <div style="display:inline-block;background:#F06050;padding:8px 34px;">
        <span style="font-size:48px;font-weight:900;color:#FFFFFF;letter-spacing:-1.5px;">[SUB-HIGHLIGHT]</span>
      </div>
      <div style="display:flex;align-items:center;gap:10px;margin-top:24px;">
        <span style="font-size:18px;font-weight:700;color:#2D2D2D;opacity:0.5;letter-spacing:2px;text-transform:uppercase;">Swipe</span>
        <span style="font-size:28px;color:#F06050;font-weight:900;">→</span>
      </div>
    </div>
  </div>
</div>
```

### Closing slide template

```html
<div class="carousel-slide" style="[wrapper styles]">
  [paper texture div]

  <div style="position:relative;z-index:1;height:100%;display:flex;flex-direction:column;justify-content:space-between;align-items:center;padding:90px 80px 90px;text-align:center;box-sizing:border-box;">

    <div style="font-family:'Inter',sans-serif;font-size:18px;font-weight:900;letter-spacing:4px;color:#F06050;text-transform:uppercase;">[EYEBROW — e.g., "The Bottom Line"]</div>

    <div>
      <p style="font-size:42px;color:#2D2D2D;margin:0;line-height:1.4;font-weight:400;font-style:italic;">[LINE 1 italic]</p>
      <p style="font-size:42px;color:#2D2D2D;margin:0 0 24px;line-height:1.4;font-weight:400;font-style:italic;">[LINE 2 italic]</p>
      <p style="font-size:56px;color:#2D2D2D;margin:0;line-height:1.2;font-weight:900;">[LINE 3 heavy]</p>
      <div style="display:inline-block;background:#F06050;padding:6px 24px;margin-top:12px;">
        <span style="font-size:56px;color:#FFFFFF;line-height:1.2;font-weight:900;letter-spacing:-1.5px;">[LINE 4 — the payoff in coral pill]</span>
      </div>
    </div>

    <div style="display:flex;flex-direction:column;align-items:center;gap:18px;">
      <div style="width:100px;height:3px;background:#2D2D2D;opacity:0.12;"></div>
      <p style="font-size:22px;font-weight:700;color:#2D2D2D;margin:0;line-height:1.4;opacity:0.7;">[SUPPORT LINE]</p>
      <div style="display:flex;align-items:center;gap:0;">
        <span style="font-size:44px;font-weight:900;color:#2D2D2D;letter-spacing:-1px;">Follow&nbsp;</span>
        <span style="font-size:44px;font-weight:900;background:#F06050;color:#FFFFFF;padding:4px 18px;letter-spacing:-1px;">Ivan Getov</span>
      </div>
      <div style="display:flex;align-items:center;gap:16px;margin-top:8px;">
        <div style="width:84px;height:84px;border-radius:50%;overflow:hidden;border:3px solid #2D2D2D;background:#2D2D2D;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
          <img src="../public/profile.png" alt="Ivan Getov" style="width:100%;height:100%;object-fit:cover;" onerror="this.parentElement.innerHTML='<span style=\'font-size:30px;font-weight:900;color:#fff;\'>IG</span>'">
        </div>
        <div style="text-align:left;">
          <p style="font-size:22px;font-weight:900;color:#2D2D2D;margin:0;line-height:1.1;">Ivan Getov</p>
          <p style="font-size:14px;color:#5A5A5A;margin:4px 0 0;opacity:0.7;line-height:1.4;max-width:420px;">I help plants and manufacturing teams perform better by fixing the system, not blaming the people.</p>
        </div>
      </div>
    </div>
  </div>
</div>
```

## Image-prompts MD template (generate alongside every carousel)

**Before writing any image prompt, read:** `/Users/igetov/Tools/life-os/config/illustration-style-bible.md`

This is the brand-wide style reference for commissioned artwork. It covers the full style language — palette, line work, composition rules, subject-matter guidelines, ban list, proven prompt examples, and a master prompt template. Every individual slide prompt must align with it.

The style bible has last-call authority. If anything here conflicts, the style bible wins (and this SKILL.md should be updated to match).

---

Every carousel run produces a companion file:
`carousels/carousel-<slug>-<YYYY-MM-DD>-image-prompts.md`

Use this structure (it's proven — matches what we used for the planner carousel):

```markdown
# Carousel Image Prompts — <Carousel Title>

**Carousel source:** `carousels/carousel-<slug>-<YYYY-MM-DD>.html`
**Target tool:** Gemini (Nano Banana Pro)
**Save to:** `linked-in carousel/public/commissions/<slug>/slide-NN.png`

---

## Global art direction (use in every prompt)

**This section is a summary. For the full style reference, read:** `/Users/igetov/Tools/life-os/config/illustration-style-bible.md`

- **Brand palette:**
  - Cream background: **#EDEBE6** (implied — images have transparent backgrounds so slide cream shows through)
  - Primary ink: **#2D2D2D** (near-black, all line work)
  - Single accent: **#F06050** (warm coral — used sparingly, 2-3 touches max per visual)
- **Style:** Hand-drawn editorial illustration. Confident black ink outlines, slightly imperfect linework, subtle crosshatching for depth. Think New York Times opinion illustrations crossed with a designer's Figma canvas.
- **NO photorealism. NO AI polish. NO gradients. NO glow/drop-shadow. NO 3D. NO colored backgrounds — fully transparent PNG with alpha channel.**
- **Composition:** Asymmetric. One dominant element (~65% of frame) + 1-2 smaller supporting elements. Slight 2-5° rotation for editorial character.
- **No readable text inside the illustration** (no words, no numbers, no labels beyond abstract squiggles or tiny icons).
- **Figures:** Silhouette/gestural, no detailed faces. Hard hats, vests, coveralls — industrial, not corporate.

---

## Slide 1 — COVER
**Slide content:** [cover title + sub-line]
**Target size:** 1080×1080 PNG, transparent background
**Save as:** `public/commissions/<slug>/slide-01-cover.png`

**PROMPT:**
```
[Self-contained Gemini prompt — sets the scene, identifies figures/objects, calls out
coral accent usage (max 3 elements), confirms transparent background and editorial
ink style. Do NOT include any readable text. ~200-300 words.]
```

---

## Slide 2 — [Content title]
**Slide content:** [1-2 sentence description of slide's point]
**Target size:** 1080×1080 PNG transparent (or 1200×800 for wide subjects like horizontal chains/lineups)
**Save as:** `public/commissions/<slug>/slide-02.png`

**PROMPT:**
```
[Same format — describes the visual metaphor for this slide's point. Keeps the global
art direction (black ink + coral accent + transparent). ~200-300 words.]
```

---

[Repeat for slides 3-6 as relevant]

---

## Slide 7 — CLOSING
**Visual role:** Minimal — closing slide is text + CTA. Use existing `profile.png`.
**Status:** Skip commissioning unless redesigning.

---

## Commission checklist

- [ ] Generate slide 1 cover via Nano Banana Pro, save to `public/commissions/<slug>/slide-01-cover.png`
- [ ] Generate slide 2, save to `slide-02.png`
- [ ] Generate slide 3, save to `slide-03.png`
- [ ] Generate slide 4, save to `slide-04.png`
- [ ] Generate slide 5, save to `slide-05.png`
- [ ] Generate slide 6 (if applicable), save to `slide-06.png`
- [ ] Tell Claude: "commissions are done; re-export" to trigger Phase 2 (swap + re-export PDF)
```

### Prompt-writing guidelines for each slide

When writing individual slide prompts:

1. **Lead with the visual metaphor**, not a description. "A horizontal domino chain reaction" is better than "Show the cost of meetings."
2. **Specify composition:** central figure + surrounding supporting elements. Give rough size percentages.
3. **Call out coral accents by count** — "ONE block is coral," "coral flames on the final domino." Always cap at 2-3 coral elements.
4. **Ban text explicitly** — every prompt ends with "No readable text, no words, no numbers." Gemini will otherwise hallucinate lorem-ipsum-like labels.
5. **Specify transparency** — every prompt must include "fully transparent PNG background with alpha channel." No cream or white fills behind the subject.
6. **Target size** — 1080×1080 for most slides. 1200×800 or 1200×600 for wide horizontal subjects (chains, lineups). Cover is 1080×1080.

## Steps (skill execution)

### Step 1: Validate content and analyze

- If no content provided, ask what carousel to build and stop.
- Extract: cover title + highlight + sub-line, 5 content slide titles + bodies + closings, closing slide quote. Keep bodies ≤2 sentences, closings 1 sentence with 1 underlined emphasis phrase.
- Pick template per content shape: `framework` (numbered points, default), `mythbust`, `contrarian`, `listicle`, `story`, `comparison`.

### Step 2: Copy discipline check

Before writing HTML, cross-reference against the source post (if one exists — check `{vault}/Content Library/LinkedIn Posts/` for the matching file):

- Does each slide's body text appear in the source post? If yes, use the source's exact words.
- Does the closing line use the source's phrasing? If you're inventing a closing line, flag it and check with the user.
- Do any key phrases from the source (quoted words, callbacks) appear on the relevant slide? If the source has `"No."`, the "one word" slide must include it verbatim.

### Step 3: Write the HTML file

Write `linked-in carousel/carousels/carousel-<slug>-<YYYY-MM-DD>.html`:

- Load Google Fonts (DM Sans + DM Serif Display + Inter)
- 7 `.carousel-slide` divs stacked vertically
- Cover uses hero layout with `../public/cover-illustration.png` placeholder (or omit `<img>` if `--cover-style minimal`)
- Content slides use the commissioned-image layout BUT with CSS-SVG placeholder brushstroke and NO `<img>` for the commissioned slot yet (leave an empty div so layout works pre-commission)
- Closing slide uses the closing template

### Step 4: Write the image-prompts MD file

Write `linked-in carousel/carousels/carousel-<slug>-<YYYY-MM-DD>-image-prompts.md` following the template above. Generate ONE prompt per content slide plus the cover.

### Step 5: First PDF export

```bash
cd "/Users/igetov/Tools/life-os/linked-in carousel" && node export-carousel.mjs carousels/carousel-<slug>-<YYYY-MM-DD>.html
```

Report the placeholder PDF so user can check layout before commissioning.

### Step 6: Report

```
## Carousel Drafted

**HTML:** [html path]
**Image prompts:** [md path]
**Placeholder PDF:** [pdf path]

**Next step:** Commission the images via Gemini Nano Banana Pro using the prompts in the MD file.
Save each PNG to `linked-in carousel/public/commissions/<slug>/slide-NN.png`.

When done, tell me "commissions are done" and I'll swap them in and re-export.
```

### Step 7: Phase 2 — Swap (when user reports commissions done)

1. Verify PNGs exist in `public/commissions/<slug>/` — list what's there vs. what was expected
2. Replace every CSS-SVG brushstroke in the HTML with `<img src="../public/coral-highlight.png" ...>` (see brushstroke spec above)
3. Add `<img>` tag to every content slide's middle-section div pointing at `../public/commissions/<slug>/slide-0[N].png` at 720×720 (or wider aspect for horizontal subjects)
4. Update cover slide `<img>` to point at `../public/commissions/<slug>/slide-01-cover.png` if commissioned (otherwise keep default)
5. Re-export PDF
6. Report swapped paths and visual-QA one or two slides via Read on the exported PNGs

## Quality Checklist

Before reporting Phase 1 complete, verify:
- [ ] 7 slides total (cover + 5 content + closing)
- [ ] Every slide is exactly 1080×1350 (or 1080×1080 if `--aspect square`)
- [ ] Every slide has `class="carousel-slide"` on outer div
- [ ] Every slide has paper texture overlay
- [ ] Every content slide has step indicator with `white-space:nowrap` AND `flex-shrink:0`
- [ ] Every closing line has ONE (not zero, not two) underlined emphasis phrase
- [ ] Body text uses the source post's voice (verified against the saved post file if one exists)
- [ ] Cover title's key phrase callbacks appear on at least one content slide
- [ ] Image-prompts MD file written alongside HTML
- [ ] Every image prompt bans readable text + specifies transparent background + caps coral accents at 2-3
- [ ] Placeholder PDF exports without errors

Before reporting Phase 2 complete, verify:
- [ ] All expected commissioned PNGs exist in `public/commissions/<slug>/`
- [ ] Every number badge references `../public/coral-highlight.png` (not the inline SVG)
- [ ] Every content slide's middle section has an `<img>` pointing at its commissioned PNG
- [ ] Number text color is `#2D2D2D` dark (not white)
- [ ] Final PDF exports and at least one slide PNG reads correctly via Read tool

## Comparison with visualize-infographic

| Aspect | Infographic | Carousel |
|--------|-------------|----------|
| Output files | 1 HTML + 1 PNG | 1 HTML + 1 image-prompts MD + N commissioned PNGs + 1 PDF |
| Dimensions | 1197×~1500 single | 1080×1350 per slide, 7 slides |
| Commissioned art | Optional, inline SVG icons work | **Required for best result** — commissioned illustrations fill the bottom 50% of content slides |
| Workflow | Single-pass | Two-phase: draft → commission → swap |
| Headline font | DM Serif Display | DM Sans 900 |
| LinkedIn format | Image attachment | Document post (PDF) |

Both share: brand tokens, cream background, coral accent, Ivan Getov footer, paper-texture overlay.

## When to use which

**Infographic** for: dense single-scan reference content (framework, checklist, scorecard).

**Carousel** for: narrative arcs (story, myths, before/after), 3+ numbered points that earn their own breathing room. Carousels beat text posts 2.6× on comments when the content is listicle-shaped.
