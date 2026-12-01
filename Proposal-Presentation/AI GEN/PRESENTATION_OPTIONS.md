# Presentation options

Both decks use the project-local `ubc-research` Touying theme and retain all
17 images extracted from the supplied draft PDF.

| Option | Source | PDF | Slides | Treatment |
|---|---|---|---:|---|
| 1 — Original content, refreshed design | `main-original.typ` + `template-original.typ` | `output/original/slides.pdf` | 27 | Preserves the draft's wording and slide order; editable body text ≥18 pt, titles 24–36 pt; its final References slide remains blank, as in the supplied PDF. |
| 2 — Reframed proposal | `main.typ` | `output/reframed/slides.pdf` | 18 | Reorders and condenses the story into a research narrative with citations and a Q&A close. |

`output/slides.pdf`, `output/overview.png`, and `output/pngs/` are the primary
reframed edition. Each option also has its own overview, per-slide PNGs, and
compile manifest inside its output folder.

Reusable theme blocks are documented in `theme.md`: `figure-panel`,
`quote-block`, `highlight-block`/`result-block`, `stat-block`,
`comparison-panel`, `protocol-step`, and `comparison-table`.

Text embedded in the supplied raster figures is preserved at its original pixel
size; it is not re-typeset or enlarged.

## Rebuild

From this directory, with the thesis-level direnv environment active:

```bash
python3 .opencode/skills/seaslides-typst-slides-skill/scripts/typst_compiler.py . --all --entry main.typ
python3 .opencode/skills/seaslides-typst-slides-skill/scripts/typst_compiler.py . --all --entry main-original.typ
```

The compiler writes to `output/`; copy the generated artifacts into the
corresponding option folder after each build.

## Attribution note

The supplied draft PDF does not include original credits for its embedded
figures. The reframed edition discloses that limitation rather than inventing
attributions. Add the original image citations before formal/public distribution.
