#import "@preview/touying:0.8.0": *
#import "@preview/chemformula:0.1.3": ch
#import "@preview/lilaq:0.6.0" as lq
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
    /*
     * Waste stored as a slurry
     */
    // Focus on the main points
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

- Bacterial Type & Number
    - S. pasteurii is most commonly used
- Cementation Condition
    - Reaction requires urea and Ca2+ ions. Different concentration gives different results
- pH
    - Mine tailing ranges from acidic to slighly basic pH, while S. pasteurii grows best in alkaline pH (~9).
    - Different media has different pH
- Temperature
    - Temperature affects bacterial growth rate and urease activity

== MICP - Bacterial Type
- Requires urease enzyme
    - Ureolytic bacteria (urease-producing) are most commonly used
- S. pasteurii as model organism
    - However, local bacteria is preferred:
    - Better fit to local subsurface environment
    - Easier permit application

== MICP - Cementation Condition
- Reaction: NH2-CO-NH2+3H2O+Ca2+->2NH4+ + CaCO3+ H2O
- Requires urea and Ca2+
- Sometimes includes nutritional media and pH buffer
- Commonly used: 0.1 - 1 M of both urea & Ca2+
    - Reaction is equimolar, in practice one is sometimes higher than the other
    - No consensus on which one should have higher concentration
- Particle distribution is more uniform at lower concentration level

== MICP - pH
- Mine tailings ranges from pH 4 – 8
- Optimum urease pH 8.5
- S. pasteurii grows best at pH 9
- Urealysis release OH- ions, increasing pH
    - Buffer required to maintain pH
- Bacteria growth slowed at pH > 11
- Bacteria tends to self-correct pH to their preferred condition

== MICP - pH

== MICP - Temperature
- Increasing temperature increases urease activity
    - Optimally between 20 – 37 C
    - Activity drops drastically above 60 C, declines above 35 C
- Temperature affect bacterial growth, and must be studied for each bacteria of interests
- Mine tailings in Canada are mostly in cold climates

== MICP - Medium Design
#cols(lazy-layout: true)[
    #table(
        columns: (1.8fr, 0.8fr, 0.6fr),
        table.header([*Name*], [*Cost*], [*Source*]),

        [Nutrient broth (NB)],
        [USD 1.59],
        [ @omoregieLowcostCultivationSporosarcina2019],

        [Laboratory yeast extract (LG-YE)],
        [USD 3.56],
        [@omoregieLowcostCultivationSporosarcina2019],

        [Tryptic soy broth (TSB)],
        [USD 3.68],
        [@omoregieLowcostCultivationSporosarcina2019],

        [Luria broth],
        [USD 4.09],
        [@omoregieLowcostCultivationSporosarcina2019],
    )
][
    #table(
        columns: (1.8fr, 0.8fr, 0.6fr),
        table.header([*Name / reported formulation*], [*Cost*], [*Source*]),

        [Food-grade yeast extract (FG-YE), 15 g/L],
        [USD 0.27],
        [@omoregieLowcostCultivationSporosarcina2019],

        [Lactose mother liquor (LML) medium: 10% LML],
        [],
        [@achalLactoseMotherLiquor2009],

        [Molasses-based medium: 2% molasses],
        [],
        [@zhaoComparativeStudyDustsuppression2026],

        [Corn steep liquor (CSL)],
        [],
        [@BiomineralizationSustainableConstruction2015],
    )
]

Challenges:
- Quantity available
- Distance from mining site

== MICP - Application Method
#cols(lazy-layout: true)[
    #figure-panel(
        caption: [Schematics of injection method @harkesFixationDistributionBacterial2010],
    )[
        #image("assets/Injection Method - Harkes et al.jpg", height: 300pt)
    ]
][
    - Injection Method:
        - Bacterial culture & cementation solution injected through the column
        - Excess solution flushed out at regular pace
        - Water cover throughout curing period
    - Surface Percolation Method:
        - Spraying or trickling bacterial suspension and cementation solution
        - Does not require heavy machinery
        - Limited treatment due to low soil infiltration rate
    - Premixing Method:
        - Bacteria premixed with soil until homogeneity is achieved
        - May cause disturbance to local soil
]

== MICP - Application Method

= Objectives

== Objectives
1. Analyse growth characteristic of different MICP-capable bacterias in different media composition
2. Design a cementation solution that will produce good amount of MICP at a reasonable time
3. Design a scalable application method for mine tailing cementation

= Methodology

== Cell Morphology
Samples:
- _S. pasteurii_ as model organism
- Two environmental sample from Highland Valley Copper Mine

Cell morphotyping with gram staining

== Growth Characteristics
#cols(lazy-layout: true)[
    - Tested on 5 different media:
        - LB broth (control)
        - Bakery yeast extract
        - Molasses
        - Corn syrup liquor
        - Hay fermentate

    - Additional Compounds:
        - Urea
        - Nickel & trace elements (as cofactor)
        - Nutrient broth
        - Buffer/salts
][
    - Growth Rate Monitoring:
        - OD600 in Microplate Reader

    - Urease Activity:
        - Conductivity Reading
]

== Growth Monitoring
#cols(columns: (2fr, 1fr))[
][
    - 96 well microplate for large-scale growth rate screening
        - Requires small volume of media
        - Automated reading

    - To collect 5 most promising media formulation for flask scale growth and urease activity
]

== Cementation Solution
#cols(lazy-layout: true)[
    - Vary:
        - Urea level (0.25 - 0.75 M)
        - Ca2+ level (0.25 - 0.75 M)
    - pH stabiliser (with or without)
    - Done with central composite design to find optimum cementation solution
][
    Measurement:
    - Solution incubated for 1 week with shaking
    - Filtered through microfilter
    - Use acid-wash method to measure CaCO3 precipitation
]

== Application
Control: injection method

Tested: fibres pre-mixing + surface percolation method

Fibres:
- Increase concrete tensile strength
- Provide nucleation sites for bacteria & precipitation to start
- Fibres used (for comparison):
    - Natural jute fibre
    - Synthetic fibre

Surface percolation:
- Soil sprayed with culture sample once a week throughout curing period (4 weeks)
- To test the impact of repeated application and self-healing properties of MICP

== Cement Analysis

Casted in regular cylinder (7.5 cm diameter, 15 cm height)

Testing:
- Calcium carbonate content
    - Acid wash method
- Compression strength
- Tensile strength

Will either be tested following concrete or soil testing standard, depending on characteristic after treatment

= Preliminary Work

== Observed Cell Growth


#let xs = (0, 0.5, 1, 1.5, 2, 2.5, 3, 3.5, 4)

#let sp = (0.23, 0.17, 0.17, 0.17, 0.16, 0.16, 0.24, 0.30, 0.52)
#let e1 = (0.17, 0.17, 0.24, 0.42, 0.74, 1.35, 2.30, 3.20, 4.26)
#let e2 = (0.16, 0.16, 0.21, 0.22, 0.27, 0.48, 0.98, 1.95, 3.45)
#let ctrl = (0, 0, 0.02, 0.04, 0.02, 0.02, 0.02, 0.01, 0.02)

#lq.diagram(
    title: [Growth Rate],
    xlabel: [Time (hr)],
    ylabel: [OD600 (AU)],
    //yaxis: lq.yaxis(max: 4.5),

    lq.plot(xs, sp, label: [Sp], color: rgb("#d95319")),
    lq.plot(xs, e1, label: [E1], color: gray),
    lq.plot(xs, e2, label: [E2], color: rgb("#e8b212")),
    lq.plot(xs, ctrl, label: [Control], color: blue),
)

== Urease Activity

#table(
    columns: (1.5fr, 1fr, 1.8fr),
    align: center,
    table.header([*Type*], [*OD600*], [*Urease Activity (mM/min)*]),
    [*S. pasteurii*], [0.52], [0.24],
    [*Environmental sample 1*], [1.35], [1.56],
    [*Environmental sample 2*], [0.98], [0.13],
    [*Control*], [0.02], [0.02],
)

== Calcite Precipitation

#cols(lazy-layout: true)[
    #figure()[
        #image("assets/Prelim-Results/early-precipitate-1.webp")
    ]
][
    #figure()[
        #image("assets/Prelim-Results/early-precipitate-2.webp")
    ]
]

= Planned Activities

== Timeline

= Summaries

== Summary
- Current mine tailing practices leads to dust release and pollution
    - Soil stabilisation can decrease this pollution
- MICP can be used for soil stabilisation, relying on ureolytic bacteria
- Calcite precipitation is affected by bacterial type and cementation conditions, among other things
- Fibres can provide nucleation sites for precipitation, and adds tensile strength
- Direct mixing and surface percolation could be incorporated to current mine tailing setup

== Implementation

= Bibliography
== Bibliography
#show: touying-set-config.with(config-common(breakable: true))
#bibliography("references.bib", title: none, style: "vancouver")
