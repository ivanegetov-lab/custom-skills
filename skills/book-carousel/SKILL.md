---
name: book-carousel
description: Generate a LinkedIn carousel in the "Leadership Isn't Personal" book series style — cinematic comic book illustrations with white cutout border, book red palette, CSS rectangle number badges, FROM THE BOOK masthead, and a book promo slide 7. Use for book-related content, companion assets (Leadership Loop, Drift Signals, Dependency Test, Disappearance Test, Intervention Matrix), or any post tied to Leadership Isn't Personal. Triggers on "book carousel", "companion asset carousel", "carousel from the book".
---

# Book Carousel Skill

Generates LinkedIn carousels in the **Leadership Isn't Personal** book series style. Visually distinct from the maintenance `/visualize-carousel` series — different palette, different illustration style, different badge design, 8 slides (vs 7).

**When to use this vs. visualize-carousel:**
- Book content, companion assets, book themes → `/book-carousel`
- Maintenance, reliability, plant floor content → `/visualize-carousel`

---

## Output folder

Everything lives in `book carousel/` (not `linked-in carousel/`):

```
book carousel/
├── carousels/
│   ├── book-carousel-<slug>-<YYYY-MM-DD>.html
│   └── book-carousel-<slug>-<YYYY-MM-DD>-image-prompts.md
├── public/
│   ├── book-cover-mockup.png      ← static 3D book mockup (slide 7)
│   ├── profile.png                ← author photo (closing slide)
│   └── commissions/
│       └── book-<slug>/
│           ├── slide-01-cover.png
│           ├── slide-02.png → slide-06.png
└── output/
    └── book-carousel-<slug>-<YYYY-MM-DD>.pdf
```

**Export command:**
```bash
cd "/Users/igetov/Tools/life-os/linked-in carousel" && \
  node export-carousel.mjs "../book carousel/carousels/book-carousel-<slug>-<YYYY-MM-DD>.html" && \
  mkdir -p "../book carousel/output" && \
  mv "output/book-carousel-<slug>-<YYYY-MM-DD>.pdf" "../book carousel/output/"
```

---

## Workflow

**PHASE 1 — Draft:**
1. Write HTML with placeholder `<div>` blocks where commissioned images will go
2. Write image-prompts MD (6 prompts: cover + content slides 2-6)
3. Initial PDF export

**Commission path: codex CLI (default)**
Run `codex exec --full-auto --skip-git-repo-check - < /tmp/codex-book-<slug>-image-gen.txt` in background. User verifies images — skip visual QA.

**PHASE 2 — Swap:**
1. Replace each placeholder `<div>` with an `<img>` tag pointing to the commissioned PNG
2. Re-export PDF

Note: number badges are pure CSS — no brushstroke swap, no coral-highlight.png used anywhere.

**Key-alpha:** The cinematic illustrations are generated as true RGBA with transparent backgrounds. Do NOT run `_key-alpha.py` — it would destroy the white cutout border.

---

## Brand tokens

```
BRAND:
  bg:     "#F5EAE8"   // light pinkish-cream — matches book series, NOT #EDEBE6
  red:    "#D93333"   // book red — matches cover. NOT #F06050
  dark:   "#111111"   // near-black text
  muted:  "#666666"

FONTS:
  heavy:   "'DM Sans', 'Inter', sans-serif"     // 900 weight
  display: "'DM Serif Display', Georgia, serif" // closing italic quotes
  body:    "'Inter', sans-serif"

ASSETS (at ../public/ relative to HTML):
  book-cover-mockup.png  // slide 7 only
  profile.png            // closing slide
  // coral-highlight.png is NOT used in book carousels
```

---

## Locked masthead

Every cover uses: **`From the Book · Leadership Isn't Personal`**

---

## Slide count: 8 total

- Slide 1: Cover
- Slides 2–6: Content (numbered 1–5)
- Slide 7: Book promo (static — `../public/book-cover-mockup.png`, no commission)
- Slide 8: Closing

---

## Art direction — Cinematic Comic Book (paste verbatim into every prompt)

**NOT paper cutout. NOT editorial ink. NOT silhouette.**

```
Style: Cinematic comic book illustration with rich painterly rendering. Detailed,
expressive, dramatic directional lighting, deep shadows, full-color painting with visible
faces and three-dimensional presence. Think high-quality graphic novel or GTA character
art quality. The subject is a professional industrial leader — NOT a silhouette, NOT flat.

THE CHARACTER: Male professional maintenance manager or plant supervisor, mid-40s.
Weathered but composed. Quiet authority. Dark charcoal (#1C1C1C) or dark navy (#1A2340)
work shirt or safety vest. Professional, not aggressive.

COLOR PALETTE:
- Clothing: deep charcoal or dark navy
- Accent: #D93333 (book red) — ONE element per image only
- Environment: warm earthy neutrals — industrial beige, tan, ochre, warm gray. These
  complement the slide background (#F5EAE8). No cool blues, bright greens, or purple.
- Overall: warm, rich, cinematic

CUTOUT TREATMENT: The entire composition is surrounded by a white rough irregular border —
like the image was physically cut from a printed page, leaving an imperfect slightly torn
white edge. This is the visual signature of the series. Background OUTSIDE the white border:
transparent (RGBA alpha=0) preferred, or clean flat white if alpha not supported.

No text, no labels, no readable words or numbers anywhere.
```

---

## HTML templates

### Slide wrapper (every slide — use #F5EAE8 background, #111111 text)

```html
<div class="carousel-slide" style="
  width:1080px;height:1350px;background:#F5EAE8;
  font-family:'DM Sans',sans-serif;color:#111111;
  position:relative;overflow:hidden;margin:0 auto 32px;
  box-shadow:0 8px 32px rgba(0,0,0,0.10);
">
  <!-- Paper texture overlay -->
  <div style="position:absolute;inset:0;background-image:url(&quot;data:image/svg+xml,%3Csvg width='6' height='6' viewBox='0 0 6 6' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='%23000000' fill-opacity='0.025'%3E%3Cpath d='M5 0h1L0 5V4zM6 5v1H5z'/%3E%3C/g%3E%3C/svg%3E&quot;);pointer-events:none;z-index:0;"></div>
  <div style="position:relative;z-index:1;height:100%;display:flex;flex-direction:column;padding:64px 70px 72px;box-sizing:border-box;">
    [CONTENT]
  </div>
</div>
```

### Number badge — bold CSS rectangle (NO SVG blob, NO coral-highlight.png)

```html
<div style="flex-shrink:0;background:#D93333;padding:10px 26px 6px;margin-top:6px;">
  <span style="font-size:96px;font-weight:900;color:#FFFFFF;letter-spacing:-4px;line-height:1;display:block;">[N].</span>
</div>
```

### Step indicator

```html
<div style="font-size:24px;font-weight:900;color:#111111;opacity:0.35;letter-spacing:3px;margin-top:18px;white-space:nowrap;flex-shrink:0;">0[N] / 05</div>
```

### Top row (number badge + title + step indicator)

```html
<div style="display:flex;justify-content:space-between;align-items:flex-start;margin-bottom:24px;">
  <div style="display:flex;align-items:flex-start;gap:24px;">
    [number badge]
    <h2 style="font-size:88px;font-weight:900;color:#111111;line-height:0.9;margin:0;letter-spacing:-3px;">[TITLE]</h2>
  </div>
  [step indicator]
</div>
```

### Commissioned image slot (Phase 1 — placeholder)

```html
<div style="display:flex;justify-content:center;align-items:center;height:[H]px;margin-bottom:24px;">
  <!-- Phase 2: <img src="../public/commissions/book-<slug>/slide-0[N].png" alt=""
       style="width:[W]px;height:[H]px;object-fit:contain;
              filter:drop-shadow(0 4px 12px rgba(0,0,0,0.28)) drop-shadow(0 1px 4px rgba(0,0,0,0.14));"> -->
  <div style="width:[W-20]px;height:[H-30]px;border:2px dashed rgba(0,0,0,0.12);
              display:flex;align-items:center;justify-content:center;">
    <span style="font-family:'Inter',sans-serif;font-size:14px;color:rgba(0,0,0,0.28);
                 letter-spacing:2px;text-transform:uppercase;">slide-0[N].png</span>
  </div>
</div>
```

**The `filter: drop-shadow` on every commissioned `<img>` is mandatory.** It traces the white rough border's alpha channel, creating a paper-lift shadow effect. Always include both values:
- `drop-shadow(0 4px 12px rgba(0,0,0,0.28))` — main lift shadow
- `drop-shadow(0 1px 4px rgba(0,0,0,0.14))` — close ambient shadow

Typical slot heights: cover = 540px, content slides = 420–540px, slide with bullets = 360px.

### Body bullets (standard format — use for most content slides)

```html
<div style="display:flex;flex-direction:column;gap:14px;">
  <p style="font-size:32px;color:#111111;margin:0;line-height:1.3;opacity:0.82;">
    <span style="color:#D93333;font-weight:900;margin-right:10px;">→</span>Bullet text
  </p>
</div>
```

### Closing stripe + closing line

```html
<div>
  <div style="width:90px;height:6px;background:#D93333;margin-bottom:16px;"></div>
  <p style="font-size:42px;font-weight:800;color:#111111;margin:0;line-height:1.2;">
    Closing line with <span style="font-weight:900;text-decoration:underline;">one emphasis.</span>
  </p>
</div>
```

### Cover slide

```html
<div style="position:relative;z-index:1;height:100%;display:flex;flex-direction:column;
            justify-content:space-between;align-items:center;padding:70px;text-align:center;box-sizing:border-box;">

  <!-- Masthead + title -->
  <div style="display:flex;flex-direction:column;align-items:center;">
    <div style="font-family:'Inter',sans-serif;font-size:18px;font-weight:900;letter-spacing:4px;
                color:#D93333;text-transform:uppercase;margin-bottom:18px;">
      From the Book · Leadership Isn't Personal
    </div>
    <h1 style="font-size:96px;font-weight:900;color:#111111;line-height:0.95;margin:0;letter-spacing:-4px;">[TOP LINE]</h1>
    <div style="background:#D93333;padding:12px 0;margin-top:16px;width:680px;transform:rotate(-1deg);">
      <span style="font-size:78px;font-weight:900;color:#FFFFFF;letter-spacing:-3px;display:block;text-align:center;">[HIGHLIGHT]</span>
    </div>
  </div>

  <!-- Commissioned cover image (Phase 1: placeholder div) -->
  <!-- Phase 2: <img src="../public/commissions/book-<slug>/slide-01-cover.png" alt=""
       style="width:640px;height:540px;object-fit:contain;
              filter:drop-shadow(0 4px 12px rgba(0,0,0,0.28)) drop-shadow(0 1px 4px rgba(0,0,0,0.14));"> -->
  <div style="width:620px;height:510px;border:2px dashed rgba(0,0,0,0.12);
              display:flex;align-items:center;justify-content:center;">
    <span style="font-family:'Inter',sans-serif;font-size:14px;color:rgba(0,0,0,0.28);
                 letter-spacing:2px;text-transform:uppercase;">slide-01-cover.png</span>
  </div>

  <!-- Sub-line -->
  <div style="display:flex;flex-direction:column;align-items:center;">
    <div style="width:140px;height:3px;background:#111111;opacity:0.12;margin-bottom:16px;"></div>
    <p style="font-size:28px;color:#111111;margin:0 0 12px;font-weight:400;opacity:0.55;line-height:1.3;">[SUB-PREFIX]</p>
    <div style="background:#D93333;padding:10px 40px;">
      <span style="font-size:44px;font-weight:900;color:#FFFFFF;letter-spacing:-1px;">[SUB-HIGHLIGHT]</span>
    </div>
    <div style="display:flex;align-items:center;gap:10px;margin-top:22px;">
      <span style="font-size:18px;font-weight:700;color:#111111;opacity:0.45;letter-spacing:2px;text-transform:uppercase;">Swipe</span>
      <span style="font-size:28px;color:#D93333;font-weight:900;">→</span>
    </div>
  </div>
</div>
```

### Book promo slide (slide 7 — static, no commission)

```html
<div style="position:relative;z-index:1;height:100%;display:flex;flex-direction:column;
            justify-content:space-between;align-items:center;padding:80px 70px;text-align:center;box-sizing:border-box;">

  <div style="font-family:'Inter',sans-serif;font-size:18px;font-weight:900;
              letter-spacing:4px;color:#D93333;text-transform:uppercase;">Get the Book</div>

  <div style="display:flex;flex-direction:column;align-items:center;gap:40px;">
    <img src="../public/book-cover-mockup.png" alt="Leadership Isn't Personal — Ivan Getov"
         style="width:440px;height:auto;object-fit:contain;filter:drop-shadow(0 12px 32px rgba(0,0,0,0.22));"
         onerror="this.style.display='none'">
    <div style="display:flex;flex-direction:column;align-items:center;gap:12px;">
      <h2 style="font-size:62px;font-weight:900;color:#111111;line-height:1;margin:0;letter-spacing:-2px;">Leadership Isn't<br>Personal</h2>
      <p style="font-size:28px;color:#666666;margin:0;font-weight:400;line-height:1.4;">by Ivan Getov</p>
    </div>
  </div>

  <div style="display:flex;flex-direction:column;align-items:center;gap:16px;">
    <div style="width:100px;height:3px;background:#111111;opacity:0.12;"></div>
    <p style="font-size:30px;color:#111111;margin:0;line-height:1.4;opacity:0.6;font-weight:400;">Available now on Kindle</p>
    <div style="background:#D93333;padding:14px 56px;">
      <span style="font-size:36px;font-weight:900;color:#FFFFFF;letter-spacing:-0.5px;">Order link in comments →</span>
    </div>
  </div>
</div>
```

### Closing slide (slide 8)

```html
<div style="position:relative;z-index:1;height:100%;display:flex;flex-direction:column;
            justify-content:space-between;align-items:center;padding:90px 80px;text-align:center;box-sizing:border-box;">

  <div style="font-family:'Inter',sans-serif;font-size:18px;font-weight:900;
              letter-spacing:4px;color:#D93333;text-transform:uppercase;">The Bottom Line</div>

  <div>
    <p style="font-size:40px;color:#111111;margin:0;line-height:1.4;font-weight:400;font-style:italic;">[LINE 1 italic]</p>
    <p style="font-size:40px;color:#111111;margin:0 0 24px;line-height:1.4;font-weight:400;font-style:italic;">[LINE 2 italic]</p>
    <p style="font-size:52px;color:#111111;margin:0;line-height:1.2;font-weight:900;">[LINE 3 heavy]</p>
    <div style="background:#D93333;padding:8px 28px;margin-top:16px;display:inline-block;">
      <span style="font-size:50px;color:#FFFFFF;line-height:1.2;font-weight:900;letter-spacing:-1px;">[LINE 4 — payoff in red block]</span>
    </div>
  </div>

  <div style="display:flex;flex-direction:column;align-items:center;gap:18px;">
    <div style="width:100px;height:3px;background:#111111;opacity:0.12;"></div>
    <p style="font-size:20px;font-weight:700;color:#111111;margin:0;line-height:1.4;opacity:0.6;">
      More in <em>Leadership Isn't Personal</em> — Kindle link in comments.
    </p>
    <div style="display:flex;align-items:center;gap:0;">
      <span style="font-size:40px;font-weight:900;color:#111111;letter-spacing:-1px;">Follow&nbsp;</span>
      <span style="font-size:40px;font-weight:900;background:#D93333;color:#FFFFFF;padding:4px 18px;letter-spacing:-1px;">Ivan Getov</span>
    </div>
    <div style="display:flex;align-items:center;gap:16px;margin-top:8px;">
      <div style="width:84px;height:84px;border-radius:50%;overflow:hidden;border:3px solid #111111;
                  background:#111111;display:flex;align-items:center;justify-content:center;flex-shrink:0;">
        <img src="../public/profile.png" alt="Ivan Getov" style="width:100%;height:100%;object-fit:cover;"
             onerror="this.parentElement.innerHTML='&lt;span style=\'font-size:30px;font-weight:900;color:#fff;\'&gt;IG&lt;/span&gt;'">
      </div>
      <div style="text-align:left;">
        <p style="font-size:22px;font-weight:900;color:#111111;margin:0;line-height:1.1;">Ivan Getov</p>
        <p style="font-size:14px;color:#666666;margin:4px 0 0;line-height:1.4;max-width:420px;">
          I help plants and manufacturing teams perform better by fixing the system, not blaming the people.
        </p>
      </div>
    </div>
  </div>
</div>
```

---

## Codex prompts file

Write `/tmp/codex-book-<slug>-image-gen.txt`:

```
Use your image generation tool 6 times. Save each PNG to the absolute path shown.
Overwrite any existing file. Do not ask follow-up questions. Print a final summary:
[slide#, path, ok/failed].

GLOBAL ART DIRECTION (apply to EVERY image):
[paste the cinematic comic book art direction block verbatim from the Art Direction section above]

--- SLIDE 1 — COVER ---
Save: /Users/igetov/Tools/life-os/book carousel/public/commissions/book-<slug>/slide-01-cover.png
[Hero portrait prompt — chest-up, three-quarter angle, dramatic side lighting]

--- SLIDE 2 ---
Save: /Users/igetov/Tools/life-os/book carousel/public/commissions/book-<slug>/slide-02.png
[Scene prompt for this slide's concept]

[Repeat for slides 3–6]

Fallback: 1024×1024 is fine — we will rescale.
Transparency: true RGBA alpha preferred; clean white background is acceptable.
```

**Do NOT run `_key-alpha.py` on cinematic illustrations.** The images come out as true RGBA. Running key-alpha would destroy the white rough border.

---

## Steps

### Step 1: Read source material

If the carousel is based on a companion asset, read the relevant file in:
`books/book 1 - leadership isnt personal/companion-assets/<slug>/`

| Companion asset | Chapter | Folder |
|---|---|---|
| Leadership Loop | Ch 3 | `companion-assets/leadership-loop/` |
| Drift Signals | Ch 7 | `companion-assets/drift-signals/` |
| Disappearance Test | Ch 12 | `companion-assets/disappearance-test/` |
| Intervention Matrix | Ch 9 | `companion-assets/intervention-matrix/` |
| Dependency Test | Ch 8 | `companion-assets/dependency-test/` |

### Step 2: Plan slides

Extract: cover title + full-width highlight strip + sub-line, 5 content slide titles + bodies + closings.

**Body format:** bullet points with `→` markers — not run-on sentences. Every content slide needs a commissioned image (even if it also has bullets — use a smaller image slot ~360px and keep bullets compact at 30px).

**Slide 4 (comparison slides):** Use explicit visual comparison layout — red block for the winner, faded border for the loser, connector label between them. Never use vague quotes like "X beats Y, every time" without showing what X and Y mean.

### Step 3: Write HTML

Write `book carousel/carousels/book-carousel-<slug>-<YYYY-MM-DD>.html` using the templates above. Use `#F5EAE8` background, `#D93333` red, `#111111` text throughout. Every content slide gets a placeholder div and the Phase 2 `<img>` comment with the drop-shadow filter pre-written.

### Step 4: Write image-prompts MD

Write `book carousel/carousels/book-carousel-<slug>-<YYYY-MM-DD>-image-prompts.md` with:
- Global art direction block (cinematic comic book — verbatim from above)
- 6 prompts: cover + content slides 2–6
- Each prompt describes the scene thematically tied to the slide's concept
- Slides 7–8 skip commissioning

### Step 5: First PDF export (placeholder)

Run the export command above. Report the placeholder PDF location.

### Step 6: Commission via codex

```bash
mkdir -p "/Users/igetov/Tools/life-os/book carousel/public/commissions/book-<slug>"
# Write /tmp/codex-book-<slug>-image-gen.txt then:
codex exec --full-auto --skip-git-repo-check - < /tmp/codex-book-<slug>-image-gen.txt 2>&1 | tee /tmp/codex-book-<slug>-run.log
```

Run in background. User verifies — skip visual QA. Do NOT run `_key-alpha.py`.

### Step 7: Phase 2 swap + re-export

Replace each placeholder `<div>` block with the `<img>` tag from the comment (including `filter:drop-shadow(...)`). Re-export PDF. Report done.

### Step 8: Report

```
## Book Carousel Done

HTML:   book carousel/carousels/book-carousel-<slug>-<YYYY-MM-DD>.html
Prompts: book carousel/carousels/book-carousel-<slug>-<YYYY-MM-DD>-image-prompts.md
PDF:    book carousel/output/book-carousel-<slug>-<YYYY-MM-DD>.pdf
```

---

## Quality checklist

**Phase 1:**
- [ ] 8 slides total (cover + 5 content + book promo + closing)
- [ ] Background: `#F5EAE8`, accent: `#D93333`, text: `#111111` throughout
- [ ] Cover eyebrow: `From the Book · Leadership Isn't Personal`
- [ ] Cover highlight: full-width red block (not a pill — `width:680px`)
- [ ] Number badges: CSS red rectangle with white number (no SVG, no coral-highlight.png)
- [ ] Step indicators: `0[N] / 05`, `white-space:nowrap`, `flex-shrink:0`
- [ ] Every content slide has a commissioned image placeholder (even bullet slides)
- [ ] Placeholder `<div>` comments include the Phase 2 `<img>` with drop-shadow pre-written
- [ ] Slide 7 uses `../public/book-cover-mockup.png` (no commission needed)
- [ ] Closing support line: `More in Leadership Isn't Personal — Kindle link in comments.`
- [ ] Body text: bullets with `→` markers, not run-on sentences
- [ ] PDF exports without errors

**Phase 2:**
- [ ] 6 commissioned PNGs in `book carousel/public/commissions/book-<slug>/`
- [ ] All images are RGBA (true alpha) — verify with `python3 -c "from PIL import Image; img=Image.open('slide-01-cover.png'); print(img.mode)"`
- [ ] Every content slide `<img>` has `filter:drop-shadow(0 4px 12px rgba(0,0,0,0.28)) drop-shadow(0 1px 4px rgba(0,0,0,0.14))`
- [ ] `_key-alpha.py` was NOT run
- [ ] PDF re-exported and moved to `book carousel/output/`
- [ ] Reported done
