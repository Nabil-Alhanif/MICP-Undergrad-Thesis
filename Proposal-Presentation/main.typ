#import "@preview/touying:0.8.0": *
#import "@preview/chemformula:0.1.3": ch
#import "template.typ": *

#show: ubc-research-theme.with(
    aspect-ratio: "16-9",
    config-common(breakable: false),
    config-info(
        title: [Biocementation: Study of Low-Cost Medium Design and Method of MICP Application for Mine Tailing Solidification],
        author: [Muhamad Nabil Alhanif],
        date: [December 3rd, 2026],
    ),
)

#set text(font: "Arial")
#title-slide(supervisor: [Dr. Susan Baldwin], course: [CHBE 495])

= Background
== Mine Tailing - Introduction

#cols(columns: (2.5fr, 2fr), gutter: 1.1em)[
    #align(horizon)[
        #figure-panel(
            caption: [Conventional Tailing Facility in the Andes @cacciuttoloSocioEnvironmentalRisksLinked2023],
        )[
            #image("assets/Tailing Pond - Cacciuttolo et al.png")
        ]
    ]
][

    Waste materials from mining @edrakiDesigningMineTailings2014@cacciuttoloSocioEnvironmentalRisksLinked2023:
    - Fine grained rocks
    - Soil
    - Silts
    - Clay

    #highlight-block(
        "8.85 Billion Tonnes",
        [Total tailing produced in 2016 @bakerCHAPTERIIMINE],
    )

    #highlight-block(
        [Tailing from copper mining],
        [
            - 95-99% of all processed ore @edrakiDesigningMineTailings2014
            - *50%* of global tailing production @bakerCHAPTERIIMINE
        ],
    )

]

== Mine Tailing - Management Practices
#highlight-block(
    [Tailing Pond @shengoReviewPracticesManagements2021],
    [
        - Slurry stored in dams
        - Particles retained through settling
        - Water recovered for process reuse or release to environment
    ],
)
*Alternatively*
#cols(columns: (1fr, 1fr), gutter: 1.1em)[

    #highlight-block(
        [Mine Backfill @shengoReviewPracticesManagements2021],
        [
            - Deslimed, mixed with cement
            - Transported underground as support for mine structures
        ],
        accent: palette.accent-green,
        fill: palette.pale-green,
    )
][
    #highlight-block(
        [Thickened Paste @shengoReviewPracticesManagements2021@martinezReutilizationRecyclingReprocessing],
        [
            - De-watered
            - Thickened into paste
            - Spreaded and stacked
        ],
        accent: palette.accent-orange,
        fill: palette.pale-orange,
    )
]

*However....*

== Mine Tailing - Failures
#cols(lazy-layout: true)[
    #block()[
        #figure-panel(
            caption: [Tailing dam breach; Brumadhino, Brazil 2019 @martinezReutilizationRecyclingReprocessing],
        )[
            #image("assets/Brumadhino - Martinez.png")
        ]
        #lazy-v(1fr)
    ]
][
    #block()[
        #figure-panel(
            caption: [Wind erosion on dried mine tailing site @valenzuelatDustSuppressantTreatments2014],
        )[
            #image("assets/Tailing Wind Erosion - Valenzuela et al.png")
        ]
        #lazy-v(1fr)
    ]
]


#block(
    width: 100%,
    fill: palette.card,
    stroke: (left: 4pt + palette.primary, rest: 0.5pt + palette.border),
    inset: (x: 1em, y: 0.85em),
)[
    #text(
        size: 18pt,
        fill: palette.primary,
        [#alternatives[*What can we do?*][What can we do?] #pause *Soil Solidification!*], // Rephrase this
    )
]

== Biocementation

#block(
    width: 100%,
    fill: palette.card,
    stroke: (left: 4pt + palette.primary, rest: 0.5pt + palette.border),
    inset: (x: 1em, y: 0.85em),
)[
    #text(
        size: 18pt,
        fill: palette.primary,
        [*Formation* and *Deposition* of calcium carbonate (#ch("CaCO3")) on a surface @BiomineralizationSustainableConstruction2015
            - Transforms sandy particulates to coarser aggregates @BioMediatedGroundImprovement@imranDurabilityImprovementBiocemented2022
        ],
    )
]

#highlight-block(
    [Microbially Induced Calcite Precipitation (MICP)],
    [
        - Catalysed by *urease* or *carbonic anhydrase* enzymes
        - Requires *ureolytic bacteria*
        - Precipitations occurs due to hydrolysis of urea
    ],
    fill: palette.pale-green,
    accent: palette.accent-green,
)

#v(1em)
#align(center)[
    #block(
        width: auto,
        fill: palette.pale-orange,
        stroke: (4pt + palette.accent-orange),
        inset: (x: 1em, y: 0.85em),
    )[
        #text(
            size: 24pt,
            [*_Sporosarcina pasteurii_*],
        )
    ]
]

== MICP - Mechanism @dejongBiomediatedSoilImprovement2010
#figure(
    block(width: 100%, fill: palette.card)[
        #set std.align(center)
        #alternatives[
            #image("assets/BioRender/MICP-Mechanism/2 - P1.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/3 - P2.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/4 - P2-2.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/5 - P3.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/6 - P4.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/7 - P5.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/8 - P6.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/9 - P7.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/10 - P8.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/11 - P9.png"),
        ][
            #image("assets/BioRender/MICP-Mechanism/12 - Final.png"),
        ]

        #only("11")[
            #place(bottom + center)[
                #block(
                    width: auto,
                    fill: palette.pale-orange,
                    stroke: (4pt + palette.accent-orange),
                    inset: (x: 1em, y: 0.85em),
                )[
                    #text(
                        [Overall Reaction: *#ch("CO(NH2)2 + 2H2O + Ca2+ -> CaCO3 + 2NH4+ + 2OH-")*],
                    )
                ]
            ]
        ]
    ],
    caption: none,
)


== MICP - Factors

== MICP - Bacterial Type

== MICP - Cementation Condition

== MICP - pH

== MICP - pH

== MICP - Temperature

== MICP - Medium Design

== MICP - Application Method

== MICP - Application Method

= Objectives

== Objectives

= Methodology

== Cell Morphology

== Growth Characteristics

== Cementation Solution

== Application

== Cement Analysis

= Preliminary Work

== Observed Cell Growth

== Urease Activity

== Calcite Precipitation

= Planned Activities

== Timeline

= Summaries

== Summary

== Implementation

= Bibliography
== Bibliography
#show: touying-set-config.with(config-common(breakable: true))
#bibliography("references.bib", title: none, style: "vancouver")
