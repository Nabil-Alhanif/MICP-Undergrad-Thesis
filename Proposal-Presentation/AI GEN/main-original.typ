#import "@preview/touying:0.7.4": *
#import "@preview/mitex:0.2.7": *
#import "template-original.typ": *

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

#title-slide(
  supervisor: [Dr. Susan Baldwin],
  course: [CHBE 495],
  title-size: 1.6em,
)
#speaker-note[
  Welcome the audience and introduce the proposal title, presenter, supervisor,
  course, and date exactly as shown in the supplied draft.
]

== Background – Mine Tailing Motivation

#cols(columns: (3fr, 2fr), gutter: 1.1em)[
  #set text(size: 0.9em)
  Waste materials from mining:
  - Fine grained rocks
  - Soil
  - Silts
  - Clay

  #tailings-metric([8.85 BILLION tonnes], [of tailings in 2016])

  For copper: up to 95–99% of all processed ores -> Nearly 50% of all mine tailing production
][
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p2_0.jpeg", width: 100%)
]

#speaker-note[
  The draft frames mine tailings as fine-grained waste and gives a 2016 global
  estimate. The copper share is reproduced without adding a new visible source
  citation because this option preserves the original slide content.
]

== Background – Mine Tailing Diagram

#cols(columns: (1fr, 1fr, 1fr), gutter: 0.9em)[
  #protocol-step(1, [Tailing pond], [
    Slurry stored in a dam.

    Solid particles retained through settling, water recovered.
  ])
][
  #protocol-step(2, [Backfill], [
    Tailing mixed with cement.

    Required high-proportion sand tailing, high permeability, reduced compressibiltiy, low water retention.
  ])
][
  #protocol-step(3, [Thickened paste], [
    Dewatering.

    Thickened into paste.

    Stacked over a large area.
  ])
]

#speaker-note[
  Compare the three tailings-management approaches listed in the draft. The
  proposal is motivated by a stabilization route that could fit practical site
  constraints.
]

== Background – Mine Tailing Failures

#cols(columns: (1fr, 1fr), gutter: 1em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p4_2.jpeg", width: 100%, height: 175pt, fit: "contain")
][
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p4_1.jpeg", width: 100%, height: 175pt, fit: "contain")
]

#cols(columns: (1fr, 1fr), gutter: 1em)[
  Brumadino Tailing Breach
][
  Release of toxic dust from dried mine tailing site
]

#research-callout[Potential solution?][Soil stabilisation!]

#speaker-note[
  The two supplied examples show a tailings breach and dust from dried tailings.
  The slide's proposed response is soil stabilisation.
]

== Background – Microbially Induced Calcite Precipitation MECHANISM

#cols(columns: (3fr, 2fr), gutter: 1em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p5_3.jpeg", width: 100%)
][
  #set text(size: 0.9em)
  Catalysed by urease -> requires ureolytic bacteria

  Natural precipitation of calcium carbonate via hydrolysis of urea
]

#speaker-note[
  Walk through the mechanism in the supplied figure. Urease-producing bacteria
  hydrolyse urea, and calcium carbonate precipitates as the local chemistry
  changes.
]

== Background – MICP Factors

#cols(columns: (1fr, 1fr), gutter: 1.2em)[
  #set text(size: 0.9em)
  - Bacterial Type & Number
    - S. pasteurii is most commonly used
  - Cementation Condition
    - Reaction requires urea and Ca²⁺ ions. Different concentration gives different results
  - pH
    - Mine tailing has acidic pH, while S. pasteurii grows best in alkaline pH (~9).
    - Different media has different pH
][
  #set text(size: 0.9em)
  - Temperature
    - Temperature affects bacterial growth rate and urease activity
]

#speaker-note[
  The draft identifies bacterial type and number, cementation chemistry, pH, and
  temperature as factors that influence MICP. These motivate the proposal's
  staged screening and optimization.
]

== Background – Bacterial Type

#cols(columns: (3fr, 2fr), gutter: 1.2em)[
  - Requires urease enzyme
    - Or other enzymes such as carbonic anhydrase
  - Ureolytic bacteria (urease-producing) are most commonly used
  - S. pasteurii as model organism
  - However, local bacteria is preferred:
    - Better fit to local subsurface environment
    - Easier permit application
][
  #research-callout[Study organisms][
    S. pasteurii and two environmental samples from Highland Valley Copper Mine.
  ]
]

#speaker-note[
  Explain why the proposal includes the established model organism alongside
  local environmental samples. The local strains may better fit the subsurface
  environment and simplify permitting.
]

== Background – Cementation Condition

#set text(size: 0.9em)
#cols(columns: (3fr, 2fr), gutter: 0.9em)[
  Reaction:
  #mi(`\mathrm{NH_2-CO-NH_2 + 3H_2O + Ca^{2+} \rightarrow 2NH_4^+ + CaCO_3 + H_2O}`)

  - Requires urea and Ca²⁺
  - Sometimes includes nutritional media and pH buffer
  - Commonly used: 0.1 \~ 1 M of both urea & Ca²⁺
    - Reaction is equimolar, in practice one is sometimes higher than the other
    - No consensus on which one should have higher concentration
  - Particle distribution is more uniform at lower concentration level
][
  #stack(spacing: 0.55em,
    text(size: 0.9em, weight: "semibold")[0.25 M],
    image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p8_4.jpeg", width: 100%, height: 140pt, fit: "contain"),
    text(size: 0.9em, weight: "semibold")[0.5 M],
    image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p8_5.jpeg", width: 100%, height: 140pt, fit: "contain"),
  )
]

#speaker-note[
  The source shows micrographs labeled 0.25 M and 0.5 M and notes that commonly
  used urea and calcium concentrations can range from 0.1 to 1 M. The proposed
  work will test this chemistry systematically.
]

== Background – pH

- Mine tailings ranges from pH 4–8
- Optimum urease pH 8.5
- S. pasteurii grows best at pH 9
- Cementation reaction release OH⁻ ions, increasing pH
- Buffer required to maintain pH
- Bacteria growth slowed at pH > 11
- Bacteria tends to self-correct pH to their preferred condition

#speaker-note[
  Summarize the pH range and the preferred conditions stated in the draft. The
  reaction can raise pH, so the proposal considers stabilization with a buffer.
]

== Background – pH

#figure[
  #cols(columns: (1fr, 1fr), gutter: 0.8em)[
    #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p10_6.png", width: 100%)
  ][
    #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p10_7.jpeg", width: 100%)
  ]
  #evidence-caption[Impact of initial pH to optical density and urease activity]
]

#speaker-note[
  Keep both supplied plots intact and point out that initial pH affects optical
  density and urease activity. The exact chart values are not reconstructed.
]

== Background - Temperature

- Increasing temperature increases urease activity
  - Optimally between 20–37 C
  - Activity drops drastically above 60 C, declines above 35 C
- Temperature affect bacterial growth, and must be studied for each bacteria of interests
- Mine tailings in Canada are mostly in cold climates

#speaker-note[
  The draft contains both an optimum range and two statements about activity
  above 35 and 60 C. Preserve that wording, but verify the apparent temperature
  inconsistency against the original source before presenting.
]

== Background – MICP Medium Design

#set text(size: 0.9em)
#cols(columns: (1fr, 1fr), gutter: 1.2em)[
  - Medium affects cost and bacterial growth rate
  - Laboratory medium:
    - Nutrient broth (1.59 USD/L)
    - Lab grade yeast extract (3.56 USD/L)
    - LB broth (4.09 USD/L)
    - Cooked meat medium (134.06 USD/L)
  - Low-cost medium or industrial by-product:
    - Bakery yeast (0.27 USD/L)
    - Molasses ()
][
  #research-callout[Challenges][
    - Media availability & quantity
    - Where the compounds are produced; how far is it from the mine site?
  ]
]

#speaker-note[
  Compare the listed laboratory and lower-cost media. The supplied draft gives
  no value for molasses, so do not infer one; its listed prices should be checked
  against their original sources.
]

== Background – MICP Application Method

#cols(columns: (1fr, 1.2fr), gutter: 1em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p13_8.jpeg", width: 100%)
][
  #set text(size: 0.9em)
  Injection Method:
  - Bacterial culture & cementation solution injected through the column
  - Excess solution flushed out at regular pace
  - Water cover throughout curing period

  Surface Percolation Method:
  - Spraying or trickling bacterial suspension and cementation solution
  - Does not require heavy machinery
  - Limited treatment due to low soil infiltration rate

  Premixing Method:
  - Bacteria premixed with soil until homogeneity is achieved
  - May cause disturbance to local soil
]

#speaker-note[
  Compare injection, surface percolation, and premixing as described in the
  source. Each method has different equipment, coverage, and soil-disturbance
  implications.
]

== Background – Microbially Induced Calcite Precipitation

#cols(columns: (1fr, 2fr), gutter: 1em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p14_10.jpeg", width: 100%, height: 190pt, fit: "contain")
][
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p14_9.jpeg", width: 100%, height: 190pt, fit: "contain")
]

#evidence-caption[Example of field application for MICP, from small cylinder to 100 m^3]

#speaker-note[
  The two original images illustrate a small cylinder and a larger field
  application. Their original creator/source is not identified in the supplied
  draft.
]

== Objectives

+ Analyse growth characteristic of different MICP-capable bacterias in different media composition
+ Design a cementation solution that will produce good amount of MICP at a reasonable time
+ Design a scalable application method for mine tailing cementation

#speaker-note[
  Read the three objectives as the study's progression: organism and medium,
  cementation chemistry, and scalable delivery.
]

== Methodology – Cell Types

Three samples used: S. pasteurii, two environmental samples from Highland Valley Copper Mine.

Cell morphotyping with gram staining

#cols(columns: (1fr, 1fr), gutter: 1em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p16_11.jpeg", width: 100%, height: 220pt, fit: "contain")
][
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p16_12.jpeg", width: 100%, height: 220pt, fit: "contain")
]

#speaker-note[
  Introduce the model strain and the two environmental samples. The images are
  retained from the source deck but are not individually labeled there.
]

== Methodology – Cell Growth

  #set text(size: 0.9em)
#cols(columns: (1fr, 1fr), gutter: 1.1em)[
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

#speaker-note[
  Describe the five candidate media and the measurements. Urea, nickel/trace
  elements, nutrient broth, and buffer/salts are the additional compounds listed
  in the proposal draft.
]

== Methodology – Cell Growth

#cols(columns: (3fr, 2fr), gutter: 1em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p18_13.jpeg", width: 100%)
][
  #set text(size: 0.9em)
  96 well microplate for large-scale growth rate screening
  - Requires small volume of media
  - Automated reading

  To collect 5 most promising media formulation for flask scale growth and urease activity
]

#speaker-note[
  The microplate screen uses small media volumes and automated readings. The
  stated goal is to take five promising formulations to flask-scale growth and
  urease activity measurements.
]

== Methodology – Cementation Solution

#set text(size: 0.9em)
#cols(columns: (1fr, 1fr), gutter: 1em)[
  Vary:
  - Urea level (0.25–0.75 M)
  - Ca²⁺ level (0.25–0.75 M)
  - pH stabiliser (with or without)
  - Done with central composite design to find optimum cementation solution
][
  Measurement:
  - Solution incubated for 1 week with shaking
  - Filtered through microfilter
  - Use acid-wash method to measure CaCO₃ precipitation
]

#speaker-note[
  Explain the factors and the response measurement. The central-composite design
  is intended to identify a useful combination of urea, calcium, and pH
  stabilization.
]

== Methodology – Cement Construction

#cols(columns: (1fr, 1.4fr), gutter: 1em)[
  - Pre-mixing method with fibres for calcite nucleation site
    - Adds tensile strength too!
  - Regular spraying with culture sample
][
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p20_14.jpeg", width: 100%)
]

#speaker-note[
  The proposal explores fibres both as possible calcite nucleation sites and as
  reinforcement. Culture is applied by regular spraying in the outlined
  construction method.
]

== Methodology – Cement Analysis

- Cement casted in regular cylinder (7.5 cm diameter, 15 cm height)
- To be tested on compression and tensile
- Depending on cement characteristic, might have to do soil tensile and compression rather than concrete tensile and compression

#speaker-note[
  State the specimen dimensions and the planned compression and tensile tests.
  The source notes that the final test type may depend on the material
  characteristics.
]

== Prelim Result – Observed Cell Growth

#image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p22_15.png", width: 100%, height: 330pt, fit: "contain")

#speaker-note[
  The growth-rate chart is reproduced as embedded in the supplied proposal
  draft. Avoid reading off precise values that are not available in the
  underlying data file.
]

== Prelim Result – Urease Activity

#comparison-table(
  ([Type], [OD600], [Urease Activity (mM/min)]),
  (
    ([S. pasteurii], [0.52], [0.24]),
    ([Environmental sample 1], [1.35], [1.56]),
    ([Environmental sample 2], [0.98], [0.13]),
    ([Control], [0.02], [0.02]),
  ),
  columns: (1.5fr, 0.8fr, 1.2fr),
)

#speaker-note[
  Environmental sample 1 has the highest reported urease activity in this
  preliminary table. Treat it as an early result and not a final strain
  selection.
]

== Planned Activities

#set text(size: 0.9em)
#cols(columns: (1fr, 1fr), gutter: 1.1em)[
  December:
  - Complete proposal
  - Obtain medium compositions
  - Calibrate nanodrop (non-linear fitting, or find the linear region)
  - Passage the bacteria
  - Bacterial staining somewhere along the line

  January:
  - Growth characteristic on microplate reader
  - Test new setup to measure cementation solution
  - Test cementation solution
][
  February:
  - Do immersion method on all samples
  - Concrete trial by hand
  - Make curing chamber
  - Setup automated surface percolation method

  March:
  - Bleed for cement making
  - Cement analysis
  - Data analysis
  - Report writing

  April:
  - Report writing
]

#speaker-note[
  Walk through the December-to-April sequence. Point out that the source
  schedule is reproduced as a plan and dates/feasibility can be updated by the
  presenter.
]

== Summary

- Current mine tailing practices leads to dust release and pollution
- Soil stabilisation can decrease this pollution
- MICP can be used for soil stabilisation, relying on ureolytic bacteria
- Calcite precipitation is affected by bacterial type and cementation conditions, among other things
- Fibres can provide nucleation sites for precipitation, and adds tensile strength
- Direct mixing and surface percolation could be incorporated to current mine tailing setup

#speaker-note[
  Re-state the source deck's summary: MICP may help stabilize tailings, while
  bacterial type, media, chemistry, fibres, and application method all need to
  be tested.
]

== Summary – Implementation

#image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p26_16.jpeg", width: 100%, height: 330pt, fit: "contain")

#speaker-note[
  The supplied implementation schematic is retained unchanged. Its original
  attribution is not printed in the source deck.
]

== References

#speaker-note[
  The supplied draft ends with a References heading but no reference entries.
  This faithful option keeps that original blank slide; use the reframed option
  for the cited bibliography.
]
