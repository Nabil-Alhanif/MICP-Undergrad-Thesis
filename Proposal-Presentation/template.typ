// UBC Research — a thesis-starter-inspired Touying theme.
#import "@preview/touying:0.8.0": *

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
    accent-green: rgb("#2E6B4F"),
    pale-green: rgb("EAF2ED"),
    accent-orange: rgb("#B45309"),
    pale-orange: rgb("#FFF1E6"),
    accent-plum: rgb("6F4E7C"),
    pale-plum: rgb("F1ECF4"),
)

// A recurring fine rule translates the thesis starter's chapter dividers
// into a presentation-scale navigation cue.
#let _accent-rule(width: 52pt, color: palette.accent) = {
    block(width: width, height: 2pt, fill: color)
}

// Circle outline: position (dx, dy) is the circle's top-left corner
#let marker-circle(dx: 0pt, dy: 0pt, d: 1.2cm, stroke: 2pt) = place(
    top + left,
    dx: dx,
    dy: dy,
    circle(width: d, stroke: stroke + red, fill: none),
)

// Arrow: (dx, dy) is where the TAIL sits; angle rotates it around the tail.
// angle 0deg points right, 90deg points down, -90deg points up.
#let marker-arrow(
    dx: 0pt,
    dy: 0pt,
    angle: 0deg,
    len: 1.8cm,
    stroke: 2.5pt,
    head-len: 0.4cm,
    head-w: 0.4cm,
) = place(
    top + left,
    dx: dx,
    dy: dy,
    rotate(angle, origin: left + horizon, box(width: len, height: head-w, {
        // shaft: ends slightly inside the head so there is no gap or poke-through
        place(left + horizon, line(length: len - head-len + 1pt, stroke: (
            paint: red,
            thickness: stroke,
            cap: "butt",
        )))
        // head: all coordinates positive, tip at the right edge, centered vertically
        place(right + horizon, polygon(
            fill: red,
            stroke: none,
            (0pt, 0pt),
            (head-len, head-w / 2),
            (0pt, head-w),
        ))
    })),
)

// Cover: a strong thesis-style rail, generous title area, and the local UBC mark.
#let title-slide(
    supervisor: none,
    course: none,
    title-size: 34pt,
) = touying-slide-wrapper(self => {
    let info = self.info
    self = utils.merge-dicts(
        self,
        config-page(header: none, footer: none, margin: 0pt),
    )
    let body = {
        place(top + left, block(
            width: 15pt,
            height: 100%,
            fill: palette.primary,
        ))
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
                text(size: 0.9em, weight: "semibold", fill: palette.primary)[
                    #info.institution
                ]
            }

            v(1fr)
            block(width: 34pt, height: 3pt, fill: palette.accent)
            v(0.9em)
            text(
                size: title-size,
                weight: "bold",
                fill: palette.primary,
            )[#info.title]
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
                    stack(
                        spacing: 0.25em,
                        text(
                            size: 0.9em,
                            weight: "semibold",
                            fill: palette.text-light,
                        )[Presented by:],
                        text(
                            size: 0.9em,
                            weight: "semibold",
                            fill: palette.text-dark,
                            info.author,
                        ),
                    )
                } else { [] },
                if supervisor != none {
                    stack(
                        spacing: 0.25em,
                        text(
                            size: 0.9em,
                            weight: "semibold",
                            fill: palette.text-light,
                        )[Supervisor:],
                        text(size: 0.9em, fill: palette.text-dark, supervisor),
                    )
                } else { [] },
            )
            v(0.65em)
            grid(
                columns: (1fr, 1fr),
                column-gutter: 1.5em,
                if course != none {
                    stack(
                        spacing: 0.25em,
                        text(
                            size: 0.9em,
                            weight: "semibold",
                            fill: palette.text-light,
                        )[Course:],
                        text(size: 0.9em, fill: palette.text-dark, course),
                    )
                } else { [] },
                if info.date != none {
                    stack(
                        spacing: 0.25em,
                        text(
                            size: 0.9em,
                            weight: "semibold",
                            fill: palette.text-light,
                        )[Date:],
                        text(size: 0.9em, fill: palette.text-dark, info.date),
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
        place(top + left, block(
            width: 15pt,
            height: 100%,
            fill: palette.primary,
        ))

        place(
            right + bottom,
            dx: -2.2em,
            dy: -1.6em,
            image("assets/ubc-logo.svg", height: 260pt),
        )

        pad(
            left: 2.6cm,
            right: 2.6cm,
            top: 3cm,
            bottom: 3.5cm,
            {
                set std.align(left)
                //v(3.5cm)

                line(length: 100%, stroke: (
                    paint: palette.primary,
                    thickness: 2pt,
                    cap: "round",
                ))

                // Chapter number and title on one line
                grid(
                    columns: (auto, 1fr),
                    column-gutter: 1.2cm,
                    align: (right + horizon, left + horizon),
                    text(
                        size: 64pt,
                        weight: "bold",
                        fill: palette.primary,
                    )[#utils.display-current-heading-number(
                        level: 1,
                        numbering: "01",
                    )],
                    text(
                        size: 34pt,
                        weight: "semibold",
                        fill: palette.primary,
                    )[#utils.display-current-heading(
                        level: 1,
                        numbered: false,
                    )],
                )

                line(length: 100%, stroke: (
                    paint: palette.primary,
                    thickness: 2pt,
                    cap: "round",
                ))
            },
        )
    }
    touying-slide(self: self, main-body)
})

#let slide(title: auto, align: top, ..args) = touying-slide-wrapper(self => {
    if title != auto {
        self.store.title = title
    }
    if align != auto {
        self.store.align = align
    }

    let header(self) = {
        set std.align(top)
        show: components.cell.with(inset: (x: 2em, top: 1em, bottom: 0.4em))
        stack(
            spacing: .8em,
            {
                set text(
                    size: 28pt,
                    weight: "semibold",
                    fill: palette.primary,
                )
                if self.store.title != none {
                    utils.call-or-display(self, self.store.title)
                } else {
                    utils.display-current-heading(level: 2)
                }
            },
            line(length: 100%, stroke: (
                paint: palette.primary,
                thickness: 2pt,
                cap: "round",
            )),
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

#let figure-panel(caption: none, source: none, body) = {
    let visual = block(
        width: 100%,
        fill: palette.card,
        stroke: 0.5pt + palette.border,
        inset: 0.45em,
    )[
        #set std.align(center)
        #body
    ]

    show figure.caption: set text(size: 14pt)

    stack(
        spacing: 0.45em,
        if caption != none {
            figure(visual, caption: caption, supplement: [Figure])
        } else {
            visual
        },
        if source != none {
            text(size: 14pt, fill: palette.text-light, source)
        } else {
            []
        },
    )
}

#let highlight-block(
    title,
    body,
    accent: palette.primary,
    fill: palette.card,
) = {
    block(
        width: 100%,
        fill: fill,
        stroke: (left: 4pt + accent, rest: 0.5pt + palette.border),
        inset: (x: 1em, y: 0.85em),
    )[
        #if title != none {
            stack(
                spacing: .8em,
                text(
                    size: 20pt,
                    weight: "bold",
                    fill: accent.darken(30%),
                    title,
                ),
                text(size: 18pt, fill: palette.text-dark, body),
            )
        } else {
            text(size: 18pt, fill: palette.text-dark, body)
        }
    ]
}


#let ubc-research-theme(
    aspect-ratio: "16-9",
    align: horizon,
    footer: none,
    ..args,
    body,
) = {
    set text(size: 18pt, fill: palette.text-body)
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

