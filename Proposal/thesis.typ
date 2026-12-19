#import "template/template.typ": *

#show: thesis.with(
    title: "Biocementation: \nStudy of Low-Cost Medium Design and Method of MICP Application for Mine Tailing Solidification",
    author: (
        name: "Muhamad Nabil Alhanif",
        email: [malhanif\@student.ubc.ca],
        homepage: [#link("https://malhanif.com")],
        orcid: none,
        //orcid: "0000-0000-0000-0000",
    ),
    supervisor: "Dr. Susan Baldwin",
    //supervisor-first: "Prof. Dr. First Supervisor",
    //supervisor-second: "Prof. Dr. Second Supervisor",
    date: datetime(year: 2026, month: 12, day: 18),

    university: "University of British Columbia",
    university-logo: image("assets/UBC-logo.svg", width: 110%),
    organization: "Department of Chemical and Biological Engineering",
    report-type: "Bachelor of Applied Science",

    //abstract-en: include "content/0-abstract.typ",
    //abstract-de: include "content/abstract-de.typ",
)

//#set cite(style: "springer-basic")
#show: booktabs-default-table-style

#outline(depth: 2)

// Content
#show: arabic-numbering.with(reset: true, alternate: true)
#include "content/1-introduction.typ"
#include "content/2-literature-review.typ"
#include "content/3-objectives.typ"
#include "content/4-proposed-method.typ"
#include "content/5-prelim-result.typ"
#include "content/6-conclusions.typ"

// Bibliography
#show bibliography: set heading(numbering: "1")
#bibliography(("references.bib", "references-manual.bib"), style: "vancouver")

// Appendix
#set heading(numbering: "A", supplement: [Appendix])
#counter(heading).update(0)

#set heading(numbering: "A.1", supplement: [Appendix])
#set math.equation(
    numbering: n => numbering(
        "(A.1)",
        counter(heading).get().first(),
        n,
    ),
)
#set figure(
    numbering: n => numbering(
        "A-1",
        counter(heading).get().first(),
        n,
    ),
)
#include "content/appendix/a-culture-media.typ"
#include "content/appendix/b-precipitation.typ"
