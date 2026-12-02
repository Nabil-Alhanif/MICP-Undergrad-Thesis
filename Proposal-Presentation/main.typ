#import "@preview/touying:0.8.0": *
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

== Mine Tailing - Failures

== Microbially Induced Calcite Precipitation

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

= References
#bibliography("references.bib", style: "vancouver")
