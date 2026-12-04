#import "@preview/touying:0.8.0": *
#import "@preview/chemformula:0.1.3": ch
#import "@preview/lilaq:0.6.0" as lq
#import "@preview/physica:0.9.5": *
#import "@preview/equate:0.3.2": *
#import "@preview/unify:0.7.1": *

#import "@preview/subpar:0.2.2"
#import "@preview/dashy-todo:0.0.2": *
#import "@preview/embiggen:0.0.1": *
#import "@preview/booktabs:0.0.4": *

#import "@preview/timeliney:0.4.0"

#import "template.typ": *

#show figure.where(kind: image): set text(size: 14pt)
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: image): set figure.caption(
    position: bottom,
)

#show cite: it => super(it)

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
            caption: [Conventional tailing facility in the Andes@cacciuttoloSocioEnvironmentalRisksLinked2023],
        )[
            #image("assets/Tailing Pond - Cacciuttolo et al.png")
        ]
    ]
][

    Waste materials from mining@edrakiDesigningMineTailings2014@cacciuttoloSocioEnvironmentalRisksLinked2023:
    - Fine-grained rocks
    - Soil
    - Silts
    - Clay

    #highlight-block(
        "8.85 Billion Tonnes",
        [Total tailings produced in 2016@bakerCHAPTERIIMINE],
    )

    #highlight-block(
        [Tailings from copper mining],
        [
            - 95-99% of all processed ore@edrakiDesigningMineTailings2014
            - *50%* of global tailing production@bakerCHAPTERIIMINE
        ],
    )

]

== Mine Tailing - Management Practices
#highlight-block(
    /*
     * Waste stored as a slurry
     */
    // Focus on the main points
    [Tailing Pond@shengoReviewPracticesManagements2021],
    [
        - Slurry stored in dams
        - Particles retained through settling
        - Water recovered for process reuse or release to environment
    ],
)
*Alternatively*
/*
 * mine backfill & thickened paste can be done, but rqeuires dewatering and cementation
 */
#cols(columns: (1fr, 1fr), gutter: 1.1em)[

    #highlight-block(
        [Mine Backfill@shengoReviewPracticesManagements2021],
        [
            - Deslimed, mixed with cement
            - Transported underground as support for mine structures
        ],
        accent: palette.accent-green,
        fill: palette.pale-green,
    )
][
    #highlight-block(
        [Thickened Paste@shengoReviewPracticesManagements2021@martinezReutilizationRecyclingReprocessing],
        [
            - Dewatered
            - Thickened into paste
            - Spread and stacked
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
            caption: [Tailing dam breach; Brumadinho, Brazil 2019 @martinezReutilizationRecyclingReprocessing],
        )[
            #image("assets/Brumadhino - Martinez.png")
        ]
        #lazy-v(1fr)
    ]
][
    #block()[
        #figure-panel(
            caption: [Wind erosion on dried mine tailings site@valenzuelatDustSuppressantTreatments2014],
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
        [*Formation* and *Deposition* of calcium carbonate (#ch("CaCO3")) on a surface@BiomineralizationSustainableConstruction2015
            - Transforms sandy particulates to coarser aggregates@BioMediatedGroundImprovement@imranDurabilityImprovementBiocemented2022
        ],
    )
]

#highlight-block(
    [Microbially Induced Calcite Precipitation (MICP)],
    [
        - Catalysed by *urease* /*or *carbonic anhydrase* */ enzymes
        - Requires *ureolytic bacteria*
    ],
    fill: palette.pale-green,
    accent: palette.accent-green,
)

#pause
#v(2em)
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

== MICP - Mechanism@dejongBiomediatedSoilImprovement2010
#figure(
    block(width: 100%, fill: palette.card)[
        #set std.align(center)
        #alternatives[
            #image("assets/BioRender/MICP-Mechanism/2 - P1.png")
        ][
            #image("assets/BioRender/MICP-Mechanism/3 - P2.png")
        ][
            #image("assets/BioRender/MICP-Mechanism/4 - P2-2.png")
        ][
            #image("assets/BioRender/MICP-Mechanism/5 - P3.png")
        ][
            #image("assets/BioRender/MICP-Mechanism/6 - P4.png")
        ][
            #image("assets/BioRender/MICP-Mechanism/7 - P5.png")
        ][
            #image("assets/BioRender/MICP-Mechanism/8 - P6.png")
        ][
            #image("assets/BioRender/MICP-Mechanism/9 - P7.png")
        ][
            #image("assets/BioRender/MICP-Mechanism/10 - P8.png")
        ][
            #image("assets/BioRender/MICP-Mechanism/12 - Final.png")
        ]

        #only("10")[
            #place(bottom + center, dy: -1em)[
                #block(
                    width: auto,
                    fill: palette.pale-orange,
                    stroke: (4pt + palette.accent-orange),
                    inset: (x: 1em, y: 0.85em),
                )[
                    #text(
                        [Overall Reaction: *#ch("CO(NH2)2 + 2H2O + Ca^2+ -> CaCO3 + 2NH4+ + 2OH-")*],
                    )
                ]
            ]
        ]
    ],
    caption: none,
)

== MICP - Factors

#cols(columns: (1fr, 1fr), rows: (1fr, 1fr))[
    #highlight-block(
        [
            Bacterial Type
        ],
        [
            - Ureolytic bacteria
            - _S. pasteurii_ as model organism
        ],
    )
][
    #highlight-block(
        [Cementation Condition],
        [
            - Requires #ch[Ca^2+] and urea
            - Concentration affects precipitation@alqabanyFactorsAffectingEfficiency2011
        ],
        fill: palette.pale-green,
        accent: palette.accent-green,
    )
][
    #highlight-block(
        [pH],
        [
            - Mine tailing ranges acidic to slightly basic@shengoReviewPracticesManagements2021
            - _S. pasteurii_ grows best at pH 9 @okwadhaOptimumConditionsMicrobial2010@lapierreRevealingNutritionalRequirements2020
            - Urease highest activity at pH 8.5 @omoregieLowcostCultivationSporosarcina2019
        ],
        fill: palette.pale-orange,
        accent: palette.accent-orange,
    )
][
    #highlight-block(
        [Temperature],
        [
            - Affects bacterial growth and activity@rajasekarMICPPotentialSustainable2021
            - Optimum urease activity at 25-35$degree$C @omoregieExperimentalOptimisationVarious2017
        ],
        fill: palette.pale-plum,
        accent: palette.accent-plum,
    )
]

== MICP - Bacterial Type
#highlight-block(
    [
        Ureolytic Bacteria@BiomineralizationSustainableConstruction2015
    ],
    [
        Produced urease enzyme for urea hydrolysis
    ],
)
#highlight-block(
    [Organism Selection],
    [
        #v(0.5em)
        *_S. pasteurii_* as model organism

        *Local bacteria* is preferred@dejongBiogeochemicalProcessesGeotechnical2013a:
        - Better fit to local subsurface environment
        - Easier permit application
    ],
    fill: palette.pale-plum,
    accent: palette.accent-plum,
)
== MICP - Cementation Condition

#cols(columns: (1.9fr, 1fr))[
    #align(center)[
        #block(
            width: auto,
            fill: palette.pale-orange,
            stroke: (4pt + palette.accent-orange),
            inset: (x: 1em, y: 0.85em),
        )[
            #text(
                [*#ch("CO(NH2)2 &+ 2H2O + Ca^2+ \\ &-> CaCO3 + 2NH4+ + 2OH-")*],
            )
        ]
    ]
    #highlight-block([Formulation], [
        - Urea and #ch[Ca^2+]
        - May contain culture media + buffer
    ])
    #highlight-block(
        [Concentration],
        [
            - Commonly varied from 0.01 - 1 M
            - May not be equimolar
                - No consensus on which one should be higher
            - Lower concentration $->$ more uniform precipitation@alqabanyFactorsAffectingEfficiency2011
        ],
        fill: palette.pale-green,
        accent: palette.accent-green,
    )
][
    #figure(
        grid(
            rows: 2,
            [
                #box(
                    //width: auto,
                    width: 240pt,
                    inset: 0pt,
                    //overlay: align(left + top)[text(size: 10pt, weight: "bold", "(a)")],
                    image("assets/250 mM MICP - Al Qabany et al.jpg"),
                )
                #place(
                    rect(
                        width: 4em,
                        fill: white,
                        stroke: black,
                        align(center + horizon)[#text(size: 14pt)[0.25 M]],
                    ),
                    dy: -176.5pt,
                )
            ],
            [
                #box(
                    //width: auto,
                    width: 240pt,
                    inset: 0pt,
                    //overlay: align(left + top)[text(size: 10pt, weight: "bold", "(b)")],
                    image("assets/500 mM MICP - Al Qabany et al.jpg"),
                )
                #place(
                    rect(
                        width: 4em,
                        fill: white,
                        stroke: black,
                        align(center + horizon)[#text(size: 14pt)[0.5 M]],
                    ),
                    dy: -172pt,
                )
            ],
        ),
        caption: [#ch[Ca^2+] concentration impact@alqabanyFactorsAffectingEfficiency2011],
    )

]

== MICP - pH
#highlight-block([pH Ranges], [
    - Mine tailings: pH 4 \~ 8 @shengoReviewPracticesManagements2021
    - Optimum _S. pasteurii_ growth: pH 9 @okwadhaOptimumConditionsMicrobial2010@lapierreRevealingNutritionalRequirements2020
    - Optimum urease activity: pH 8.5 @omoregieLowcostCultivationSporosarcina2019
    - Bacteria growth reduced above pH 11 @seifanNewInsightsRole2017
])

#highlight-block(
    [pH Changes],
    [
        - Urealysis produce #ch[OH-] ions $->$ increasing pH@dejongBiomediatedSoilImprovement2010
        - Bacteria self-correct pH to their preferred conditions@seifanNewInsightsRole2017@omoregieLowcostCultivationSporosarcina2019
    ],
    fill: palette.pale-green,
    accent: palette.accent-green,
)

== MICP - pH

#figure(
    grid(
        columns: 3,
        [
            #box(
                //overlay: align(left + top)[text(size: 10pt, weight: "bold", "(a)")],
                image(
                    "assets/Omoregie 2019 - Fig 4A.png",
                    height: 50%,
                    fit: "stretch",
                ),
            )
        ],
        [
            #box(
                //overlay: align(left + top)[text(size: 10pt, weight: "bold", "(b)")],
                image(
                    "assets/Omoregie 2019 - Fig 4B.png",
                    height: 50%,
                    fit: "stretch",
                ),
            )
        ],

        [
            #box(
                //overlay: align(left + top)[text(size: 10pt, weight: "bold", "(b)")],
                image(
                    "assets/Omoregie 2019 - Fig 4C.png",
                    height: 50%,
                    fit: "stretch",
                ),
            )
        ],
    ),

    caption: [Comparison of readings at different initial medium pH. A). Biomass production. B). pH. C). Urease activity.@omoregieLowcostCultivationSporosarcina2019],
)

== MICP - Temperature
#highlight-block([Urease Activity], [
    - Optimally 25 - 35$degree$C @omoregieExperimentalOptimisationVarious2017@okwadhaOptimumConditionsMicrobial2010
    - Declines above 35$degree$C @rajasekarMICPPotentialSustainable2021
    - Denatures above 60$degree$C @alqabanyFactorsAffectingEfficiency2011
])
#highlight-block(
    [Bacterial Growth],
    [
        - Generally, optimal around 25 - 35$degree$C @rajasekarMICPPotentialSustainable2021
        - But, must be studied for each bacterium of interest
    ],
    fill: palette.pale-green,
    accent: palette.accent-green,
)
#highlight-block(
    [In Canada],
    [
        Mining operations are mostly located in cold climates@halabiAddressingSpecificSafety2022
    ],
    fill: palette.pale-plum,
    accent: palette.accent-orange,
)

== MICP - Medium Design
#cols(columns: (1.2fr, 1fr), gutter: 3em)[
    #figure(
        table(
            columns: (1.4fr, 0.8fr),
            inset: 0.5em,
            stroke: none,
            toprule(),
            table.header([*Name*], [*Cost per Litre*]),
            midrule(),

            [Nutrient broth], [USD 1.59],

            [Laboratory yeast extract], [USD 3.56],

            [Tryptic soy broth], [USD 3.68],

            [Luria-Bertani broth], [USD 4.09],

            bottomrule(),
        ),
        caption: [Common Lab Grade Media@omoregieLowcostCultivationSporosarcina2019],
    )
    #figure(
        table(
            columns: (1.2fr, 0.6fr, 1fr),
            inset: 0.5em,
            stroke: none,
            toprule(),
            table.header([*Name*], [*Formula*], [*Cost*]),
            midrule(),

            [Food-grade yeast extract@omoregieLowcostCultivationSporosarcina2019],
            [15 g/L],
            [USD 0.27],

            [Molasses@zhaoComparativeStudyDustsuppression2026],
            [2%],
            [USD 0.66 / kg],

            bottomrule(),
        ),
        caption: [Low-Cost Media Sample],
    )
][
    #highlight-block(
        [
            Key Challenges],
        [
            - Cost@abharianDevelopmentLowcostMICP2026
                - Lab grade: 2,288 CAD / $"m"^3$
                - Industrial grade: 267 CAD / $"m"^3$
                - Up to 90% cost reduction

            - Quantity@omoregieLowcostCultivationSporosarcina2019
                - Mine site requires tonnage

            - Distance from mining site@omoregieLowcostCultivationSporosarcina2019
                - Trucking and transport can get expensive
        ],
    )
]

== MICP - Application Method
#cols(lazy-layout: true)[
    #figure-panel(
        caption: [Schematics of injection method@harkesFixationDistributionBacterial2010],
    )[
        #image("assets/Injection Method - Harkes et al.jpg", height: 93%)
    ]
][
    #highlight-block(
        [
            Injection Method@harkesFixationDistributionBacterial2010@imranDurabilityImprovementBiocemented2022
        ],
        [
            - Solution injected through the column
            - Water cover throughout curing period
        ],
    )
    #highlight-block(
        [Surface Percolation Method@mujahStateoftheArtReviewBiocementation2017],
        [
            - Spraying bacteria solution
            - Does not require heavy machinery
            - Depends on soil infiltration rate
        ],
        accent: palette.accent-green,
        fill: palette.pale-green,
    )
    #highlight-block(
        [Pre-Mixing Method@mujahStateoftheArtReviewBiocementation2017@chauhanTensileStrengthEnhancement2026],
        [
            - Bacteria solution pre-mixed with soil until homogeneity is achieved
        ],
        accent: palette.accent-orange,
        fill: palette.pale-orange,
    )
]

== MICP - Application Method

#cols(columns: (0.55fr, 1fr), gutter: 1em)[
    #align(center)[
        #figure(
            image("assets/Cement Column - Al Qabany et al.jpg", height: 80%),
            caption: [MICP cement column sample@alqabanyFactorsAffectingEfficiency2011],
        )
    ]
][
    #align(center)[
        #figure(
            image(
                "assets/Large Scale MICP - Van Paassen et al.png",
                height: 80%,
            ),
            caption: [Large-scale MICP application@BioMediatedGroundImprovement],
        ) <fig-large-scale-micp---van-paassen-et-al>
    ]
]

= Objectives

== Objectives
#highlight-block[
    Goal 1
][
    Analyse the growth characteristics of different MICP-capable bacteria in different media
]

#highlight-block(
    [
        Goal 2
    ],
    [
        Design a cementation solution that will produce a good amount of MICP in a reasonable time
    ],
    accent: palette.accent-green,
    fill: palette.pale-green,
)

#highlight-block(
    [
        Goal 3
    ],
    [
        Design a scalable application method for mine tailings cementation
    ],
    accent: palette.accent-orange,
    fill: palette.pale-orange,
)

= Methodology

== Experiments
#highlight-block[
    Growth characteristic in different media
][
    - _S. pasteurii_ as control
    - Two environmental samples from the mine site
]

#highlight-block(
    [Cementation Condition],
    [
        Varies #ch[Ca^2+] and urea concentration and ratio
    ],
    accent: palette.accent-green,
    fill: palette.pale-green,
)

#highlight-block(
    [Cement Analysis],
    [
        - Incorporation of fibres
        - Injection vs pre-mixing + percolation method
    ],
    accent: palette.accent-orange,
    fill: palette.pale-orange,
)


== Cell Morphology
#cols(columns: (1.1fr, 1fr))[
    #figure(
        image(
            "assets/BioRender/Testing Method/1 - Gram Staining.png",
            height: 90%,
        ),
        caption: [Gram staining (BioRender)],
    )
][
    #highlight-block(
        none,
        [
            Gram staining for cell morphotyping@smithGramStainProtocols2019

            #v(1em)
            #figure(
                image(
                    "assets/Gram Staining Sample - Smith et al.png",
                ),
                caption: [Example of Gram staining@smithGramStainProtocols2019],
            )
        ],
    )

]

== Growth Characteristics
#cols(lazy-layout: true)[
    #highlight-block([Media], [
        - LB broth (control)
        - Bakery yeast extract
        - Molasses
        - Corn syrup liquor
        - Hay fermentate
    ])

    #highlight-block(
        [Additional Compounds],
        [
            - Urea
            - Nickel & trace elements (as cofactor)@lapierreRevealingNutritionalRequirements2020
            - Nutrient broth
            - Buffer/salts@lapierreRevealingNutritionalRequirements2020
        ],
        fill: palette.pale-orange,
        accent: palette.accent-orange,
    )
][
    #highlight-block([Analysis], [
        - Growth Rate Monitoring:
            - Factorial design
            - OD600 in Microplate Reader
            - Plot growth characteristic
            - Calculate growth rate based on Michaelis-Menten Kinetics

        - Urease Activity:
            - Conductivity Reading
            - Converted to urease activity based on calibration curve@zhaoComparativeStudyDustsuppression2026
        #lazy-v(1fr)
    ])
]

== Growth Monitoring
#cols(columns: (1.2fr, 1fr))[
    #figure(
        image("assets/BioRender/Testing Method/3 - Microplate Array.png"),
        caption: [96-Well Microplate Reader setup (BioRender)],
    )
][
    #highlight-block([96 Well Microplate], [
        - Requires small volume of media (300 uL)
        - Automated reading
        - High-throughput screening for factorial design
    ])

    #highlight-block(
        [Next Step],
        [
            - Collect 5 most promising media
            - Grown at flask scale for urease activity measurement
        ],
        fill: palette.pale-plum,
        accent: palette.accent-plum,
    )
]

== Urease Activity
#cols(columns: (1.2fr, 1fr))[
    #figure(
        image(
            "assets/BioRender/Testing Method/2 - Conductivity Probe.png",
            height: 85%,
        ),
        caption: [Conductivity reading setup (BioRender)],
    )
][
    #highlight-block([Conductivity Meter], [
        - Change in conductivity measured over 5 minutes@zhaoComparativeStudyDustsuppression2026@omoregieLowcostCultivationSporosarcina2019
        - Calibration curve obtained from literature and enzyme standard
    ])

    #highlight-block(
        [Unit Conversion],
        [
            $U = Delta sigma times m$
            - $U$ = Urease activity (mmol/L-min)
            - $Delta sigma$ = Change in conductivity \ (ms/cm-min)
            - $m$ = Slope of calibration curve \ (mmol-cm/ms-L)
        ],
        fill: palette.pale-plum,
        accent: palette.accent-plum,
    )
]


== Cementation Solution
#cols(columns: (1.5fr, 1fr))[
    #highlight-block([Central Composite Design], [
        - Urea level (0.25 - 0.75 M)
        - #ch[Ca^2+] level (0.25 - 0.75 M)
        - Buffer (with or without)
    ])
    #highlight-block(
        [Measurement],
        [
            - Solution incubated for 1 week with shaking@imranDurabilityImprovementBiocemented2022
            - Filtered through a microfilter
            - Mass recorded before and after acid wash
            - Change in mass is the #ch[CaCO3] content@zhaoComparativeStudyDustsuppression2026
        ],
        fill: palette.pale-green,
        accent: palette.accent-green,
    )
][
    #figure(
        image(
            "assets/BioRender/Testing Method/4 - Vacum Filtration.png",
            height: 85%,
        ),
        caption: [Setup for filtration and acid wash (BioRender)],
    )
]

== Application
#cols(lazy-layout: true)[
    #highlight-block(
        [Control],
        [Injection method@imranDurabilityImprovementBiocemented2022],
    )
][
    #highlight-block(
        [Tested],
        [
            Fibres pre-mixing + surface percolation@chauhanTensileStrengthEnhancement2026
        ],
        fill: palette.pale-orange,
        accent: palette.accent-orange,
    )
]
#v(-0.5em)

#highlight-block(
    [Fibres],
    [
        - Increase concrete tensile strength@pongenBiomineralizingBacteriaSelf2026
        - Provide nucleation sites for bacteria & precipitation to start@chauhanTensileStrengthEnhancement2026
        - Fibres used (for comparison):
            - Hay
            - Sawdust
    ],
    fill: palette.pale-green,
    accent: palette.accent-green,
)

#v(-0.5em)

#highlight-block(
    [Surface Percolation],
    [
        - Soil sprayed with culture sample once a week throughout curing period (4 weeks)
        - To test the impact of repeated application and self-healing properties of MICP@ahmedDoesBiologicalSelfhealing2026
    ],
    fill: palette.pale-plum,
    accent: palette.accent-plum,
)

== Cement Analysis

#cols(columns: (1.4fr, 1fr))[
    #highlight-block([Testing], [
        #v(0.5em)
        Casted as cylinders

        *Measurements*:
        - Calcium carbonate content@zhaoComparativeStudyDustsuppression2026
            - Acid wash method
        - Compression strength
        - Tensile strength

        *Method*:
        - Tested following concrete or soil standard@chauhanTensileStrengthEnhancement2026
        - To be determined based on post-treatment characteristic
    ])
][
    #cols(lazy-layout: true)[
        #figure(
            image("assets/BioRender/Testing Method/5 - Tensile.png"),
            caption: [Test setup - Tensile],
        )
    ][
        #figure(
            image("assets/BioRender/Testing Method/6 - Compression.png"),
            caption: [Test setup - Compression],
        )
    ]
]

= Preliminary Work

== Observed Cell Growth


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
        width: 24cm,
        height: 10cm,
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
)

== Urease Activity

#figure(
    table(
        columns: (1.5fr, 1fr, 1.8fr),
        inset: 0.5em,
        stroke: none,
        toprule(),
        table.header([*Type*], [*OD600*], [*Urease Activity (mM/min)*]),
        midrule(), [*S. pasteurii*], [0.52],
        [0.24], [*Environmental sample 1*], [1.35],
        [1.56], [*Environmental sample 2*], [0.98],
        [0.13], [*Control*], [0.02],
        [0.02],

        bottomrule(),
    ),
    caption: [Preliminary Measured Urease Activity],
)

#highlight-block(
    [
        Additional Observation
    ],
    [
        After the experiment, the solution was kept for 5 more days.

        It is observed that:
        - Conductivity values had returned to their initial value
        - I hypothesise that conductivity reading forms an inverse parabola
    ],
)


== Calcite Precipitation

#cols(columns: (1fr, 1fr))[
    #figure(
        block(width: 100%, height: 90%, clip: true, {
            move(
                dy: -1cm,
                image(
                    "assets/Prelim-Results/early-precipitate-1.webp",
                    width: 100%,
                    height: 150%,
                    fit: "cover",
                ),
            )
        }),
        caption: [Calcite precipitation from culture solution],
    )

][
    #figure(
        block(width: 100%, height: 90%, clip: true, move(
            dy: -1cm,
            image(
                "assets/Prelim-Results/early-precipitate-2.webp",
                width: 100%,
                height: 150%,
                fit: "cover",
            ),
        )),
        caption: [Calcite precipitation from culture solution],
    )

]

#marker-circle(dx: 6.1cm, dy: 6.0cm, d: 2.5cm, stroke: 5pt)
#marker-arrow(dx: 20cm, dy: 11cm, angle: -45deg)
#marker-arrow(dx: 18cm, dy: 10cm, angle: -45deg)
#marker-arrow(dx: 25cm, dy: 7cm, angle: -90deg)

= Planned Activities

== Timeline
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

= Summaries

== Summary
- The majority of mines use tailings ponds for tailings management
    - Risk of dam failures and pollution due to dust generation

- Biocementation precipitates #ch[CaCO3] (calcite) via ureolytic bacteria through urea hydrolysis
    - _S. pasteurii_ as model organism
    - Calcite precipitate bonds soil particles into a solid mass

- Performance depends on bacterial type, cementation condition, pH level, and temperature
    - Lab-grade media can be very expensive for large-scale application

- This project screens for low-cost media through factorial design, optimises cementation conditions through central composite design and tests a pre-mixed fibre + surface percolation method

- Preliminary results show quantifiable urease activity and visible calcite precipitation

== Implementation
#v(-1em)

#figure(
    image(
        "assets/BioRender/Mine Tailing Management Method/3 - Updated Method.png",
    ),
    caption: [Mine tailings management system, adapted from Martinez, 2019 @martinezReutilizationRecyclingReprocessing. Made with BioRender AI],
)

= Bibliography & Acknowledgement
== Acknowledgement
#highlight-block([AI Usage], [
    - AI is used in this project to *compile tables and figures* from references.
    - AI & Grammarly is used for *grammar checking*, and is *NOT* used to *write* any parts
    - AI is used to solve Typst-related issues with the template and formatting
    - Any *references* taken from AI are *manually verified*
])

#highlight-block([BioRender], [
    BioRender is used to create figures and renderings in this document
])
== Bibliography
#show: touying-set-config.with(config-common(breakable: true))
#show bibliography: set text(size: 12pt)
#bibliography("references.bib", title: none, style: "vancouver")
