#import "../template/globals.typ": *
#import "@preview/metalogo:1.2.0": LaTeX


#chapter-summary[
]

= Proposed Method

Based on the objectives outlined before, I proposed a three-phase project: growth and media study, cementation design, and concrete testing.

== Phase 1: Growth and Media Study
The first phase of this project focuses on the biology: studying bacterial growth characteristics in low-cost industrial media. This phase works towards objective 1.

=== Bacterial Strains
Three bacterial groups are studied. The first is pure _S. pasteurii_ that has been cultivated in the Baldwin's Lab before. The other two are environmental samples collected from the Highland Valley Copper Mine.

_S. pasteurii_ serves as the model organism, providing baseline numbers for biocementation. The environmental samples are chosen as we want our bacteria to resemble the bioforms of their intended application site; in this case, the Highland Valley Copper Mine tailings.

=== Medium Design
As previously explained, local, easily accessible industrial media are preferred because they reduce procurement and transport costs. In British Columbia, molasses and hay are promising components for industrial media.

Molasses is a common by-product of the sugar industry. One sugar company with a refinery in BC is Rogers Sugar Inc., which reported the sale of molasses as a by-product of cane refining activities @FinancialReportQ4. Molasses is chosen as an industrial medium as it has previously been used in MICP applications, notably by Zhao et al. @zhaoComparativeStudyDustsuppression2026.

The second main media composition is hay leachate. In 2016, BC's hay farmlands amounted to 348,000 ha @ferencecompanyconsultingltdBCForageAction. Furthermore, spoiled hay and silage are categorised as common agricultural feedstock by the BC Ministry of Agriculture and Food @Factsheet2Agricultural2025. In the literature, the use of hay as a growth medium is rarely discussed. While a standard recipe for hay infusion agar and broth exists (ATCC 320 & 1330), the former appears to be based on a much older paper by Robertson in 1921 @robertsonExperimentalStudiesCellular1921. Therefore, this represents a gap in the literature that is relevant to agricultural waste production in BC.

A third low-cost media component used is bakery yeast extract. This will provide micronutrients and amino acids to the culture. Bakery yeast extract has successfully been used to grow urealytic bacteria by Omoregie et al. @omoregieLowcostCultivationSporosarcina2019. Thus, it can be utilised in this study.

Lastly, Luria-Bertani broth at pH 7 is used as the baseline media control. Detailed medium composition is listed in @tab:low-cost-media-comp below. Note that bakery yeast extract is used in the molasses medium to balance the carbon content of the hay leachate medium. The required composition is currently calculated based on stoichiometry, as detailed in @app:carbon-balance-calcs, but will later be replaced by chemical oxygen demand @williamsOptimizationGrowthMedium2016.

/*Note that bakery yeast extract is used to balance the carbon content of molasses and hay leachate medium based on stoichiometry \<APPENDIX>; .*/

#figure(
    table(
        columns: (1fr, 1fr),
        align: (left, left),
        inset: 0.5em,
        row-gutter: 0.2em,
        toprule(),
        table.header([*Name*], [*Composition*]),

        midrule(),

        [Luria-Bertani (Miller Composition)],
        [
            - 5 g/L lab-grade yeast extract
            - 10 g/L #ch[NaCl]
            - 10 g/L tryptone
        ],

        [Molasses medium],
        [
            - 2% v/v molasses @zhaoComparativeStudyDustsuppression2026
            - 8.84 g/L bakery yeast extract
        ],

        [Hay leachate medium],
        [
            - 50 g/L hay, boiled and strained @robertsonExperimentalStudiesCellular1921
            - 0.1 g/L bakery yeast extract (ATCC 1330)
        ],

        bottomrule(),
    ),
    caption: [Composition of Media Studied in this Project],
) <tab:low-cost-media-comp>

==== Additional Growth Medium Composition
In addition to the main media composition listed in @tab:low-cost-media-comp above, the following will be added to all media to promote growth and cellular activity:

- Iron, 5 mL/L @lapierreRevealingNutritionalRequirements2020
- Micronutrients, 50 mL/L @lapierreRevealingNutritionalRequirements2020
- #ch[K2HPO4], 1.7 g/L @lapierreRevealingNutritionalRequirements2020
- Urea, 20 g/L @EvaluationMicrobiallyInduced2026@lapierreRevealingNutritionalRequirements2020

Full composition of trace elements (iron and micronutrients) is listed in @app:trace-element-composition. Note that in a mine tailings environment, trace elements are provided by metals in the environment.

=== Growth Characterisation
Before growth characterisation can begin, each bacterial group will be passaged at least three times to ensure adaptation.

Growth characterisation will be done based on a full factorial design, made with PyDOE 1.8.0 @tisimstPydoePydoeV1802026. With three bacterial groups and three media compositions, 9 distinct samples are planned. Triplicates will be used, for a total of 27 samples.

Growth measurements will be done via OD600 readings by an automated microplate reader. Growth characteristics will then be calculated and plotted based on the Michaelis-Menten Model @shulerEnzymes2017.

=== Urease Activity
To ensure culture viability for MICP application, urease activity needs to be measured. Currently, two methodologies exist to measure urease activity.

==== Conductivity Reading
This method is based on the work of Whiffin @whiffinMicrobialCaCO3Precipitation2004. Cell culture is mixed with urea to a final urea concentration of 1.5 M, and the change in conductivity is measured over 5 minutes. Literature sources suggest that the conductivity reading should increase due to ammonium and carbonate ions produced by urea hydrolysis @omoregieBioprecipitationCalciumCarbonate2021. Urease activity can then be calculated by multiplying the change by the calibration curve slope.

==== Colourimetry
The second method utilises colourimetry with Christensen's Agar. In this method, cultures are transferred to a microplate and covered with agar before incubation and measurement over the next hour @cuiQuantitativeHighthroughputUrease2022. While this method is less popular than conductivity reading, it has the advantage of being high-throughput.

== Phase 2: Cementation Design
//Phase 2 focuses on the precipitation and cementation side of this project.

//=== Cementation Solution
Phase 2 aims to optimise the cementation solution using a central composite design, implemented with PyDOE 1.8.0 @tisimstPydoePydoeV1802026. Urea and #ch[Ca2+] concentrations are varied between 0.05 M and 0.5 M each, in accordance with the literature. A buffer solution of 10 g/L #ch[NH4Cl] and 2.12 g/L #ch[NaHCO3] is used to stabilise pH @alqabanyFactorsAffectingEfficiency2011.

In this experiment, 20 mL of concentrated culture (OD600 \~ 10) containing compounds defined above is incubated at 27$degree$C on a shaker for 7 days. After treatment, solutions are filtered through a 40 $mu$m microfilter and dried for 2 days. After drying, the mass of retentate is recorded, followed by a 1 M HCl acid wash to dissolve calcite precipitates. The retentate is dried for another 2 days before reweighing. The change in mass before and after the acid wash is the #ch[CaCO3] content @zhaoComparativeStudyDustsuppression2026.

== Phase 3: Concrete Testing
The final phase focuses on the treatment of soil samples and analysis of the cemented samples.

Two application methods are used: injection and surface percolation + fibre pre-mixing. Injection serves as the baseline, while surface percolation + fibre pre-mixing is the tested application method. For pre-mixing, hay fibres will be incorporated into the mix. Before mixing, hay fibres are pre-treated with culture to induce bacterial nucleation, following the procedure described by Chauhan et al. @chauhanTensileStrengthEnhancement2026. The cementation solution is based on the best result from Phase 2.

Soil samples will be formed in 50 $times$ 100 mm cylinders made of PVC pipe or 3D printed @choiMethodsCalciumCarbonate2017. The treatment will be applied for three weeks, in accordance with the literature. After treatment, the compression strength of the samples will be measured, followed by calcite quantification using the acid-wash method described above. The compression testing procedure will follow either a concrete or soil testing standard, to be determined based on post-treatment characteristics @chauhanTensileStrengthEnhancement2026.

Three application methods will be used for each bacterial group, as defined below. To reduce the required sample amount, only the best low-cost media from Phase 1 is used in this stage.
1. LB media, injection without fibre //; serves as baseline
2. LB media, percolation + fibre premix //; baseline media with new application method
3. low-cost media, percolation + fibre premix //; low-cost media with new application method

/*
Real world MICP applications generally consists of four steps: culture cultivation, culture injection or application, urease-catalysed calcium carbonate precipitation, and excess ammonium chloride extraction @BioMediatedGroundImprovement. Based on these four steps and the objectives outlined above, I propose a two-phase experimental design: growth and media study, followed by cementation design and concrete testing.

== Phase 1: Growth and Media Study
The first phase of this experimental design is focused on the growth characteristic of the bacteria of interests. As part of this phase, four different carbon source are also compared. The aim of this phase is to gain understanding of S. pasteurii, E1, and E2 growth characteristics to optimise the cementation design in terms of materials, costs, and scheduling. For example, knowing culture growth rate and lag time will allow for better scheduling (when to do what step) while precipitation yield can provide baseline on required volume culture for specific cementation target.

Insights on cost optimisation are gained from comparative studies of different carbon sources. These carbon sources are: LB, molasses, corn steep liquor, and hay fermentate. By studying and comparing growth rate in four carbon sources, I intend to do a rough economic analysis comparing media-related cost for the targeted cementation result. As was explained in \<LITERATURE REVIEW>, cost is one of the main challenges in scaling up MICP applications @BioMediatedGroundImprovement@achalBiomineralizationSustainableConstruction2015.
*/

/*
What to write: 

    First phase is on characterising the bacteria: 

        What kind of bacteria is it? -> gram staining 

        Growth characteristic on different media composition 

        Urease activity from different media composition 

        Calcite precipitation on different media composition 

            And different cementation solution, to test on what would work best 

    Second phase is on cementation design and application 

        Incorporating fibres into the soil mix 

            Strengthen final concrete block 

            Nuclei for bacteria to grow, to hopefully be more uniform 

        Designing a curing setup that allows for wet curing without requiring a lot of media, and is one that’s scalable 

        Compare traditional submerging method with the new curing chamber setup 

        Do analysis on: 

            CaCO3 level in concrete block vs amount of media used 

                Get economical sense on how it is 

            Concrete strength: 

                Compression 

                Tensile 

        Maybe do SEM to see how well dispersed the calcifications are 
*/

/*
== DON'T FORGET TO COMMENT THIS LATER!!!
#bibliography("../references.bib")
*/
