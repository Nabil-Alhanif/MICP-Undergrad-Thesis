# UBC Research Theme

**Type**: Custom (project-local theme)  
**Touying version**: 0.7.4  
**Entry function**: `ubc-research-theme`  
**Style**: Thesis-starter-inspired, restrained, academic  
**Primary color**: `#12346c` (UBC navy)  
**Best For**: UBC thesis proposals, academic talks, and engineering research  
**Style Objective**: Academic  
**Complexity Level**: Rich

## Description

UBC Research carries the thesis starter's navy, cover rail, chapter numbering,
and local UBC mark into a presentation system. White space and fine rules keep
the deck readable in a room; the calcite-gold accent is reserved for evidence
and MICP-related emphasis.

## Quick Start

```typst
#import "@preview/touying:0.7.4": *
#import "template.typ": *

#show: ubc-research-theme.with(
  aspect-ratio: "16-9",
  config-common(breakable: false),
  config-info(
    title: [Presentation Title],
    author: [Author Name],
    date: [December 3rd, 2026],
  ),
)

#set text(font: "Arial")
#title-slide(supervisor: [Dr. Susan Baldwin], course: [CHBE 495])

= Research Background
== An action-title slide
Slide content.

#ending-slide[Key contribution and discussion prompt]
```

## Theme Parameters

| Parameter | Type | Default | Description |
|---|---|---|---|
| `aspect-ratio` | string | `"16-9"` | Slide aspect ratio |
| `align` | alignment | `horizon` | Default content alignment |
| `footer` | content/function | `none` | Left footer content; may be `self => ...` |

## Fonts

Fonts are selected in `main.typ`, not `template.typ`. Arial is used for this
deck and is available in the thesis Nix development shell.

## Available Slide Types

### `#title-slide(supervisor: none, course: none)`

Cover with UBC navy rail, left-aligned title and source-provided metadata,
calcite-gold rule, and a faint watermark from `assets/ubc-logo.svg`. Institution,
subtitle, supervisor, and course appear only when supplied.

### `#slide(title: auto, align: auto)`

Standard content slide with a small section label, navy action title, fine rule,
and restrained footer with slide count.

### `= Section Heading`

Automatically creates a chapter-style divider with a large pale section number,
navy left rail, and gold accent rule.

### `#focus-slide[...]`

Deep-navy emphasis slide for one research question or key takeaway.

### `#ending-slide[...]`

Light closing slide that keeps the contribution and discussion prompt visible
during Q&A.

## Reusable Components

### `#figure-panel(caption: none, source: none)[visual]`

Frames an image or diagram on a pale surface, then adds an optional caption and
source line. Pass an `image(..., width: 100%)` with `fit: "contain"` when the
figure has labels that must not be cropped.

```typst
#figure-panel(
  caption: [Urease-mediated calcite precipitation],
  source: [Source: supplied proposal draft],
)[
  #image("assets/mechanism.png", width: 100%)
]
```

### `#quote-block(attribution: none, source: none)[quotation]`

Sets apart a short quotation or framing question with an italic treatment and
an accent rule. Attribution and source are optional.

```typst
#quote-block(
  attribution: [Proposal framing],
  source: [From the supplied draft],
)[Potential solution? Soil stabilisation!]
```

### `#highlight-block(title, body, accent: palette.primary)`

Emphasizes an interpretation, caveat, or key point. Use the navy accent for
insights; use `palette.accent` or `#result-block(title, body)` for a result.

```typst
#highlight-block[Research implication][
  Environmental sample 1 leads the preliminary urease screen.
]

#result-block[Preliminary result][
  Environmental sample 1: 1.56 mM/min.
]
```

### `#stat-block(value, label, detail: none, accent: palette.primary)`

Displays a large, contextualized statistic. `#tailings-metric(value, label)`
remains as a compatibility alias for a two-line stat block.

### `#comparison-panel(left-title, left-body, right-title, right-body)`

Places two titled treatments side by side. The left panel uses UBC navy; the
right panel uses calcite gold. Use it for genuine contrasts, not unrelated
content.

```typst
#comparison-panel(
  [Injection],
  [High control; requires column access.],
  [Surface percolation],
  [Low equipment demand; limited by infiltration.],
)
```

### `#tailings-metric(value, label)`

Emphasizes one contextualized quantity using a large navy value and a short
slate label.

### `#research-callout[Title][Body]`

Pale panel with a semantic left rule for a research question, implication, or
caveat. Supports `accent: palette.primary` or `palette.accent`.

### `#evidence-caption[Source]`

Small, muted attribution beneath a figure or data exhibit.

### `#protocol-step(number, title, body)`

Compact numbered stage for experimental sequences. Use one direct component per
column when enabling `cols(lazy-layout: true)`.

### `#comparison-table(headers, rows, columns: auto, align: center + horizon)`

Native Typst table with navy header, alternating white/pale rows, and consistent
padding.

## Color Scheme

| Role | HEX | `palette.key` | Purpose |
|---|---|---|---|
| Primary | `#12346c` | `palette.primary` | Branding, headings, rails |
| Dark | `#0b2147` | `palette.dark` | Focus backgrounds |
| Accent | `#c28a2c` | `palette.accent` | Calcite/evidence emphasis |
| Background | `#ffffff` | `palette.bg` | Main slide field |
| Card | `#f2f5f8` | `palette.card` | Panels and table rows |
| Text dark | `#202b38` | `palette.text-dark` | Titles |
| Text body | `#2b3542` | `palette.text-body` | Main copy |
| Text light | `#627286` | `palette.text-light` | Captions and metadata |
| Border | `#d8e0e8` | `palette.border` | Rules and edges |

## Compatibility

- **Touying**: 0.7.4
- **Typst**: Latest stable release
- **Fonts**: Arial (deck-local setting)

## Files

- `template.typ` — Theme functions and palette
- `theme_design_spec.md` — Approved visual specification
- `demo.typ` — Compilable theme example

See `demo.typ` for a sample of the theme components and slide types.
