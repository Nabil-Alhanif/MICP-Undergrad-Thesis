#import "../template/globals.typ": *
#import "@preview/metalogo:1.2.0": LaTeX


#chapter-summary[
]

= Objectives

// Based on the background discussed before, three objectives are set for this project.

== Objective 1: Analyse the growth characteristics of different urealytic bacteria in LB and low-cost industrial media.
Here, the goal is to investigate low-cost industrial media and determined if they can be used to grow urealytic bacteria. I hypothesise that indstrial media can be used to grow urealytic bacteria and achieve similar urease activity to LB media.

== Objective 2: Design a cementation solution that can produce calcite precipitation in culture solution within 7 days of incubation.
For this objective, the goal is to optimise urea and #ch[Ca2+] concenetration for cementation. Seven days is chosen as incubation period in accordance to literature sources.

== Objective 3: Design a scalable application method for mine tailings cementation, utilising surface percolation and fibres pre-mixing method.
For the final objective, I intend to combine the surface percolation and fibres pre-mixing method and compare their result to regular injection method. This is due to the similarity of surface percolation and pre-mixing method with several unit operations currently in used in tailing management.

#pagebreak()
#set page(flipped: true)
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
