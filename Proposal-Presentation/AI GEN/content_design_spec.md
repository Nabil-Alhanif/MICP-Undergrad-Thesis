# Biocementation Thesis Proposal — Reframed Edition

## I. Project Information

| Item | Value |
|---|---|
| **Project Name** | Biocementation: Mine-Tailings Stabilization |
| **Page Format** | 16:9 (presentation) |
| **Page Count** | 18 slides, including cover, section dividers, references, and Q&A close |
| **Style Objective** | D) Academic |
| **Complexity Level** | Rich |
| **Target Audience** | CHBE 495 proposal committee and adjacent chemical/biological, geotechnical, and microbiology researchers |
| **Use Case** | Live thesis-proposal presentation, approximately 15–20 minutes, followed by questions |
| **Created Date** | 2026-12-01 |

This is Option 2 of a two-version delivery. Option 1 is the content-faithful
27-slide visual refresh described in `content_design_spec_original.md`.

## II. Theme Selection

| Property | Value |
|---|---|
| **Theme Source** | user / project-local custom |
| **Theme Name** | UBC Research (`ubc-research`) |
| **Theme Doc** | `theme.md` |
| **Entry Function** | `ubc-research-theme` |
| **Template File** | `template.typ` |

## III. Third-party Packages

| Package | Version | Import | Purpose |
|---|---|---|---|
| touying | 0.7.4 | `@preview/touying:0.7.4` | Slide framework |
| mitex | 0.2.7 | `@preview/mitex:0.2.7` | Typeset the MICP reaction without rewriting its LaTeX notation |
| Typst bibliography | Built in | `bibliography(...)`, `@key` | Inline citations and selected references |

No chart package is planned. Existing raster figures are reproduced without
reconstructing values that are not available in the source.

## IV-A. Narrative Architecture

### Narrative Arc

**Selected arc**: Funnel — tailings challenge → MICP mechanism and constraints →
research objectives → integrated methods → preliminary signal → expected
contribution.

### Audience Knowledge Gap

| Question | Answer |
|---|---|
| What does the audience already know? | Mine tailings need stable, site-appropriate management; the audience has engineering/science familiarity. |
| What is the one thing they must know after? | The proposal tests low-cost growth media, cementation chemistry, and practical delivery as a connected MICP pathway for tailings. |
| What misconception might they hold? | A single bacterial strain or cementation recipe will transfer directly to every tailings material. |
| What action should they take? | Evaluate the experimental plan and advise on the conditions needed before scale-up. |

### Ghost Deck Test

> Tailings demand safer management → ureolytic MICP can bind particles → strain,
> chemistry, and delivery determine performance → the proposal tests all three
> together → preliminary data justify continued screening → the work will
> establish a practical path for tailings trials.

### Design Principles

| # | Principle |
|---|---|
| 1 | Action titles state the inference, not only the topic. |
| 2 | Use the proposal's original data and images; do not infer missing measurements. |
| 3 | Treat low-cost media, chemistry, and application as one connected experimental pathway. |
| 4 | Preserve source-image pixels and use `contain`; do not crop diagrams or embedded labels. |

### Visual Direction

| Item | Decision |
|---|---|
| **Visual Premise** | Translate the thesis starter's UBC-navy chapter hierarchy into research slides; a narrow rail and restrained mineral-gold rule mark transitions, while evidence remains on a white field. |
| **Cross-Page Continuity** | Navy headings and fine rules on content pages; the cover and two section dividers use the stronger chapter-number treatment; the ending bookends the cover. |
| **Image Treatment** | Reuse all 17 embedded source images. Preserve all embedded text and data; use `contain`, no crop, neutral background, and concise captions identifying them as retained from the supplied draft. The source PDF does not provide the images' original citations. |
| **Typography Delivery Plan** | English, projected live presentation; Arial, 20 pt body baseline. Captions and references may use the theme's compact caption scale. |
| **Optional Crop-Safe Background** | None. The local UBC mark is a faint watermark only on cover/close, not a content-page background. |

## IV. Content Outline

| Page # | Slide Type | Title | Narrative Fn | Visual Rhythm | Page Rhythm | Key Content | Layout Notes |
|---:|---|---|---|---|---|---|---|
| 1 | title-slide | Biocementation: Study of Low-Cost Medium Design and Method of MICP Application for Mine Tailing Solidification | hook | hero-light | anchor | Author, supervisor, CHBE 495, date | Thesis-starter cover rail and UBC mark |
| 2 | new-section-slide | Why stabilize mine tailings? | breathe | hero-light | anchor | Section transition | Auto-generated chapter divider |
| 3 | slide | Tailings create a large storage and exposure challenge | ground | content-light | dense | 8.85 billion tonnes in 2016; tailings forms; copper context; breach and dust examples | Asymmetric text/image composition; three images, all uncropped |
| 4 | slide | Ureolytic MICP can precipitate calcite between particles | build | content-light | dense | Urease, urea hydrolysis, calcium, carbonate, particle bonding | Mechanism image with brief explanation |
| 5 | slide | Strain, cementation chemistry, pH, and temperature shape MICP response | build | content-light | dense | Bacterial type; urea/Ca²⁺; pH range; optimum values; temperature range | Two pH figures plus compact factor explanation |
| 6 | slide | Media cost and site availability belong in the formulation decision | pivot | content-light | dense | Laboratory media and low-cost alternatives; availability/transport challenge | Cost comparison table and brief source note |
| 7 | new-section-slide | How the proposal will test an integrated MICP pathway | breathe | hero-light | anchor | Transition into experimental design | Auto-generated chapter divider |
| 8 | slide | Three objectives connect bacterial growth, chemistry, and application | resolve | content-light | dense | Research question and the three original objectives | Objective list plus research callout |
| 9 | slide | Local Highland Valley Copper isolates complement the model strain | build | content-light | dense | *S. pasteurii* and two environmental isolates; Gram-stain morphotyping | Two microscopy images, contain, no crop |
| 10 | slide | Five-media screening narrows candidates for flask-scale testing | build | content-light | dense | Five media, OD600, conductivity/urease, additives | Microplate image and preliminary growth chart |
| 11 | slide | Environmental sample 1 leads the preliminary urease screen | prove | content-light | dense | OD600 and urease activity for three samples and control | Native table; call out 1.56 mM/min as preliminary, not final strain selection |
| 12 | slide | Central-composite trials will tune urea, calcium, and pH stabilization | build | content-light | dense | 0.25–0.75 M ranges, one-week incubation, filtration, acid-wash measurement | Two concentration images, reaction in MiTeX |
| 13 | slide | Application methods trade equipment, coverage, and soil disturbance | build | content-light | dense | Injection, surface percolation, premixing | Preserve and show the application schematic; compare methods beside it |
| 14 | slide | The supplied draft illustrates MICP beyond small specimens | prove | content-light | breathing | Small cylinder and approximately 100 m³ field example | Two supplied images at contain; no fabricated provenance |
| 15 | slide | Fibre-assisted mixing and strength tests probe the cemented material | prove | content-light | dense | Fibre nucleation/tensile rationale; 7.5 cm × 15 cm specimens; compression/tension | Fibre images plus compact test plan |
| 16 | slide | The work plan moves from screening to treatment and analysis | resolve | content-light | dense | December–April activities and integration schematic | Timeline at left; implementation image at right |
| 17 | slide | Selected sources ground the proposal's claims and methods | prove | content-light | dense | References cited in the reframed deck; note image-source limitation | Compact bibliography; clarify that original image credits are absent in the supplied draft |
| 18 | ending-slide | The study will test whether a lower-cost MICP pathway is practical for tailings | resolve | hero-light | anchor | Expected contribution; discussion prompt | Concise close, stays on screen for Q&A |

### Slide 3 — Tailings create a large storage and exposure challenge

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Context figure strip plus two-column explanation |
| **Narrative Function** | ground |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `tailings-metric`, `evidence-caption` |
| **Image** | `p2_0`, `p4_1`, `p4_2` |
| **Image Framing** | Landscape storage photo and two failure/dust images; `contain`; no crop |
| **Source / Citation** | @bartonOwnershipMineTailings2025; @edrakiDesigningMineTailings2014 |

**Content**:
- Tailings include fine-grained rock, soil, silt, and clay; the supplied draft reports 8.85 billion tonnes in 2016.
- Copper processing can produce a large share of the tailings stream (as stated in the supplied draft).
- Tailings ponds, backfill, and thickened paste manage tailings differently.
- Breaches and dried surfaces can create slurry release and dust exposure.

### Slide 4 — Ureolytic MICP can precipitate calcite between particles

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Large mechanism exhibit beside a three-step explanation |
| **Narrative Function** | build |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `research-callout`, `evidence-caption` |
| **Image** | `p5_3` |
| **Image Framing** | Original mechanism image, `contain`; retain embedded labels |
| **Source / Citation** | @castro-alonsoMicrobiallyInducedCalcium2019; source figure retained from supplied draft |

**Content**:
- Urease-producing bacteria hydrolyse urea.
- Ureolysis shifts carbonate chemistry and pH.
- With available calcium, calcium carbonate can precipitate at particle contacts.

### Slide 5 — Strain, chemistry, pH, and temperature shape MICP response

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Factor list with two pH-response figures |
| **Narrative Function** | build |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `evidence-caption` |
| **Image** | `p10_6`, `p10_7` |
| **Image Framing** | Side-by-side, `contain`; preserve plot labels |
| **Source / Citation** | @okwadhaOptimumConditionsMicrobial2010; plot images retained from supplied draft |

**Content**:
- *S. pasteurii* is a common model, but local isolates may better suit the mine environment.
- Urea and calcium concentrations influence precipitation and distribution.
- The draft reports tailings pH of 4–8, urease optimum near 8.5, and *S. pasteurii* growth near pH 9; high pH can slow growth.
- Temperature affects growth and urease activity; the draft identifies 20–37 °C as a useful range and notes cold-climate relevance.

### Slide 6 — Media cost and site availability belong in the formulation decision

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Cost comparison table plus site-supply challenge |
| **Narrative Function** | pivot |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `comparison-table`, `research-callout` |
| **Image** | none |
| **Image Framing** | n/a |
| **Source / Citation** | Costs are reproduced from the supplied draft; @omoregieLowcostCultivationSporosarcina2019; @abharianDevelopmentLowcostMICP2026 |

**Content**:
- Draft-listed laboratory media costs range from nutrient broth and yeast extract to cooked-meat medium.
- Bakery yeast is listed as a lower-cost alternative; molasses is also proposed.
- Availability, production location, and transportation distance matter alongside laboratory price.

### Slide 8 — Three objectives connect bacterial growth, chemistry, and application

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Three ordered objectives with a concise research question |
| **Narrative Function** | resolve |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `protocol-step`, `research-callout` |
| **Image** | none |
| **Image Framing** | n/a |
| **Source / Citation** | Supplied proposal draft |

**Content**:
- Compare MICP-capable bacteria across media compositions.
- Design a cementation solution that yields useful precipitation in reasonable time.
- Design a scalable application method for mine-tailings cementation.
- Research question: which combination of organism, medium, chemistry, and delivery should advance to tailings trials?

### Slide 9 — Local Highland Valley Copper isolates complement the model strain

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Two microscopy images with strain/sample labels |
| **Narrative Function** | build |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | breathing |
| **Components Used** | `evidence-caption` |
| **Image** | `p16_11`, `p16_12` |
| **Image Framing** | Equal-height, `contain`; keep each source image uncropped |
| **Source / Citation** | Images retained from supplied draft; no underlying credits printed there |

**Content**:
- Three samples: *Sporosarcina pasteurii* and two environmental samples from Highland Valley Copper Mine.
- Gram staining is used for cell morphotyping.

### Slide 10 — Five-media screening narrows candidates for flask-scale testing

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Screening workflow and source growth chart |
| **Narrative Function** | build |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `research-callout`, `evidence-caption` |
| **Image** | `p18_13`, `p22_15` |
| **Image Framing** | Instrument illustration and chart side-by-side, `contain`; no crop |
| **Source / Citation** | @cuiQuantitativeHighthroughputUrease2022 for screening context; figures retained from supplied draft |

**Content**:
- Test LB broth, bakery yeast extract, molasses, corn syrup liquor, and hay fermentate.
- Monitor growth using OD600 and urease activity using conductivity.
- Include urea, nickel/trace elements, nutrient broth, and buffer/salts as appropriate.
- Use the microplate screen to select five candidate formulations for flask-scale testing.

### Slide 11 — Environmental sample 1 leads the preliminary urease screen

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | One native data table with a single-result callout |
| **Narrative Function** | prove |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `comparison-table`, `research-callout` |
| **Image** | none |
| **Image Framing** | n/a |
| **Source / Citation** | Preliminary values transcribed from the supplied proposal draft |

**Content**:
- *S. pasteurii*: OD600 0.52; urease activity 0.24 mM/min.
- Environmental sample 1: OD600 1.35; urease activity 1.56 mM/min.
- Environmental sample 2: OD600 0.98; urease activity 0.13 mM/min.
- Control: OD600 0.02; urease activity 0.02 mM/min.
- Describe this as an early screening signal, not a final strain selection.

### Slide 12 — Central-composite trials will tune urea, calcium, and pH stabilization

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Concentration images plus compact experimental matrix |
| **Narrative Function** | build |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `comparison-table`, `evidence-caption` |
| **Image** | `p8_4`, `p8_5` |
| **Image Framing** | Two source micrographs, `contain`; preserve embedded scale bars |
| **Source / Citation** | @okwadhaOptimumConditionsMicrobial2010; images retained from supplied draft |

**Content**:
- Vary urea and Ca²⁺ between 0.25 and 0.75 M, with or without a pH stabilizer.
- Use a central-composite design.
- Incubate for one week with shaking, filter through a microfilter, and quantify precipitated CaCO₃ with an acid-wash method.
- The supplied draft notes equimolar reaction stoichiometry but no consensus on which reagent should be in excess.

### Slide 13 — Application methods trade equipment, coverage, and soil disturbance

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Source column diagram beside three method summaries |
| **Narrative Function** | build |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `research-callout`, `evidence-caption` |
| **Image** | `p13_8` |
| **Image Framing** | Diagram at `contain`; no crop |
| **Source / Citation** | Diagram retained from supplied draft |

**Content**:
- Injection passes bacterial culture and cementation solution through a column, with flushing and water cover during curing.
- Surface percolation sprays or trickles solutions without heavy machinery but is limited by infiltration.
- Premixing may achieve homogeneity but can disturb local soil.

### Slide 14 — The supplied draft illustrates MICP beyond small specimens

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Paired scale examples with one caption |
| **Narrative Function** | prove |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | breathing |
| **Components Used** | `evidence-caption` |
| **Image** | `p14_9`, `p14_10` |
| **Image Framing** | Small cylinder and field-scale example, both `contain`; do not crop labels |
| **Source / Citation** | Images retained from supplied draft; original credits not shown in that file |

**Content**:
- Show the draft's example spanning a small cylinder to an approximately 100 m³ application.
- Avoid treating the images alone as evidence of performance; distinguish scale illustration from measured result.

### Slide 15 — Fibre-assisted mixing and strength tests probe the cemented material

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Fibre images beside specimen geometry and test plan |
| **Narrative Function** | prove |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `evidence-caption`, `research-callout` |
| **Image** | `p20_14` |
| **Image Framing** | Two source specimen images in one exhibit, `contain`; no crop |
| **Source / Citation** | Image retained from supplied draft; original credits not shown in that file |

**Content**:
- The proposal explores premixing fibres as calcite-nucleation sites and a possible tensile-strength contribution.
- Spray the culture regularly during the trial.
- Cast cylinders 7.5 cm in diameter and 15 cm high.
- Test compressive and tensile response; switch to soil tests if the material characteristics require it.

### Slide 16 — The work plan moves from screening to treatment and analysis

| Property | Value |
|---|---|
| **Slide Type** | content |
| **Layout Treatment** | Month-by-month timeline plus implementation schematic |
| **Narrative Function** | resolve |
| **Visual Rhythm** | content-light |
| **Page Rhythm** | dense |
| **Components Used** | `comparison-table`, `evidence-caption` |
| **Image** | `p26_16` |
| **Image Framing** | Timeline at left, process schematic at right; `contain`, no crop |
| **Source / Citation** | Schedule and schematic retained from supplied draft |

**Content**:
- December: finalize proposal, obtain media ingredients, calibrate NanoDrop, passage bacteria, and stain cells.
- January: screen growth in the microplate reader and test cementation-solution measurement and formulation.
- February: immersion trials, hand-made concrete trial, curing chamber, automated percolation setup.
- March: cement making, analysis, data analysis, and report writing.
- April: report writing.

## IV-B. Typography Ratio System

| Role | Ratio | Example (base=20pt) | Weight |
|---|---:|---:|---|
| Cover title | 2.2–2.5x | 44–50pt | Bold |
| Section title | 1.6–2.0x | 32–40pt | Semibold |
| Slide title | 1.3–1.5x | 26–30pt | Semibold |
| Body | 1.0x | 20pt | Regular |
| Caption/label | 0.7–0.8x | 14–16pt | Regular |
| Footnote/reference | 0.6–0.7x | 12–14pt | Regular |

## IV-C. Layout Pattern Library

Use `cols` for an exhibit and its interpretation; use a native table for exact
preliminary values; use a short month-by-month table for the work plan. Preserve
source figures with `contain`, never crop figures or embedded labels, and do not
rebuild charts where the source provides only an image.

## V. Image Resource List

**Style Anchor**: none — all imagery is user-supplied source material.

| Filename | Purpose | Image Type | Text Policy | Acquire Via | Status | Intended Slides (reframed / original) | Framing / Crop Safety | Alt Text / Caption / Source | Description |
|---|---|---|---|---|---|---|---|---|---|
| `p2_0.jpeg` | Tailings context | hero | embedded | user | ready | 3 / 2 | 16:9 slot, contain, no crop | Tailings pond; retained from supplied draft | Low-resolution landscape image |
| `p4_1.jpeg` | Dust exposure | side-illustration | embedded | user | ready | 3 / 4 | 4:3 slot, contain | Dried tailings/dust; original credit not printed in draft | Preserve complete image |
| `p4_2.jpeg` | Failure context | side-illustration | embedded | user | ready | 3 / 4 | 4:3 slot, contain | Tailings breach scene; original credit not printed in draft | Preserve complete image |
| `p5_3.jpeg` | MICP mechanism | diagram | embedded | user | ready | 4 / 5 | 16:9 slot, contain | Ureolysis and carbonate precipitation; source not printed in draft | Preserve reaction labels |
| `p8_4.jpeg` | Cementation concentration | diagram | embedded | user | ready | 12 / 8 | 4:3 slot, contain | Micrograph marked 0.25 M; source not printed in draft | Preserve scale and labels |
| `p8_5.jpeg` | Cementation concentration | diagram | embedded | user | ready | 12 / 8 | 4:3 slot, contain | Micrograph marked 0.5 M; source not printed in draft | Preserve scale and labels |
| `p10_6.png` | pH response | diagram | embedded | user | ready | 5 / 10 | 4:3 slot, contain | OD600 against initial pH; source not printed in draft | Do not redraw |
| `p10_7.jpeg` | pH response | diagram | embedded | user | ready | 5 / 10 | 4:3 slot, contain | Urease activity against initial pH; source not printed in draft | Do not redraw |
| `p13_8.jpeg` | Injection setup | diagram | embedded | user | ready | 13 / 13 | 1:1 slot, contain | Column-injection schematic; source not printed in draft | Preserve all labels |
| `p14_9.jpeg` | Field application | side-illustration | embedded | user | ready | 14 / 14 | 16:9 slot, contain | Field-scale example; source not printed in draft | Preserve complete image |
| `p14_10.jpeg` | Small specimen | side-illustration | embedded | user | ready | 14 / 14 | 1:1 slot, contain | Small-cylinder example; source not printed in draft | Keep as supplied, including small original pixels |
| `p16_11.jpeg` | Cell morphotyping | grid-asset | embedded | user | ready | 9 / 16 | 1:1 slot, contain | Gram-stain image; identity not labeled in raster | Use adjacent to partner image |
| `p16_12.jpeg` | Cell morphotyping | grid-asset | embedded | user | ready | 9 / 16 | 1:1 slot, contain | Gram-stain image; identity not labeled in raster | Use adjacent to partner image |
| `p18_13.jpeg` | Screening apparatus | side-illustration | embedded | user | ready | 10 / 18 | 4:3 slot, contain | Microplate-reader illustration; source not printed in draft | Preserve full illustration |
| `p20_14.jpeg` | Fibre treatment | side-illustration | embedded | user | ready | 15 / 20 | 16:9 slot, contain | Fibre-assisted specimens; source not printed in draft | Preserve both specimen panels |
| `p22_15.png` | Preliminary growth | diagram | embedded | user | ready | 10 / 22 | 16:9 slot, contain | Growth-rate graph; source not printed in draft | Keep image values/labels unchanged |
| `p26_16.jpeg` | Facility integration | diagram | embedded | user | ready | 16 / 26 | 16:9 slot, contain | Tailings-management schematic; source not printed in draft | Preserve full diagram |

The reframed version includes a concise disclosure that the supplied draft
contains no original credits for its embedded figures. The faithful version
preserves the source slides without adding visible attribution text.

## VI. Chart & Diagram List

| Slide # | Chart Type | Package | Data Source | Notes |
|---:|---|---|---|---|
| 5 | pH response figures | none | Supplied draft image pair | Reuse as-is; no reconstruction |
| 10 | Growth-rate figure | none | Supplied draft image | Reuse as-is; no inferred measurements |
| 11 | Preliminary urease table | Native Typst table | Supplied draft values | OD600 and urease activity |
| 12 | Cementation micrographs | none | Supplied draft image pair | Preserve all labels |
| 13 | Injection diagram | none | Supplied draft image | Keep complete schematic |
| 16 | Facility diagram | none | Supplied draft image | Keep complete schematic |

## VII. Speaker Notes

Academic tone: measured and evidence-citing. Each slide's notes state the
takeaway, explain its exhibit, distinguish proposed methods from preliminary
results, acknowledge source-image attribution gaps, and transition to the next
step. Every slide has a `#speaker-note[...]` block.

## VIII. Companion Files

| File | Purpose |
|---|---|
| `main.typ` | Reframed 18-slide edition |
| `main-original.typ` | 27-slide, content-faithful visual refresh |
| `content_design_spec_original.md` | Slide-by-slide preservation map for Option 1 |
| `template.typ` / `theme.md` | Shared UBC Research theme |
| `sources/thesis-proposal-draft.md` | Converted source text |
| `sources/thesis-proposal-draft_files/` | All 17 extracted source images |
| `sources/references.bib` | Thesis bibliography |
| `sources/additional-references.bib` | Verified source for the 8.85-billion-tonne figure |

## IX. Spec Completeness and Technical Constraints

- Touying 0.7.4; project-local theme API documented in `theme.md`.
- Content stays in the entry files; palette and reusable visual styling stay in `template.typ`.
- All 17 source images are referenced in both entries; no image crops.
- Citations are tied to claims; the draft's image-credit gaps are disclosed, not guessed.
- Every slide in both entries includes speaker notes.
- Reframed version: 18 slides; Option 1: exactly 27 slides, preserving title, order, wording, and original blank References slide.
