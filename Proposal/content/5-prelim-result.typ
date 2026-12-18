#import "../template/globals.typ": *
#import "@preview/metalogo:1.2.0": LaTeX


#chapter-summary[
]

= Preliminary Results
Current work is intended as proof of concepts for the proposed Phase 1 and 2. As such, standard LB media and pure _S. pasteurii_ sample are the main focus.

== Growth Characteristic
Dedicated growth experimentation was done once in November. All three bacteria group were tested with pH 7 LB media. Culture is incubated at 30$degree$C and shaked at 150 RPM for 4 hours. OD600 reading is measured with NanoDrop (ThermoFisher) in a 30 minutes interval and is plotted in @fig:prelim-growth-rate below.

#let xs = (0, 0.5, 1, 1.5, 2, 2.5, 3, 3.5, 4)

#let sp = (0.23, 0.17, 0.17, 0.17, 0.16, 0.16, 0.24, 0.30, 0.52)
#let e1 = (0.17, 0.17, 0.24, 0.42, 0.74, 1.35, 2.30, 3.20, 4.26)
#let e2 = (0.16, 0.16, 0.21, 0.22, 0.27, 0.48, 0.98, 1.95, 3.45)
#let ctrl = (0, 0, 0.02, 0.04, 0.02, 0.02, 0.02, 0.01, 0.02)

#figure(
    lq.diagram(
        //title: [Growth Rate],
        xlabel: [Time (hr)],
        ylabel: [OD600 (AU)],
        width: 100%,
        height: 6cm,
        grid: none,
        legend: (position: top + left),

        lq.plot(
            xs,
            sp,
            label: [_S. pasteurii_],
            color: rgb("#d95319"),
            stroke: 2pt,
            mark-size: 12pt,
        ),
        lq.plot(
            xs,
            e1,
            label: [Environmental Sample 1],
            color: gray,
            stroke: 2pt,
            mark-size: 12pt,
        ),
        lq.plot(
            xs,
            e2,
            label: [Environmental Sample 2],
            color: rgb("#e8b212"),
            stroke: 2pt,
            mark-size: 12pt,
        ),
        lq.plot(
            xs,
            ctrl,
            label: [Control],
            color: blue,
            stroke: 2pt,
            mark-size: 12pt,
        ),
    ),
    caption: [OD600 measurements of culture grown in LB media],
) <fig:prelim-growth-rate>

It is observed that _S. pasteurii_ has a longer lag phase compared to the two environmental sample. I hypothesised that this is due to the medium being at pH 7, lower than the optimum of pH 9 for _S. pasteurii_. To test this hypothesis, a second trial was conducted with LB at pH 7 and 9 with duplicate.
