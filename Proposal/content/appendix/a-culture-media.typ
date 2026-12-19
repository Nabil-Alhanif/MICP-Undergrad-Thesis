#import "../../template/globals.typ": *
#import "@preview/metalogo:1.2.0": LaTeX


#chapter-summary[
]
= Culture Media Composition

== Carbon Balance on Low-Cost Media

#pagebreak()
== Composition of Trace Element <app:trace-element-composition>
Trace elements follows the composition defined by Lapierre et al. @lapierreRevealingNutritionalRequirements2020. Iron stock solution is added at 5 mL/L, while micronutrient stock solution is added at 50 mL/L.

#figure(
    table(
        columns: (1fr, 1fr, 1fr),
        align: (left, left, left),
        inset: 0.5em,
        toprule(),
        table.header(
            [*Compound*],
            [*Stock Concentration (g/L)*],
            [*Final Concentration (g/L)*],
        ),
        midrule(),

        [#ch("FeCl3 . 6H2O")], [1], [0.005],

        [#ch("FeCl2")], [1], [0.005],

        bottomrule(),
    ),
    caption: [Composition of Iron Stock Solution],
) <tab:iron-stock-composition>

#figure(
    table(
        columns: (1.2fr, 1fr, 1fr),
        align: (left, left, left),
        inset: 0.5em,
        toprule(),
        table.header(
            [*Compound*],
            [*Stock Concentration (g/L)*],
            [*Final Concentration (g/L)*],
        ),

        midrule(),

        [#ch("MgCl2 . 6H2O")], [8.54], [0.427],
        [#ch("MnSO4 . 4H2O")], [0.56], [0.028],
        [#ch("ZnSO4 . 7H2O")], [0.18], [0.009],
        [#ch("CoSO4 . 7H2O")], [0.085], [0.004],
        [#ch("CuSO4 . 5H2O")], [0.08], [0.004],
        [#ch("(NH4)6Mo7O24 . 4H2O")], [0.06], [0.003],
        [#ch("NiCl2 . 6H2O")], [0.2], [0.010],
        [EDTA], [0.2], [0.010],

        bottomrule(),
    ),
    caption: [Composition of Micronutrient Stock Solution],
) <tab:micronutrient-stock-composition>


== DON'T FORGET TO COMMENT THIS LATER!!!
#bibliography("../../references.bib")
