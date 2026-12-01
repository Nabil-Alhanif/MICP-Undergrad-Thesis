// UBC Research — a thesis-starter-inspired Touying theme.
#import "@preview/touying:0.7.4": *

#let palette = (
  primary: rgb("#12346c"),
  dark: rgb("#0b2147"),
  accent: rgb("#c28a2c"),
  bg: rgb("#ffffff"),
  card: rgb("#f2f5f8"),
  text-dark: rgb("#202b38"),
  text-body: rgb("#2b3542"),
  text-light: rgb("#627286"),
  border: rgb("#d8e0e8"),
)

// A recurring fine rule translates the thesis starter's chapter dividers
// into a presentation-scale navigation cue.
#let _accent-rule(width: 52pt, color: palette.accent) = {
  block(width: width, height: 2pt, fill: color)
}

#let slide(title: auto, align: auto, ..args) = touying-slide-wrapper(self => {
  if title != auto {
    self.store.title = title
  }
  if align != auto {
    self.store.align = align
  }

  let header(self) = {
    set std.align(top)
    show: components.cell.with(inset: (x: 2em, top: 0.7em, bottom: 0.4em))
    stack(
      spacing: .8em,
      {
        set text(size: 0.68em, weight: "semibold", fill: palette.text-light)
        utils.display-current-heading(level: 1, numbered: false)
      },
      {
        set text(size: 1.32em, weight: "semibold", fill: palette.primary)
        if self.store.title != none {
          utils.call-or-display(self, self.store.title)
        } else {
          utils.display-current-heading(level: 2)
        }
      },
      line(length: 100%, stroke: 0.65pt + palette.border),
    )
  }

  let footer(self) = {
    set std.align(bottom)
    show: components.cell.with(inset: (x: 2em, y: 0.3em))
    set text(size: 0.68em, fill: palette.text-light)
    grid(
      columns: (1fr, auto, 1fr),
      if self.store.footer != none {
        utils.call-or-display(self, self.store.footer)
      } else { [] },
      block(width: 22pt, height: 1.5pt, fill: palette.accent),
      {
        set std.align(right)
        context text(size: 0.9em, fill: palette.text-light)[
          #utils.slide-counter.display() / #utils.last-slide-number
        ]
      },
    )
  }

  let setting(body) = {
    show: std.align.with(self.store.align)
    body
  }

  self = utils.merge-dicts(
    self,
    config-page(header: header, footer: footer),
  )
  touying-slide(self: self, setting: setting, ..args)
})

// Cover: a strong thesis-style rail, generous title area, and the local UBC mark.
#let title-slide(supervisor: none, course: none, title-size: 2.2em) = touying-slide-wrapper(self => {
  let info = self.info
  self = utils.merge-dicts(
    self,
    config-page(header: none, footer: none, margin: 0pt),
  )
  let body = {
    place(top + left, block(width: 15pt, height: 100%, fill: palette.primary))
    place(
      bottom + right,
      dx: -2.2em,
      dy: -1.6em,
      image("assets/ubc-logo.svg", width: 150pt),
    )
    pad(left: 4.3em, right: 4em, top: 2.5em, bottom: 2.4em, {
      set std.align(left)
      set text(fill: palette.text-body)
      if info.institution != none {
        text(size: 0.72em, weight: "semibold", fill: palette.primary)[
          #info.institution
        ]
      }

      v(1fr)
      block(width: 34pt, height: 3pt, fill: palette.accent)
      v(0.9em)
      text(size: title-size, weight: "bold", fill: palette.primary)[#info.title]
      if info.subtitle != none {
        v(0.7em)
        text(size: 1.05em, fill: palette.text-light)[#info.subtitle]
      }

      v(1fr)
      line(length: 100%, stroke: 0.7pt + palette.border)
      v(0.7em)
      grid(
        columns: (1fr, 1fr),
        column-gutter: 1.5em,
        if info.author != none {
          stack(spacing: 0.25em,
            text(size: 0.68em, weight: "semibold", fill: palette.text-light)[Presented by:],
            text(size: 0.88em, weight: "semibold", fill: palette.text-dark, info.author),
          )
        } else { [] },
        if supervisor != none {
          stack(spacing: 0.25em,
            text(size: 0.68em, weight: "semibold", fill: palette.text-light)[Supervisor:],
            text(size: 0.88em, fill: palette.text-dark, supervisor),
          )
        } else { [] },
      )
      v(0.65em)
      grid(
        columns: (1fr, 1fr),
        column-gutter: 1.5em,
        if course != none {
          stack(spacing: 0.25em,
            text(size: 0.68em, weight: "semibold", fill: palette.text-light)[Course:],
            text(size: 0.82em, fill: palette.text-dark, course),
          )
        } else { [] },
        if info.date != none {
          stack(spacing: 0.25em,
            text(size: 0.68em, weight: "semibold", fill: palette.text-light)[Date:],
            text(size: 0.82em, fill: palette.text-dark, info.date),
          )
        } else { [] },
      )
    })
  }
  touying-slide(self: self, body)
})

// Chapter-style divider, automatically used for each level-one heading.
#let new-section-slide(self: none, body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config-page(header: none, footer: none, margin: 0pt),
  )
  let main-body = {
    place(top + left, block(width: 15pt, height: 100%, fill: palette.primary))
    place(left + horizon, dx: 2.2em, {
      context text(
        size: 9em,
        weight: "bold",
        fill: palette.primary.transparentize(91%),
      )[
        #utils.display-current-heading-number(level: 1, numbering: "01")
      ]
    })
    pad(left: 5em, right: 3.5em, top: 3em, bottom: 2.4em, {
      set std.align(left)
      v(1fr)
      text(size: 0.72em, weight: "semibold", fill: palette.accent)[
        RESEARCH PROPOSAL
      ]
      v(0.7em)
      text(size: 2.15em, weight: "semibold", fill: palette.primary)[
        #utils.display-current-heading(level: 1, numbered: false)
      ]
      v(0.9em)
      _accent-rule(width: 62pt)
      v(1fr)
    })
  }
  touying-slide(self: self, main-body)
})

#let focus-slide(body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config-page(fill: palette.dark, margin: 2.5em, header: none, footer: none),
  )
  let main-body = {
    place(top + left, block(width: 15pt, height: 100%, fill: palette.accent))
    std.align(horizon + center,
      block(width: 82%, inset: (x: 0.5em, y: 0.7em))[
        #set std.align(center)
        #set text(size: 1.7em, weight: "semibold", fill: palette.bg)
        #body
      ],
    )
  }
  touying-slide(self: self, main-body)
})

// Academic close; keep the contribution/Q&A prompt visible during discussion.
#let ending-slide(body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config-page(header: none, footer: none, margin: 0pt),
  )
  let main-body = {
    place(top + left, block(width: 15pt, height: 100%, fill: palette.primary))
    place(bottom + right, dx: -2.2em, dy: -1.6em,
      image("assets/ubc-logo.svg", width: 138pt))
    pad(left: 4.3em, right: 4em, top: 2.5em, bottom: 2.4em, {
      set std.align(left)
      v(1fr)
      text(size: 0.72em, weight: "semibold", fill: palette.accent)[
        TAKEAWAY
      ]
      v(0.7em)
      text(size: 1.6em, weight: "semibold", fill: palette.primary)[#body]
      v(0.9em)
      _accent-rule(width: 62pt)
      v(1fr)
      line(length: 100%, stroke: 0.7pt + palette.border)
      v(0.7em)
      text(size: 0.8em, fill: palette.text-light)[
        Muhamad Nabil Alhanif · CHBE 495 · Discussion
      ]
    })
  }
  touying-slide(self: self, main-body)
})

// Reusable evidence components.
#let stat-block(value, label, detail: none, accent: palette.primary) = {
  block(width: 100%, fill: palette.card, inset: (x: 0.9em, y: 0.75em))[
    #stack(spacing: .8em,
      text(size: 1.55em, weight: "bold", fill: accent, value),
      text(size: 0.76em, fill: palette.text-light, label),
      if detail != none { text(size: 0.9em, fill: palette.text-body, detail) } else { [] },
      block(width: 22pt, height: 2pt, fill: palette.accent),
    )
  ]
}

#let tailings-metric(value, label) = stat-block(value, label)

#let research-callout(title, body, accent: palette.primary) = {
  block(
    width: 100%,
    fill: palette.card,
    stroke: (left: 3pt + accent, rest: 0.5pt + palette.border),
    inset: (x: 0.9em, y: 0.75em),
  )[
    #stack(spacing: .8em,
      text(size: 0.86em, weight: "semibold", fill: accent, title),
      text(size: 0.82em, fill: palette.text-body, body),
      lazy-v(1fr),
    )
  ]
}

#let highlight-block(title, body, accent: palette.primary) = {
  block(
    width: 100%,
    fill: palette.card,
    stroke: (left: 4pt + accent, rest: 0.5pt + palette.border),
    inset: (x: 1em, y: 0.85em),
  )[
    #stack(spacing: .8em,
      text(size: 0.9em, weight: "semibold", fill: accent, title),
      text(size: 0.95em, fill: palette.text-dark, body),
    )
  ]
}

#let result-block(title, body) = {
  highlight-block(title, body, accent: palette.accent)
}

#let quote-block(attribution: none, source: none, body) = {
  block(
    width: 100%,
    fill: palette.card,
    stroke: (left: 4pt + palette.accent, rest: 0.5pt + palette.border),
    inset: (x: 1.1em, y: 0.9em),
  )[
    #stack(spacing: .8em,
      {
        set text(size: 1.1em, style: "italic", fill: palette.text-dark)
        body
      },
      if attribution != none {
        text(size: 0.9em, weight: "semibold", fill: palette.primary, attribution)
      } else { [] },
      if source != none {
        text(size: 0.9em, fill: palette.text-light, source)
      } else { [] },
    )
  ]
}

#let figure-panel(caption: none, source: none, body) = {
  stack(spacing: 0.45em,
    block(
      width: 100%,
      fill: palette.card,
      stroke: 0.5pt + palette.border,
      inset: 0.45em,
    )[
      #set std.align(center)
      #body
    ],
    if caption != none {
      text(size: 0.9em, weight: "semibold", fill: palette.text-dark, caption)
    } else { [] },
    if source != none {
      text(size: 0.9em, fill: palette.text-light, source)
    } else { [] },
  )
}

#let comparison-panel(left-title, left-body, right-title, right-body) = {
  cols(columns: (1fr, 1fr), gutter: 0.8em,
    highlight-block(left-title, left-body),
    result-block(right-title, right-body),
  )
}

#let evidence-caption(source) = {
  block(width: 100%, inset: (x: 0.1em, y: 0.25em))[
    #text(size: 0.7em, fill: palette.text-light)[#source]
  ]
}

#let protocol-step(number, title, body) = {
  block(
    width: 100%,
    fill: palette.bg,
    stroke: (top: 2pt + palette.primary, rest: 0.5pt + palette.border),
    inset: (x: 0.8em, y: 0.65em),
  )[
    #stack(spacing: .8em,
      grid(columns: (auto, 1fr), column-gutter: 0.55em,
        text(size: 0.75em, weight: "bold", fill: palette.accent)[#number],
        text(size: 0.85em, weight: "semibold", fill: palette.primary, title),
      ),
      text(size: 0.76em, fill: palette.text-body, body),
      lazy-v(1fr),
    )
  ]
}

#let comparison-table(
  headers,
  rows,
  columns: auto,
  align: center + horizon,
) = {
  let column-spec = if columns == auto { headers.len() * (1fr,) } else { columns }
  table(
    columns: column-spec,
    fill: (_, row) => if row == 0 { palette.primary }
      else if calc.odd(row) { palette.bg } else { palette.card },
    stroke: 0.5pt + palette.border,
    inset: (x: 0.65em, y: 0.38em),
    align: align,
    table.header(..headers.map(h => text(size: 0.82em, weight: "semibold", fill: palette.bg, h))),
    ..rows.flatten().map(cell => text(size: 0.8em, fill: palette.text-body, cell)),
  )
}

#let ubc-research-theme(
  aspect-ratio: "16-9",
  align: horizon,
  footer: none,
  ..args,
  body,
) = {
  set text(size: 20pt, fill: palette.text-body)
  set heading(numbering: (..args) => none)

  show: touying-slides.with(
    config-page(
      ..utils.page-args-from-aspect-ratio(aspect-ratio),
      fill: palette.bg,
      margin: (top: 4.2em, bottom: 1.7em, x: 2em),
    ),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: new-section-slide,
    ),
    config-methods(alert: utils.alert-with-primary-color),
    config-colors(
      primary: palette.primary,
      neutral-lightest: palette.bg,
      neutral-darkest: palette.text-dark,
    ),
    config-store(
      title: none,
      align: align,
      footer: footer,
    ),
    ..args,
  )
  body
}
