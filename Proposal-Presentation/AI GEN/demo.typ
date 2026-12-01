#import "@preview/touying:0.7.4": *
#import "template.typ": *

#show: ubc-research-theme.with(
  aspect-ratio: "16-9",
  config-common(breakable: false),
  footer: [CHBE 495 · UBC],
  config-info(
    title: [Low-cost MICP for mine tailings],
    subtitle: [Thesis proposal · Chemical and Biological Engineering],
    author: [Muhamad Nabil Alhanif],
    date: [December 3rd, 2026],
  ),
)

#set text(font: "Arial")

#title-slide(supervisor: [Dr. Susan Baldwin], course: [CHBE 495])
#speaker-note[
  Introduce the proposal: testing lower-cost media and a practical MICP
  application strategy for mine-tailings solidification.
]

= Why tailings need stabilization

== Tailings turn mineral processing into a long-term storage challenge

#cols(columns: (1fr, 1fr), gutter: 1.2em)[
  #stat-block(
    [8.85 billion tonnes],
    [global mine tailings reported for 2016],
    detail: [Context figure from the supplied proposal draft],
  )
][
  #research-callout[Why it matters][
    Tailings are fine-grained waste; failures can release slurry or create
    windblown dust. Stabilization is the practical problem this proposal
    addresses.
  ]
]

#evidence-caption[Context figures and framing reproduced from the supplied proposal draft.]

#speaker-note[
  Establish the scale of the tailings problem, then make the local engineering
  issue concrete: storage stability and dust control. The quantity is presented
  as a draft-source figure pending its citation in the final presentation.
]

= How MICP can bind particles

== Ureolytic bacteria create carbonate that can precipitate as calcite

#cols(columns: (3fr, 2fr), gutter: 1.3em)[
  #figure-panel(
    caption: [Urease-mediated calcite precipitation],
    source: [Mechanism image retained from the proposal draft],
  )[
    #image("sources/thesis-proposal-draft_files/Thesis_Proposal_Presentation_Draft_p5_3.jpeg", width: 100%)
  ]
][
  #quote-block(
    attribution: [Proposal framing],
    source: [Supplied draft],
  )[
    Potential solution? Soil stabilisation!
  ]
]

#speaker-note[
  Pair the figure with a source-grounded framing question. The quotation is
  reproduced from the supplied proposal draft.
]

= Research plan

== The work links low-cost growth media, cementation chemistry, and delivery

#cols(columns: (1fr, 1fr, 1fr), gutter: 0.8em,
  protocol-step(1, [Screen media], [Compare five candidate media using growth and urease activity.]),
  protocol-step(2, [Tune chemistry], [Vary urea, calcium, and pH stabilizer in a central composite design.]),
  protocol-step(3, [Test application], [Evaluate fibre-assisted premixing and surface percolation.]),
)

#speaker-note[
  Show the sequence from bacterial screening through solution optimization to
  treatment and mechanical testing. Each stage informs the parameters carried
  into the next.
]

== Environmental sample 1 leads the preliminary urease screen

#cols(columns: (3fr, 2fr), gutter: 1em)[
  #figure[
    #comparison-table(
      ([Sample], [OD600], [Urease activity (mM/min)]),
      (
        ([S. pasteurii], [0.52], [0.24]),
        ([Environmental sample 1], [1.35], [1.56]),
        ([Environmental sample 2], [0.98], [0.13]),
        ([Control], [0.02], [0.02]),
      ),
      columns: (1.5fr, 0.7fr, 1.2fr),
    )
  ]
][
  #highlight-block[Early signal][
    Environmental sample 1: 1.56 mM/min.
  ]
  #result-block[Next step][
    Replicate under controlled media conditions.
  ]
]

#evidence-caption[Preliminary values transcribed from the supplied proposal draft.]

#speaker-note[
  The first environmental sample has the largest reported urease activity in
  this preliminary screen. Treat this as an early signal, not a final strain
  selection; repeatability and growth conditions still need to be established.
]

== Treatment methods present different trade-offs

#comparison-panel(
  [Injection],
  [Controlled column delivery; requires access and flushing infrastructure.],
  [Surface percolation],
  [Simple spray/trickle delivery; treatment depends on soil infiltration.],
)

#speaker-note[
  This comparison panel demonstrates a two-option treatment contrast using the
  theme's navy and calcite-gold accents.
]

#focus-slide[
  The proposal tests whether lower-cost media can support useful MICP activity
  while keeping the treatment practical to scale.
]

#speaker-note[
  Summarize the decision the research is designed to inform: whether feedstock,
  chemistry, and application choices can be optimized together for tailings.
]

#ending-slide[
  Identify a cost-conscious MICP formulation and a practical route for testing
  it on mine-tailings material.
]

#speaker-note[
  Close with the intended research outcome and invite questions about the
  experimental design, feasibility, and scale-up assumptions.
]
