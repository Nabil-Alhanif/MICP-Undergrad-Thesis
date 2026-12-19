#import "../template/globals.typ": *
#import "@preview/metalogo:1.2.0": LaTeX


#chapter-summary[
]

= Preliminary Results
Current work is intended as a proof of concept for the proposed Phases 1 and 2. As such, standard LB media and pure _S. pasteurii_ samples are the main focus.

== Growth Characteristic
Dedicated growth experimentation was done once in November. All three bacterial groups were tested with pH 7 LB media. Cultures were incubated at 30$degree$C and shaken at 150 RPM for 4 hours. OD600 readings were measured with a NanoDrop One (Thermo Fisher Scientific) at 30-minute intervals and plotted in @fig:prelim-growth-rate below.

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

It is observed that _S. pasteurii_ has a longer lag phase compared to the two environmental samples. I hypothesised that this is because the medium was at pH 7, lower than the optimum pH of 9 for _S. pasteurii_. To test this hypothesis, a second trial was conducted with LB at pH 7 and 9 in duplicate. The culture was incubated at 37$degree$C and shaken at 150 RPM for 24 hours.
#let sample-names = (
    /*"Control",*/
    "LB7 (Sample 1)",
    "LB7 (Sample 2)",
    "LB9 (Sample 1)",
    "LB9 (Sample 2)",
)
#let od-replicates = (
    /*(0.00, 0.00, 0.03),*/
    (6.37, 6.61, 6.01),
    (6.06, 6.22, 5.60),
    (0.03, 0.08, 0.07),
    (0.06, 0.01, 0.10),
)
#let od-means = od-replicates.map(replicates => (
    replicates.sum() / replicates.len()
))
#let od-sds = od-replicates.map(replicates => {
    let mean = replicates.sum() / replicates.len()
    let squared-deviations = replicates.map(value => (
        (value - mean) * (value - mean)
    ))
    calc.sqrt(squared-deviations.sum() / (replicates.len() - 1))
})
#let sample-x = range(sample-names.len())

/*
#figure(
    lq.diagram(
        xlabel: [Sample name],
        ylabel: [OD reading],
        width: 100%,
        height: 7cm,
        grid: none,
        xaxis: (ticks: sample-names.enumerate(), subticks: none),
        lq.bar(
            sample-x,
            od-means,
            width: 70%,
            fill: rgb("#4472C4"),
        ),
        lq.plot(
            sample-x,
            od-means,
            yerr: od-sds,
            color: black,
            stroke: none,
            mark: none,
        ),
    ),
    caption: [OD readings by sample. Bars show the mean and error bars show the sample standard deviation (n = 3).],
) <fig:od-screening>
*/

#figure(
    table(
        columns: (0.5fr, 1fr),
        align: (left, center),
        inset: 0.5em,
        toprule(),
        table.header([*Sample*], [*OD600 Reading (AU)*]),
        midrule(),
        ..sample-names
            .enumerate()
            .map(((i, name)) => (
                [#name],
                [#calc.round(od-means.at(i), digits: 3) $uncert$ #calc.round(
                        od-sds.at(i),
                        digits: 3,
                    )],
            ))
            .flatten(),
        bottomrule(),
    ),
    caption: [OD600 of 24 Hours _S. pasteurii_ Culture in LB pH 7 and 9],
) <tab:od-screening-summary>

Interestingly, OD reading at pH 9 is much lower than at pH 7, very close to the blank LB control. As the _S. pasteurii_ had previously been grown in LB at pH 7 in the lab, they seem to have adapted to the lower pH compared to the natural _S. pasteurii_ strain.


== Urease Activity
Urease activity is calculated from conductivity changes measured by a conductivity meter (inoLab, phCond 7200) over 5 minutes. For the first experimental run, 1 mL of cell culture is added to 9 mL of urea solution to a final urea concentration of 1.5 M @whiffinMicrobialCaCO3Precipitation2004. Peculiarly, the conductivity reading decreases after 5 minutes, contrary to what the literature suggests @omoregieBioprecipitationCalciumCarbonate2021. This is shown in @tab:prelim-urease-activity below. Note that this issue was missed for the proposal presentation, and the reported urease activity was calculated from the absolute value of the conductivity change.

#figure(
    table(
        columns: (1.5fr, 1fr, 1.8fr),
        align: (left, center, center),
        inset: 0.5em,
        stroke: none,
        toprule(),
        table.header(
            [*Type*], [*OD600 (AU)*], [*Conductivity Change ($mu$S/cm)*]
        ),
        midrule(),

        [*S. pasteurii*], [0.52 $uncert$ 0.005], [-11 $uncert$ 1],

        [*Environmental sample 1*], [1.35 $uncert$ 0.005], [-70 $uncert$ 10],

        [*Environmental sample 2*], [0.98 $uncert$ 0.005], [-6 $uncert$ 1],

        [*Control*], [0.02 $uncert$ 0.005], [-1 $uncert$ 1],

        bottomrule(),
    ),
    caption: [Preliminary Measurement of Conductivity Change],
)<tab:prelim-urease-activity>

In December, conductivity readings were re-run multiple times using _S. pasteurii_ culture in LB 7 and 9. This time, I recorded the entire duration with a camera and transcribed it to obtain the full conductivity change curve. The volume was also increased to 40 mL, and a concentrated culture was used. One run data for LB 7 is shown in @fig:conductivity-lb7-1.

#let conductivity-csv = csv(
    "../assets/Conductivity Reading Data(LB7-1)_filled.csv",
)
#let conductivity-rows = conductivity-csv.slice(1)
#let conductivity-times = conductivity-rows.map(row => int(row.at(0)))
#let conductivity-values = conductivity-rows.map(row => int(row.at(1)))

#figure(
    lq.diagram(
        xlabel: [Time (s)],
        ylabel: [Conductivity ($mu$S/cm)],
        width: 100%,
        height: 6cm,
        grid: none,
        lq.plot(
            conductivity-times,
            conductivity-values,
            color: rgb("#4472C4"),
            stroke: 2pt,
            mark: none,
        ),
    ),
    caption: [Conductivity reading over time for an LB 7 sample.],
) <fig:conductivity-lb7-1>

The conductivity probe is initially submerged in 30 mL of 2 M urea for baseline measurement. 10 mL concentrated culture (OD600 \~ 12) is then added. This corresponds to the conductivity spike in @fig:conductivity-lb7-1 around 25 seconds. Conductivity quickly drops to 6.32 mS/cm as the solution is mixed and stays in that range for the entire 5 minutes.

Upon further literature review, the conductivity change appears to be in the single-digit $mu$S/cm range @lapierreRevisitingUreaseProduction2024. This proves to be problematic as the conductivity meter I'm using converts the unit to mS/cm above 2000 $mu$S/cm and only reports to the tens of $mu$S/cm. As a result, single-digit changes in $mu$S/cm are not observable.

In light of this, future urease activity measurements will have to be done using the colourimetric method described by Cui et al. @cuiQuantitativeHighthroughputUrease2022. It might also be possible to limit conductivity readings to below 2000 $mu$S/cm by using less media, but this is yet to be tested.

== Calcite Precipitation
In November, cementation solution was tested in 15 mL Falcon tubes with 20% v/v culture, 0.5 M urea, and 0.5 M #ch[CaCl2]. A buffer of 10 g/L NH4Cl and 2.12 g/L NaHCO3 was added to some samples. The solution is left at room temperature without shaking for 1 day before filtering. Unfortunately, although some precipitates are visible along the walls of the tube, the mass of the filtered precipitates is not quantifiable.

In December, the cementation test is repeated with concentrated culture and incubated at 27$degree$C with shaking at 150 RPM for seven days. A much larger amount of precipitate is observed, to the point that it significantly fouls the filters. Currently, these solutions are still being filtered. Pictures of precipitation samples are included in @app:calcite-pictures.

/*
== DON'T FORGET TO COMMENT THIS LATER!!!
#bibliography("../references.bib")
*/
