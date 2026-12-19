#import "../../template/globals.typ": *
#import "@preview/metalogo:1.2.0": LaTeX


#chapter-summary[
]
= Culture Media Composition

== Carbon Balance on Low-Cost Media <app:carbon-balance-calcs>
Ideally, media composition is balanced by their chemical oxygen demand (COD) @williamsOptimizationGrowthMedium2016. However, as COD measurement hasn't been done in this thesis, the preliminary medium design is dictated by carbon balance instead.

Unfortunately, I wasn't able to find a reliable source for the atomic composition of LB media. So, balance is only done for the low-cost media. @tab:low-cost-media-atomic-composition below lists atomic composition of low-cost media compounds.

#figure(
    table(
        columns: (0.8fr, 1.2fr, 1fr, 0.5fr),
        align: (left, center, center, center),
        inset: 0.5em,
        toprule(),
        table.header(
            [*Compound*], [*Atomic Composition*], [*Carbon Wt%*], [*Source*]
        ),
        midrule(),

        [Molasses],
        [#ch("C30 H_$93.78$ O_$46.90$")],
        [22.37],
        [@dirbebaThermalConversionCharacteristics2021],

        [Hay], [N/A], [42.2], [@lisyCharacteristicPropertiesAlternative2020],

        [Yeast extract],
        [#ch("CH_$1.613$ O_$0.557$ N_$0.158$")],
        [N/A],
        [@vonstockarDoesMicrobialLife1999],

        bottomrule(),
    ),
    caption: [Composition of Iron Stock Solution],
) <tab:low-cost-media-atomic-composition>

For yeast extract, it is assumed that other atomic compositions are negligible. Based on this assumption, carbon wt% can be calculated with @eq:carbon-wt-percent, giving a value of 48.51%.
$
    "Carbon wt%" = ("MW"_"carbon" times N_"carbon")/(sum "MW"_i times N_i)
$ <eq:carbon-wt-percent>

=== Hay Leachate Media
The hay leachate media is a mix of method done by @robertsonExperimentalStudiesCellular1921 and ATCC 1330 HI-LY broth: 50 g/L hay and 0.1 g/L yeast extract. It is assumed that 50% of total hay nutrients are extracted @burdloffImprovedProceduresExtraction2001.

$
    "Hay Carbon (g/L)" & = "C (wt%)" times M times 0.5 \
                       & = 42.2% times 50 "g/L" times 0.5 \
                       & = 10.55 "g/L"
$
$
    "Yeast Carbon (g/L)" & = "C (wt%)" times M \
                         & = 48.51% times 0.1 "g/L" \
                         & = 0.04851 "g/L"
$
$
    "Total Hay Leachate Carbon (g/L)" & = "Hay Carbon (g/L)" + "Yeast Carbon (g/L)" \
                                      & = 10.55 "g/L" + 0.4851 "g/L" \
                                      & = 10.6 "g/L"
$

This is used as the target carbon content for molasses media.

=== Molasses Media
Molasses media contains 20 mL/L molasses @zhaoComparativeStudyDustsuppression2026. This needs to be converted into mass concentration. It is known that molasses has a specific gravity of 1.41 @caldwellMolassesFeeds2001. This corresponds to a mass concentration of 28.2 g/L.
$
    "Molasses Carbon (g/L)" & = "C (wt%)" times M \
                            & = 22.37% times 28.2 "g/L" \
                            & = 6.31 "g/L"
$

If the media is made with pure molasses, it will have 4.29 g/L less carbon compared to hay leachate media. Thus, yeast extract is used to compensate this.

$
    "Yeast Extract Conc. (g/L)" & = "Required Carbon (g/L)" / "C wt%" \
                                & = (4.29 "g/L") / 48.51% \
                                & = 8.84 "g/L"
$

Calculations above provides the final media composition as was listed in @tab:low-cost-media-comp.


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

/*
== DON'T FORGET TO COMMENT THIS LATER!!!
#bibliography("../../references.bib")
*/
