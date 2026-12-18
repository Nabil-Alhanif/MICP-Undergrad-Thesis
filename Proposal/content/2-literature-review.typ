#import "../template/globals.typ": *
#import "@preview/metalogo:1.2.0": LaTeX


#chapter-summary[
]

= Literature Review

== Biocemnetation
Biocementation is the process in which calcium carbonate is formed or deposited on a surface, aggregating sandy particulates into larger, coarser clumps @achalBiomineralizationSustainableConstruction2015@BioMediatedGroundImprovement@imranDurabilityImprovementBiocemented2022. In nature, biocementation often occurs along the beachfront, /*where bacterial activities causes calcium carbonate precipitation, */slowly transforming sand into sandstone and other beach rocks @daryonoShallowCoastalCarbonate2023.

Biocementation pathway is divided into two type: biologically controlled mineralisation (BCM) and biologically induced mineralisation (BIM) @achalBiomineralizationSustainableConstruction2015.

=== Biologically Controlled Mineralisation
Biologically controlled mineralisation (BCM) involves the direct participation of microbes. It can happen both extra- or intracellularly. Extracellular BCM uses a macro-molecular matrix outside the cells for mineralisation, while intracellular BCM uses specialised vesicles. This entire process is controlled by cellular activities, deciding on nucleation, growth, morphology, and the final location of mineralisation @achalBiomineralizationSustainableConstruction2015.

/*
Biologically controlled mineralisation (BCM) can happen both extra- or intracellularly. For extracellular BCM, a macro-molecular matrix outside the cell became the site of mineralisation. This matrix can either be proteins, polysaccharides, or glycoproteins @achalBiomineralizationSustainableConstruction2015.

On the other hand, for intracellular BCM, specialised vesicles inside the cell serves as the site of mineralisation. This process is controlled by cellular activities, deciding on nucleationg, growth, morphology, and the final location of mineralisation @achalBiomineralizationSustainableConstruction2015.
*/

=== Biologically Induced Mineralisation
Contrary to BCM, biologically induced mineralisation happens as the by-product of cell activities as metabolic products reacts with ions or compounds in the surrounding environment @achalBiomineralizationSustainableConstruction2015. Several different bacterial groups participates in BIM, with nitrogen-cycle bacteria being the most popular.

/*
Contrary to BCM, biologically induced mineralisation (BIM) happens when cell metabolic products reacts with ions or compouns in the surrounding evnrionment @achalBiomineralizationSustainableConstruction2015. Whereas BCM occurs as a direct product of cell activity, BIM thus then occur as a by-product of the cell activity. It is however, still closely related to the cell's activity. Several different example exists for BIM, namely photosynthetic microbes, sulphate reducing bacteria, and nitrogen-cycle bacteria. The third group is of the most interest as they're most often used for MICP.
*/

== Microbially Induced Calcite Precipitation
Microbially induced calcite precipitation (MICP) is a type of BIM, in which precipitation is induced and controlled by microbial enzymes. The most commonly used enzyme for MICP is urease, with mechanism shown in @fig:micp-mechanism. Reactions involved in MICP are as follows:

#reaction[
    #ch("CO(NH2)2 + H2O -> 2NH3 + CO2")
] <rxn:hydrolysis-urea>
#reaction[
    #ch("NH3 + H2O -> NH4+ + OH-")
] <rxn:ammonia-equilibrium>
#reaction[
    #ch("CO2 + OH- -> HCO3-")
] <rxn:bicarbonate-formation>
#reaction[
    #ch("Ca2+ + HCO3- + OH- -> CaCO3 + H2O")
] <rxn:calcite-precipitation>
#reaction[
    #ch("CO(NH2)2 + 2H2O + Ca^2+ -> CaCO3 + 2NH4+ + 2OH-")
] <rxn:micp-overall>

In MICP, urease catalyses the hydrolysis of urea into ammonia and carbon dioxide as shown in @rxn:hydrolysis-urea. The overall reaction is shown in @rxn:micp-overall, requiring one mole of urea and calcium ion to produce one mole of calcium carbonate. As MICP relies on urease to work, ureolytic (urease-producing) bacteria are required. While many urealytic bacterial strain exists, _Sporosarcina pasteurii_ is the most common and serves as model organism @rajasekarMICPPotentialSustainable2021@carterMicrobiallyInducedCalcium2023.

#figure(
    image(
        "../assets/full-micp-mechanism.png",
    ),
    caption: [Overall ureolytic MICP mechanism. Adapted from @dejongBiomediatedSoilImprovement2010, made in BioRender.],
) <fig:micp-mechanism>


/*
Calcite is a major crystalline structural polymorphs of CaCO3, alongside aragonite and vaterite. In MICP, calcite precipitation is induced and controleld by microbial enzymes, for example, urease.

Urease is the first enzyme to be crystallised and is shown to contain nickel @natarajanKineticStudyEnzyme1995. It’s main chemical function is to catalyse the hydrolysis of urea into carbon dioxide and ammonia. The mechanism of ureolysis-driven MICP is described below:

MICP processes uses ureolytic bacteria, that is, bacteria that can produce the enzyme urease. Many ureolytic bacteria exists and have been tested and used in MICP process before. This is listed below in <TABLE>. The most common bacteria to be used in MICP is Sporosarcina pasteurii, previously known as Bacillus pasteurii.

\<ADD TABLE LISTING DIFFERENT UREOLYTIC BACTERIAS>
*/

== Factors Affecting MICP
The precipitation rate and effectiveness of MICP is affected by several different factors @mujahStateoftheArtReviewBiocementation2017.

=== Bacterial Type
While many urealytic bacteria exists, they came from a diverse set of environments. As a result, each bacteria might have specific environmental needs or preferences, affecting their growth rate and activity @rajasekarMICPPotentialSustainable2021. This is why local bacteria are often preferred; they would have adapted to the environment, growing faster and being more active. The logistics of using local bacteria could also be simpler, requiring less permits than transporting bacteria from one region to another @dejongBiogeochemicalProcessesGeotechnical2013a.

=== Cementation Solution
As was shown in @rxn:micp-overall, urea and calcium ions are required for MICP application, with its efficiency believed to be affected by their concentrations @mujahStateoftheArtReviewBiocementation2017. Furthermore, while the chemical reaction itself is equimolar, the applied concentration of urea and #ch[Ca2+] is not necessarily equimolar and there are currently no consensus of which one, if any, should be at a higher concentration than the others.

The concentration of cementation solution also affects nucleation sites. Al Qabany et al found that calcite precipitation at lower urea and #ch[Ca2+] are more uniform compared to higher concentration @alqabanyFactorsAffectingEfficiency2011. This is likely due to precipitation speed; at higher concentration, small amount of nucleus forms quickly, attracting precipitates to aggregate around them. On the other hand, nucleus formation is slower at lower concentration, allowing it to get more dispersed before aggregating @okwadhaOptimumConditionsMicrobial2010.

=== pH
Soil pH level is an important parameter that influences a wide range of soil parameters and processes. Microbial growth and enzymatic activity are among those influenced by pH @mosleySoilPHTechniques2024. While the soil pH has a global average of 6.36, mine tailing pH are usually slightly acidic, and can range between 4 to 8 @shengoReviewPracticesManagements2021.

As pH affects microbial growth and activity, it is important to consider this factor during MICP application. In case of _S. pasteurii_, its maximum growth rate is observed at pH 9 and diminishes above pH 11 @okwadhaOptimumConditionsMicrobial2010@lapierreRevealingNutritionalRequirements2020@seifanNewInsightsRole2017. The same is also observed for urease activity with an optimum pH of 8.5 @omoregieLowcostCultivationSporosarcina2019.

Interestingly, literature sources describes a self-balancing pH mechanism during MICP. For example, Omoregie et al grew _S. pasteurii_ in medium with different initial pH, ranging from 5 to 11. They found that the final pH value of their cultures post-MICP are within 9 - 9.5, around the optimum range for _S. pasteurii_ growth. It does, however, still have an effect on the final optical density and urease activity of the cultures @omoregieLowcostCultivationSporosarcina2019.

=== Temperature
Temperature is another important factor that affects microbial growth, urease activity, and nucleation site. Bacteria tends to go dormant at low temperature, while high temperature both denatures urease and potentially kills the bacteria.

For MICP, _S. pasteurii_ and urease activity are optimum around 25 - 35 $degree$C @okwadhaOptimumConditionsMicrobial2010@rajasekarMICPPotentialSustainable2021@omoregieExperimentalOptimisationVarious2017. In particular, urease activity declines above 35$degree$C and denatures completely above 60$degree$C @alqabanyFactorsAffectingEfficiency2011@rajasekarMICPPotentialSustainable2021. This is important as most Canadian mines are operating in the North, and are thus subjected to cold climates @halabiAddressingSpecificSafety2022.

== Challenges
One of the main challenges for large scale MICP application is cost. Growing bacteria isn't necesssarily cheap; common lab grade media can range from USD 1.5 to over than USD 130 per litre @omoregieLowcostCultivationSporosarcina2019. For MICP, Abharian and Sadrekarimi posted the price of almost 2300 CAD per $"m"^3$ @abharianDevelopmentLowcostMICP2026. Another cost component is trucking and transport. Most mines in Canada are located in remote area, making trucking and transport of materials expensive @omoregieLowcostCultivationSporosarcina2019. As a result, utilising low cost media and readily available materials close to the mining site is necessary to reduce the associated cost of MICP.

/*
The scalability of current application method is also a challenge. Field tests of up to 100 m$""^3$ biocementation has been reported @BioMediatedGroundImprovement. However, 
*/

/*
=== Engineering Considerations for MICP
The precipitation rate and effectiveness of MICP is affected by several different factors @mujahStateoftheArtReviewBiocementation2017. For engineering applications, these factors must be assessed and considered before implementing a solution.

==== Bacterial Type


==== Cementation Solution

==== pH

==== Temperature
*/

//=== Challenges


== Engineering Design of MICP
Based on the factors and mechanism discussed earlier, several key engineering designs can be made for MICP.

=== Medium Design
Growth media are divided into two types: defined and complex media. Defined media contains specific amounts of pure compounds with known chemical compositions, while complex media contains natural compounds whose specific composition isn't exactly known @shulerOverviewBiologicalBasics2017. Regardless of their types, growth media contains macronutrients such as carbon, nitrogen, potassium, and phosphorus, and micronutrients such as iron (trace elements).

The specific design of growth media is highly relevant to the bacterial culture as it will dictate how fast and how active the culture grows. For example, different carbon sources can be used to optimise for the bacteria's metabolism, while certain trace elements can be added or omitted as necessary.

One of the most definitive source for _S. pasteurii_ nutritional requirement is the work done by Lapierre et al. They investigated _S. pasteurii_ growth and activity in different defined media composition, removing one compound at a time to see it's impact. They found that trace elements, #ch[K2HPO4], vitamins, and several amino acid groups are crucial in its growth @lapierreRevealingNutritionalRequirements2020.

Medium design is also relevant to cost. Different media will have different associated costs depending on what compounds are included. For example, Luria-Bertani broth containing yeast extract costs around 4 USD, while brain-heart infusion broth containing brain and heart tissue can cost more than 130 USD @omoregieLowcostCultivationSporosarcina2019. Regarding complex and defined media, complex media tends to be cheaper @shulerOverviewBiologicalBasics2017.

In order to minimise medium-associated costs, many researchers have look into alternative low-cost complex media. By using industrial grade media, Abharian and Sadrekarimi reported a nearly 90% cost reduction -- from 2300 CAD to 267 CAD per metre$""^3$ @abharianDevelopmentLowcostMICP2026. Several low cost medium design is tabulated in @tab:low-cost-media-litrev below. While low-cost media has been a topic of interests, many papers did not report their medium cost.

#figure(
    table(
        columns: (1.5fr, 1fr, 1fr),
        align: (left, center, center),
        inset: 0.5em,
        toprule(),
        table.header([*Carbon Source*], [*Amount*], [*Cost*]),

        midrule(),

        [Food-grade yeast extract @omoregieLowcostCultivationSporosarcina2019],
        [15 g/L],
        [USD 0.27],

        [Bakery yeast extract @abharianDevelopmentLowcostMICP2026],
        [40 g/L],
        [USD 39 / m$""^3$],

        [Molasses @zhaoComparativeStudyDustsuppression2026],
        [2% v/v],
        [USD 0.66 / kg @vallevargasDesignAgroindustrialByproductsbased2024],

        [Lactose mother liquor @achalLactoseMotherLiquor2009],
        [10% v/v],
        [Not Reported],

        bottomrule(),
    ),
    caption: [Comparison of low-cost medium design reported in literature],
) <tab:low-cost-media-litrev>

/*
- Talk about why medium design is important in cell culture
- How it would affect large scale productions, and what considerations must be considered
- Discuss the nutritional requirement for MICP -> Lapierre’s paper and describe why each of those is important
- Discuss and compare what other people have said about medium design for MICP
*/

=== Cementation Condition
Cementation condition revolves around how calcite is precipitated and how certain parameters can be manipulated to impact precipitation. The most important parameter in cementation condition is the concentration of urea and #ch[Ca2+].

In literature, different concentration of urea and #ch[Ca2+] have been studied. A common concentration is 0.5 M, corresponding to 30 g/L urea and 55 g/L respectively @imranDurabilityImprovementBiocemented2022@zhaoComparativeStudyDustsuppression2026@liangSustainableReinforcementMarine2026. Concentration as low as 25 mM has also been studied @achalLactoseMotherLiquor2009@okwadhaOptimumConditionsMicrobial2010. Generally, a higher amount of urea and #ch[Ca2+] will results in a more abundant, but less uniform, calcite precipitation @okwadhaOptimumConditionsMicrobial2010@alqabanyFactorsAffectingEfficiency2011.

Another consideration for cementation condition is the effect of pH. During MICP, pH level of the cementation solution tends to increase to slightly acidic due to the release of ammonium and hydroxide ions following urea hydrolysis. This relates to the pH self-balancing mechanism possessed by urealytic bacteria @omoregieLowcostCultivationSporosarcina2019. Alkaline pH also favours the precipitation of calcite @alqabanyFactorsAffectingEfficiency2011. As a result, buffer solutions are required to maintain pH at a specific level. In this regard, 10 g/L #ch[NH4Cl] with 2.12 g/L #ch[NaHCO3] have been used in literature @okwadhaOptimumConditionsMicrobial2010@alqabanyFactorsAffectingEfficiency2011.

Finally, regarding treatment period, soil samples are treated for 14 - 21 days @imranDurabilityImprovementBiocemented2022@chauhanTensileStrengthEnhancement2026, while liquid samples are incubated between 5 - 7 days @zhaoComparativeStudyDustsuppression2026@seifanNewInsightsRole2017.
/*
- Ca2+ & urea is very important for MICP
- Discuss what the ratio of Ca2+ to urea means, and how people have been varying this
- Discuss the impact of varying Ca2+ & urea level, and what people have observed
- Discuss additional components that could be added into the cementation condition
- Add a table comparing different concentration & ratio and its results
*/

=== Application Method
Currently, three different application method exists: injection, surface percolation, and pre-mixing method.

==== Injection Method
Injection is the most common MICP application method and have been used from 50 mL samples up to large scale field testing @imranDurabilityImprovementBiocemented2022@dejongBiomediatedSoilImprovement2010. In its application, bacterial culture and cementation solution are injected through soil sample until saturation. Liquid cover containing culture media is then maintained throughout the treatment period @harkesFixationDistributionBacterial2010@imranDurabilityImprovementBiocemented2022. The rate and uniformity of precipitation are controlled by the injection flowrate @alqabanyFactorsAffectingEfficiency2011. Disadvantage of this method is the difficulty in ensuring proper saturation and the heavy machinery required to achieve this at a large scale @mujahStateoftheArtReviewBiocementation2017.

==== Surface Percolation Method
Surface percolation is done by spraying or trickling bacterial culture and cementation solution onto the soil surface. Saturation is achieved by the free-draining of water movement, and thus not rely on heavy machinery. However, the effectiveness of this method depends on the infiltration rate and permeability of the soil. While cementation has been achieved up to 2 m deep, it is limited to 1 m deep for fine grained soils @mujahStateoftheArtReviewBiocementation2017.

==== Pre-Mixing Method
The last method aims to solve the issue of culture saturation by pre-mixing bacterial culture and cementation solution with the soil until homogeneity is achieved. Despite this, it is not preferred for field application due to the disturbances it causes to the local soil @mujahStateoftheArtReviewBiocementation2017.

Recently, a new devleopment is taking place on the pre-mixing method: the inclusion of fibres. In regular concrete, fibres, meshes, or wirings are often used to provide structural integrity and increase concrete's tensile strength. This is important as while concrete is strong in compression, it is less strong in tensile. Fibres also mitigates the propagation of micro-cracks by distributing load @raiApplicationsPropertiesFibre2014.

For MICP, the inclusion of fibres serves an additional purpose; it provides a nucleation site for bacteria and calcite precipitation. Once mixed with soil, precipitation forms between the fibres and soil, improving anchorage and lateral confinement due to the random distribution of fibres @chauhanTensileStrengthEnhancement2026.

==== Scalability
Finally, it is important to discuss scalability of the different method. Out of the three describes above, the injection method has been used at the largest scale. However, its dependence on heavy machinery and the required water cover can hinder its application on large mine tailing site.

On to the next two, modern mine tailing management are already using mixer to add flocculant into their tailings and are using sprinklers in the tailing field @martinezReutilizationRecyclingReprocessing. This is very similar to surface percolation method (sprinkler) and pre-mixing method (mixer), opening the possiblity to incorporate MICP into current tailing management practices without much equipment change.

/*
- Discuss the injection method in details; add diagram on how it is done
- Discuss the percolation method -> spraying
- Discuss the premixing method
- Discuss its relation to the wet-curing method commonly used for concrete
- Discuss the addition of fibres into the solution
- Discuss an assembly to do percolation + premixing
*/

== DON'T FORGET TO COMMENT THIS OUT LATER!!!
#bibliography("../references.bib")
