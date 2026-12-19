#import "../template/globals.typ": *
#import "@preview/metalogo:1.2.0": LaTeX


#chapter-summary[
]

= Conclusions

== Summaries
Mine tailings will continue to be produced as long as mining operations continues. Currently, the majority of mines uses tailing or settling ponds for tailings management. Such ponds could be at risk of dam failures and often goes into disrepair after mine closure. Other methodologies includes mine backfilling and thickening method, but are still at risk of pollution release due to dust generation. One potential solution to this issue is soil solidification.

Biocementation is an example of soil solidifacation, using microbial cellular activities to precipitate calcium carbonate, clumping fine, sandy particulates into coarser, rock-like aggregates. Microbially induced calcite precipitation (MICP) applies biocementation via urealytic bacteria through urea hydrolysis. The model organism for MICP is _S. pasteurii_, although many other urealytic bacteria exists.

Although MICP has previously been used in field tests, large scale field application is still limited. This is due to many factors, including costs of the technology, complexity of application method, and difficulty in ensuring uniform precipitation.

This thesis investigates the use of low-cost industrial media, namely molasses and hay leachate, that are readily available in British Columbia compared to lab-grade LB media. Optimum cementation condition is also assessed through central composite design. Finally, surface percolation with fibres pre-mixing will be tested as an alternative application method.

Preliminary experimentation successfully grew environmental mine-site bacteria and induced calcite precipitation in test tubes, indicating their potential uses for MICP. Further, surface percolation and fibres pre-mixing are selected for application due to their similarities with several unit operations of mine tailing management, namely mixers and sprinklers.

#pagebreak()
#set page(flipped: true, header: context {
    show linebreak: none
    if calc.odd(here().page()) {
        align(right, emph(hydra(2, skip-starting: false)))
    } else {
        align(left, emph(hydra(1, skip-starting: false)))
    }
})
== Timeline & Milestones

#align(center)[
    #block(width: 26cm)[
        #set text(size: 14pt)

        #timeliney.timeline(
            spacing: 4pt,
            heading-spacing: 5pt,
            show-grid: "x",
            line-style: (stroke: 3pt + palette.primary),
            cell-line-style: (stroke: 0.5pt + palette.border),
            {
                import timeliney: *

                // One chart unit per month: Dec 2026 through Apr 2027.
                headerline(group(
                    ([*Dec 2026*], 1),
                    ([*Jan 2027*], 1),
                    ([*Feb 2027*], 1),
                    ([*Mar 2027*], 1),
                    ([*Apr 2027*], 1),
                ))

                taskgroup(
                    title: [*Thesis Writing*],
                    content: text(8pt, white)[*Proposal and writing*],
                    style: (stroke: 8pt + palette.primary),
                    {
                        task(
                            "Proposal",
                            (0, 0.5),
                            style: (stroke: 3pt + palette.primary),
                        )
                        task(
                            "Final report writing",
                            (3, 4.5),
                            style: (stroke: 3pt + palette.accent-green),
                        )
                    },
                )

                taskgroup(
                    title: [*Media & Cementation Formulation*],
                    style: (stroke: 8pt + palette.accent-green),
                    {
                        task(
                            "Obtain medium compositions",
                            (0, 0.65),
                            style: (stroke: 3pt + palette.accent-green),
                        )
                        task(
                            "Passage bacteria",
                            (0.42, 1),
                            style: (stroke: 3pt + palette.accent-green),
                        )
                        task(
                            "Bacterial staining",
                            (0.42, 1),
                            style: (stroke: 3pt + palette.accent-green),
                        )
                        task(
                            "Growth characteristics",
                            (0.5, 1.5),
                            style: (stroke: 3pt + palette.accent-green),
                        )
                    },
                )

                taskgroup(
                    title: [*Cementation Solution*],
                    style: (stroke: 8pt + palette.accent-orange),
                    {
                        task(
                            "Troubleshoot cementation",
                            (0.5, 1),
                            style: (stroke: 3pt + palette.accent-orange),
                        )
                        task(
                            "CCD on cementation solution",
                            (1, 2),
                            style: (stroke: 3pt + palette.accent-orange),
                        )
                    },
                )

                taskgroup(
                    title: [*Application Method Analysis*],
                    style: (stroke: 8pt + palette.accent-plum),
                    {
                        task(
                            "Cement making",
                            (2, 3),
                            style: (stroke: 3pt + palette.accent-plum),
                        )
                        task(
                            "Cement analysis",
                            (3, 3.5),
                            style: (stroke: 3pt + palette.accent-plum),
                        )
                        task(
                            "Data analysis",
                            (3.5, 4),
                            style: (stroke: 3pt + palette.accent-plum),
                        )
                    },
                )

                milestone(
                    [*Proposal presentation* — Dec 3],
                    at: 0.065,
                    style: (stroke: (dash: "dashed")),
                )

                // Approximate marker for the second week of April; exact day TBD.
                milestone(
                    [*Thesis presentation* — 2nd week of April],
                    at: 4.23,
                    style: (stroke: (dash: "dashed")),
                )
            },
        )
    ]
]


#set page(flipped: false)
