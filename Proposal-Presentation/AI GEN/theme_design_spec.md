# UBC Research — Theme Design Specification

## I. Project Information

| Item | Value |
|---|---|
| **Theme Name** | `ubc-research` |
| **Page Format** | 16:9 presentation |
| **Best For** | UBC thesis proposals, academic talks, engineering research |
| **Style Objective** | Academic |
| **Complexity Level** | Rich |
| **Created Date** | 2026-12-01 |

## II. Page Specification

| Property | Value |
|---|---|
| **Format** | 16:9 |
| **Touying Setting** | `config-page(paper: "presentation-16-9")` |
| **Margins** | top: 3.5em, bottom: 2em, x: 2em |

## III. Visual Theme

### Design Philosophy

Translate the thesis starter's book-like hierarchy into a projection-ready
research presentation: UBC navy establishes institutional identity; clear white
space and fine rules preserve academic clarity; chapter numbers create deliberate
transitions. A restrained calcite-gold accent connects the visual system to
mineral precipitation without turning the scientific content into decoration.

### Color Scheme — Fixed Palette

| Role | Color Name | HEX | `palette.key` | Purpose |
|---|---|---|---|---|
| **Primary** | UBC navy | `#12346c` | `palette.primary` | Branding, headings, rail |
| **Dark** | Deep navy | `#0b2147` | `palette.dark` | Focus backgrounds |
| **Accent** | Calcite gold | `#c28a2c` | `palette.accent` | Key measurements and mineral cues |
| **Background** | Paper white | `#ffffff` | `palette.bg` | Main slide field |
| **Card** | Blue-gray wash | `#f2f5f8` | `palette.card` | Panels and table rows |
| **Text Dark** | Ink | `#202b38` | `palette.text-dark` | Titles |
| **Text Body** | Graphite | `#2b3542` | `palette.text-body` | Body copy |
| **Text Light** | Slate | `#627286` | `palette.text-light` | Captions and metadata |
| **Border** | Mist | `#d8e0e8` | `palette.border` | Rules and panel edges |

All colors are defined in the theme palette. Gold is reserved for evidence and
emphasis; it is not used as a second branding color.

### Touying Color Mapping

| Touying Role | Mapped To | Usage |
|---|---|---|
| `primary` | `palette.primary` | Alert and theme actions |
| `neutral-lightest` | `palette.bg` | Light text on dark slides |
| `neutral-darkest` | `palette.text-dark` | Dark text on light slides |

## IV. Typography System

| Role | Font Stack | Typst Setting |
|---|---|---|
| **Primary** | Arial | Set in `main.typ` and `demo.typ`, not `template.typ` |
| **Code** | Arial | No code-heavy content is planned |

| Property | Value | Notes |
|---|---|---|
| **Base Size** | 20pt | Theme entry size; readable at projection scale |
| **Slide Title** | 1.35–1.5em | Dark navy, medium/semi-bold |
| **Cover Title** | 2.2–2.5em | Strong left alignment and short line lengths |
| **Captions** | 0.72–0.78em | Source notes remain legible and secondary |

## V. Slide Type Definitions

### Cover Slide (`title-slide`)

- **Background**: White with a full-height navy rail on the left.
- **Layout**: Left-aligned title and optional subtitle; presenter, supervisor,
  course, and date sit in a restrained lower information band.
- **Metadata**: Render only fields supplied by the deck; do not add new cover
  wording to the faithful source-content version.
- **Decorative elements**: Local UBC mark as a large, faint watermark at the
  lower-right; one short calcite-gold rule.
- **Colors**: Navy title, graphite body, slate metadata.

### Section Slide (`new-section-slide`)

- **Background**: White.
- **Layout**: Oversized, faint section number at left; section label and title
  aligned to the thesis starter's chapter-title grid.
- **Decorative elements**: Narrow navy left rail and one gold accent rule.
- **Numbering**: Two-digit chapter number, automatically derived from the
  level-one heading.

### Content Slide (`slide`)

- **Background**: Paper white.
- **Header**: Navy title with a fine rule; compact section label when available.
- **Footer**: Thin border rule, presentation name, and slide counter.
- **Content area**: Open white canvas by default; blue-gray panels only when they
  clarify a comparison, process, or callout. Figures retain their source aspect
  ratio and receive small, truthful attribution.

### Focus Slide (`focus-slide`)

- **Background**: Deep navy.
- **Text**: A single short research question or takeaway in white, with a
  calcite-gold underline. No body-card grid.

### Ending Slide (`ending-slide`)

- **Background**: White with navy rail and subtle logo mark, bookending the cover.
- **Layout**: Concise contribution / discussion prompt and presenter details;
  designed to remain on screen during Q&A, not a generic thank-you page.

## VI. Component Design

| Component | Signature | Purpose | Visual Description |
|---|---|---|---|
| `figure-panel` | `figure-panel(caption: none, source: none)[visual]` | Present an image/chart with readable provenance | Opaque pale frame, centered visual, optional caption/source lines |
| `quote-block` | `quote-block(attribution: none, source: none)[quotation]` | Isolate one brief quotation or framing question | Italic text with calcite-gold rule and optional attribution |
| `highlight-block` | `highlight-block(title, body, accent: palette.primary)` | Emphasize an insight, result, or caveat | Pale panel with semantic left rule; `result-block` uses calcite gold |
| `stat-block` | `stat-block(value, label, detail: none, accent: palette.primary)` | Emphasize one contextualized statistic | Large value, short label, optional supporting detail |
| `comparison-panel` | `comparison-panel(left-title, left-body, right-title, right-body)` | Compare two alternatives | Paired panels using navy and calcite-gold accents |
| `tailings-metric` | `tailings-metric(value, label)` | Emphasize one contextualized quantity | Large navy value, short slate label, small gold rule; no enclosing card unless the layout needs one |
| `research-callout` | `research-callout(title, body, accent: palette.primary)` | State a question, implication, or caveat | Opaque pale panel with a colored left rule and concise heading |
| `evidence-caption` | `evidence-caption(source)` | Attribute a figure or data point | Small slate text beneath the exhibit |
| `protocol-step` | `protocol-step(number, title, body)` | Explain sequential experimental steps | White panel with top rule, numbered badge, and compact text |
| `comparison-table` | `comparison-table(headers, rows, align: center + horizon)` | Compare experimental conditions or preliminary results | Bare Typst table, navy header, alternating white/blue-gray rows |

### Layout Contract

| Component / slide group | Content relationship | Primitive | Spacing & alignment | Equalization behavior | Demo evidence |
|---|---|---|---|---|---|
| Figure panel | Exhibit, caption, and provenance | `block` + `stack` | Center visual, caption below | Intrinsic height | MICP mechanism demo |
| Quote block | Quotation and attribution | `block` + `stack` | Italic body, separated source line | Intrinsic height | Proposal framing demo |
| Comparison panel | Two peer alternatives | `cols` + highlight blocks | Equal columns and gutters | Intrinsic height | Application route demo |
| Research callout | One claim plus explanation | `block` + `stack` | Left-aligned, `.8em` stack | Intrinsic height | Research question demo |
| Protocol row | Ordered experimental phases | `cols` | Three peers, even gutters | No lazy equalization by default | Method sequence demo |
| Comparison table | Values aligned by variable/sample | `table` | Native table alignment and padding | Native table sizing | Urease results demo |
| Metric emphasis | One value with context | `stack` | Centered, `.8em` minimum | Intrinsic height | Tailings context demo |

## VII. Design Principles

| # | Principle | Rationale |
|---|---|---|
| 1 | Keep the thesis starter's institutional structure | The rail, section number, white field, and restrained logo treatment are recognizable source cues. |
| 2 | Let evidence lead | Source figures and measured results carry more visual weight than decoration. |
| 3 | Use gold semantically | Gold marks calcite-related quantities or the principal finding, not general ornament. |
| 4 | Preserve projection readability | Favor short copy, generous whitespace, and captions no smaller than necessary. |
| 5 | Change layout when the information relationship changes | Methods, comparisons, evidence, and milestones should not all become cards. |

## VIII. Design References

| Reference | Description |
|---|---|
| `../Proposal/template/globals.typ` | Source navy `#12346c` |
| `../Proposal/template/template.typ` | Thesis cover rail, chapter-number layout, large logo watermark, restrained hierarchy |
| `../assets/UBC-logo.svg` | Existing local watermark artwork; preserve the original asset |
| `Thesis Proposal Presentation Draft.pdf` | 16:9 slide ratio, research content, and source figures |
| `https://github.com/Splines/typst-thesis-starter/tree/main` | User-provided thesis-template reference |

## Output Files

- `template.typ` — UBC Research theme implementation
- `demo.typ` — Compilable theme demonstration
- `theme.md` — Theme API summary
- `theme_design_spec.md` — This specification
