#import "@preview/touying:0.7.4": *
#import "@preview/mitex:0.2.7": *
#import "template.typ": *

#show: ubc-research-theme.with(
  aspect-ratio: "16-9",
  config-common(breakable: false),
  footer: [CHBE 495 · UBC],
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
  This proposal asks how lower-cost bacterial media, tuned cementation
  chemistry, and practical delivery can be combined to test MICP for
  mine-tailings solidification.
]

= Why stabilize mine tailings?
#speaker-note[
  Establish the scale and consequences of tailings storage before introducing
  the proposed biological stabilization pathway.
]

== Tailings create a large storage and exposure challenge

#set text(size: 0.84em)
#cols(columns: (3fr, 2fr), gutter: 0.9em)[
  #stack(spacing: .8em,
    tailings-metric([8.85 billion tonnes], [global tailings estimate for 2016]),
    [
      - Tailings include fine-grained rocks, soil, silts, and clay.
      - Storage approaches include ponds, cemented backfill, and thickened paste.
      - Breaches and dried surfaces can expose surrounding areas to slurry and dust.
    ],
    evidence-caption([The 2016 quantity is from the supplied draft; see @bartonOwnershipMineTailings2025. Tailings risks: @edrakiDesigningMineTailings2014.])
  )
][
  #stack(spacing: 0.45em,
    image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p2_0.jpeg", width: 100%),
    cols(columns: (1fr, 1fr), gutter: 0.45em)[
      #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p4_1.jpeg", width: 100%)
    ][
      #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p4_2.jpeg", width: 100%)
    ],
  )
]

#speaker-note[
  The supplied draft reports 8.85 billion tonnes of tailings in 2016. Tailings
  storage can involve ponds, cemented backfill, or thickened paste, while the
  paired source images illustrate breach and dust concerns. The original image
  credits were not included in the draft.
]

== Ureolytic MICP can precipitate calcite between particles

#cols(columns: (3fr, 2fr), gutter: 1em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p5_3.jpeg", width: 100%)
][
  #stack(spacing: .8em,
    research-callout([Biological step], [
      Urease-producing bacteria hydrolyse urea and shift local carbonate chemistry.
    ]),
    research-callout([Engineering outcome], [
      With available calcium, calcium carbonate can precipitate at particle contacts and bind grains.
    ]),
    evidence-caption([Mechanism image retained from the supplied draft; its original credit is not printed there. @castro-alonsoMicrobiallyInducedCalcium2019])
  )
]

#speaker-note[
  Explain the chain in the source mechanism figure: ureolysis changes the local
  chemistry, and calcium carbonate can then precipitate where particles meet.
  The proposal tests the biological and chemical conditions rather than assuming
  one formulation is universal.
]

== Strain, chemistry, pH, and temperature shape MICP response

#set text(size: 0.82em)
#cols(columns: (1fr, 1.1fr), gutter: 0.9em)[
  - Bacterial type and cell number matter; *S. pasteurii* is a common model.
  - The supplied draft describes mine-tailings pH of 4–8, urease optimum near 8.5, and *S. pasteurii* growth near pH 9.
  - Ureolysis raises pH; growth can slow above pH 11.
  - Temperature affects growth and urease activity; conditions must be checked for each strain in cold-climate settings.
  - Urea and Ca²⁺ levels, nutrient media, and buffers can change precipitation.
][
  #stack(spacing: 0.6em,
    image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p10_6.png", width: 100%, height: 145pt, fit: "contain"),
    image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p10_7.jpeg", width: 100%, height: 145pt, fit: "contain"),
    evidence-caption([Initial-pH effects on OD600 and urease activity; source figures retained from the draft. @okwadhaOptimumConditionsMicrobial2010])
  )
]

#speaker-note[
  The source plots show that initial pH affects optical density and urease
  activity. The exact pH and temperature responses should be measured for the
  chosen local isolates rather than generalized from one strain.
]

== Media cost and site availability belong in the formulation decision

#set text(size: 0.88em)
#cols(columns: (1.2fr, 1fr), gutter: 1.2em)[
  #comparison-table(
    ([Medium], [Draft-listed cost]),
    (
      ([Nutrient broth], [1.59 USD/L]),
      ([Lab-grade yeast extract], [3.56 USD/L]),
      ([LB broth], [4.09 USD/L]),
      ([Cooked meat medium], [134.06 USD/L]),
      ([Bakery yeast], [0.27 USD/L]),
      ([Molasses], [not specified]),
    ),
    columns: (1.4fr, 1fr),
    align: left + horizon,
  )
][
  #stack(spacing: .8em,
    research-callout([Design constraint], [
      A low-cost ingredient is useful only if it supports bacterial growth and
      can be sourced at the mine site.
    ]),
    evidence-caption([Prices are reproduced from the supplied draft; the original price citations were not printed there. Low-cost media context: @omoregieLowcostCultivationSporosarcina2019 @abharianDevelopmentLowcostMICP2026.])
  )
]

#speaker-note[
  The source draft contrasts laboratory media with bakery yeast and molasses.
  The displayed prices are carried over as draft values, not independently
  verified values; the proposal also needs to consider supply and transport
  distance.
]

= How the proposal will test an integrated MICP pathway
#speaker-note[
  Move from the motivation to a three-part study: screen organisms and media,
  optimize cementation chemistry, then test application and mechanical response.
]

== Three objectives connect bacterial growth, chemistry, and application

#research-callout[Research question][
  Which combination of organism, low-cost medium, cementation chemistry, and
  delivery method is most promising for mine-tailings treatment?
]

#cols(columns: (1fr, 1fr, 1fr), gutter: 0.75em,
  protocol-step(1, [Compare growth], [Analyse growth characteristics of different MICP-capable bacteria in different media compositions.]),
  protocol-step(2, [Design solution], [Develop a cementation solution that produces useful MICP in reasonable time.]),
  protocol-step(3, [Scale application], [Design a scalable method for mine-tailings cementation.]),
)

#speaker-note[
  The three source objectives form a sequence from organism/media selection to
  solution design and application. The research question connects them without
  assuming that a laboratory result is already field-ready.
]

== Local Highland Valley Copper isolates complement the model strain

#cols(columns: (1fr, 1fr), gutter: 0.9em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p16_11.jpeg", width: 100%, height: 220pt, fit: "contain")
][
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p16_12.jpeg", width: 100%, height: 220pt, fit: "contain")
]

#research-callout[Three samples][
  *Sporosarcina pasteurii* plus two environmental samples from Highland Valley
  Copper Mine; cell morphotyping uses Gram staining.
]
#evidence-caption[Both microscopy images are retained from the supplied draft; the raster images are not individually labeled.]

#speaker-note[
  Introduce the model strain and two environmental samples. The draft calls for
  Gram-stain morphotyping, but the supplied raster figures do not identify which
  image corresponds to which sample.
]

== Five-media screening narrows candidates for flask-scale testing

#set text(size: 0.82em)
#cols(columns: (1fr, 1fr), gutter: 0.9em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p18_13.jpeg", width: 100%)
][
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p22_15.png", width: 100%)
]

#cols(columns: (1fr, 1fr), gutter: 1em)[
  #research-callout[Media set][
    LB control, bakery yeast extract, molasses, corn syrup liquor, and hay fermentate.
  ]
][
  #research-callout[Readouts and follow-up][
    OD600 for growth; conductivity for urease activity; advance five promising
    formulations to flask-scale tests.
  ]
]

#evidence-caption[The growth chart is reused as an image; exact underlying measurements were not supplied. The high-throughput screening rationale is consistent with @cuiQuantitativeHighthroughputUrease2022.]

#speaker-note[
  The 96-well screen uses small media volumes and automated readings. The
  source growth chart is shown unchanged because the raw data were not included
  for reconstruction.
]

== Environmental sample 1 leads the preliminary urease screen

#cols(columns: (3fr, 2fr), gutter: 1em)[
  #comparison-table(
    ([Sample], [OD600], [Urease activity (mM/min)]),
    (
      ([S. pasteurii], [0.52], [0.24]),
      ([Environmental sample 1], [1.35], [1.56]),
      ([Environmental sample 2], [0.98], [0.13]),
      ([Control], [0.02], [0.02]),
    ),
    columns: (1.5fr, 0.8fr, 1.2fr),
  )
][
  #research-callout[Early signal][
    Environmental sample 1 has the highest urease activity in this preliminary
    table.
  ]
]

#evidence-caption[Preliminary values transcribed from the supplied proposal draft.]

#speaker-note[
  Environmental sample 1 leads this table at 1.56 mM/min. Treat this as an
  early signal that motivates replication and controlled comparisons, not as a
  final strain selection.
]

== Central-composite trials will tune urea, calcium, and pH stabilization

#set text(size: 0.78em)
#cols(columns: (1fr, 1fr), gutter: 0.9em)[
  #stack(spacing: .65em,
    image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p8_4.jpeg", width: 100%),
    text(size: 0.74em, weight: "semibold")[0.25 M],
  )
][
  #stack(spacing: .65em,
    image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p8_5.jpeg", width: 100%),
    text(size: 0.74em, weight: "semibold")[0.5 M],
  )
]

#cols(columns: (1.1fr, 1fr), gutter: 1em)[
  #research-callout[Factors][
    Urea and Ca²⁺: 0.25–0.75 M; pH stabilizer with or without; central-composite design.
  ]
][
  #research-callout[Response measurement][
    One-week shaken incubation, microfiltration, then acid-wash measurement of
    CaCO₃ precipitation.
  ]
]

#mi(`\mathrm{NH_2-CO-NH_2 + 3H_2O + Ca^{2+} \rightarrow 2NH_4^+ + CaCO_3 + H_2O}`)

#evidence-caption[Concentration micrographs and ranges retained from the draft. Related condition factors: @okwadhaOptimumConditionsMicrobial2010.]

#speaker-note[
  Explain the planned central-composite design and the one-week precipitation
  assay. The equation is the reaction as written in the source proposal; the
  concentration images remain uncropped.
]

== Application methods trade equipment, coverage, and soil disturbance

#cols(columns: (1fr, 1.1fr), gutter: 0.9em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p13_8.jpeg", width: 100%)
][
  #stack(spacing: .8em,
    research-callout([Injection], [
      Column delivery; regular flushing; water cover during curing.
    ]),
    research-callout([Surface percolation], [
      Spray or trickle culture and cementation solution; low equipment demand,
      but infiltration can limit treatment.
    ]),
    research-callout([Premixing], [
      Mix bacteria with soil for homogeneity; may disturb the local material.
    ]),
  )
]

#evidence-caption[Application schematic retained from supplied draft; its original figure credit is not shown.]

#speaker-note[
  Compare the three methods on the practical constraints stated in the draft:
  equipment, solution delivery, infiltration, and disturbance.
]

== The source draft illustrates MICP from a small cylinder to a field example

#cols(columns: (1fr, 2fr), gutter: 1em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p14_10.jpeg", width: 100%)
][
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p14_9.jpeg", width: 100%)
]

#evidence-caption[The supplied draft labels this sequence as a small cylinder to 100 m³; original source credit is not printed in the PDF.]

#speaker-note[
  Use these images as an illustration of application scale, not as a quantified
  validation claim. The original source citation for the images is absent from
  the supplied draft.
]

== Fibre-assisted mixing and strength tests probe the cemented material

#cols(columns: (1fr, 1fr), gutter: 1em)[
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p20_14.jpeg", width: 100%)
][
  #stack(spacing: .8em,
    research-callout([Construction idea], [
      Premix fibres as potential calcite-nucleation sites, then spray the culture
      regularly.
    ]),
    research-callout([Mechanical tests], [
      Cast 7.5 cm diameter × 15 cm cylinders; test compression and tension.
    ]),
    evidence-caption([If the material behaves as soil rather than concrete, use soil compression/tension tests, as noted in the draft.])
  )
]

#speaker-note[
  The construction concept combines fibre premixing and regular culture
  application. Select the appropriate mechanical test standard after the
  material form is established.
]

== The work plan moves from screening to treatment and analysis

#set text(size: 0.82em)
#cols(columns: (1.1fr, 1fr), gutter: 0.9em)[
  #comparison-table(
    ([Period], [Main work]),
    (
      ([December], [Finalize proposal; media sourcing; instrument calibration; passage and staining]),
      ([January], [Microplate growth screen; cementation measurement setup and trials]),
      ([February], [Immersion trials; concrete trial; curing chamber; automated percolation]),
      ([March–April], [Cement making and analysis; data analysis; report writing]),
    ),
    columns: (0.8fr, 2fr),
    align: left + horizon,
  )
][
  #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p26_16.jpeg", width: 100%)
]

#evidence-caption[Facility integration schematic retained from the supplied draft; original source citation is not shown.]

#speaker-note[
  The timeline moves from setup and screening to treatment trials, specimen
  analysis, and writing. The facility schematic is included as a planning
  illustration, not as a tested design.
]

== Selected references and figure-credit note

#set text(size: 0.72em)
#cols(columns: (1.45fr, 1fr), gutter: 1em)[
  #bibliography(
    ("sources/references.bib", "sources/additional-references.bib"),
    style: "ieee",
    title: none,
  )
][
  #research-callout[Source-image note][
    All 17 figures are retained from the supplied proposal draft. That PDF does
    not show complete original credits for its embedded figures; confirm those
    credits before formal distribution.
  ]
]

#speaker-note[
  These references support the background and method rationale. The original
  figure credits are not present in the supplied PDF and should be verified
  before public or formal distribution.
]

#ending-slide[
  The study will connect low-cost media, controlled cementation chemistry, and
  practical delivery to test MICP for mine-tailings solidification.
]

#speaker-note[
  Close with the integrated research contribution and leave this slide on
  screen for questions about the experimental design, measurements, and path to
  scale-up.
]
