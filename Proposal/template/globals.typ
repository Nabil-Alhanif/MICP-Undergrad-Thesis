#import "@preview/physica:0.9.5": *
#import "@preview/equate:0.3.2": *
#import "@preview/unify:0.7.1": *
#import "@preview/chemformula:0.1.3": ch
#import "@preview/lilaq:0.6.0" as lq
#import "@preview/timeliney:0.4.0"

#let reaction(body) = math.equation(
    block: true,
    numbering: n => [Rxn #numbering("1.1", counter(heading).get().first(), n)],
    supplement: none,
    body,
)

#import "@preview/subpar:0.2.2"
#import "@preview/dashy-todo:0.0.2": *
#import "@preview/embiggen:0.0.1": *
#import "@preview/booktabs:0.0.4": *
#import "@preview/hydra:0.6.2": hydra

#let color-main = rgb("#12346c")

#let palette = (
    primary: rgb("#12346c"),
    dark: rgb("#0b2147"),
    accent: rgb("#c28a2c"),
    bg: rgb("#ffffff"),
    card: rgb("#f2f5f8"),
    text-dark: rgb("#202b38"),
    text-body: rgb("#2b3542"),
    text-light: rgb("#627286"),
    border: rgb("#d8e0e8"),
    accent-green: rgb("#2E6B4F"),
    pale-green: rgb("EAF2ED"),
    accent-orange: rgb("#B45309"),
    pale-orange: rgb("#FFF1E6"),
    accent-plum: rgb("6F4E7C"),
    pale-plum: rgb("F1ECF4"),
)

#let uncert = $plus.minus$

// Optional text that is shown on the next chapter title page.
#let chapter-summary-state = state("thesis-chapter-summary", none)
#let chapter-summary(text) = chapter-summary-state.update(text)

#let show-todos = true
#let _dashy_todo = todo
#let todo(..args) = if show-todos { _dashy_todo(..args) } else { [] }

// https://github.com/typst/typst/issues/7424#issue-3645219121
#let sgn(x) = $op("sgn")(#x)$
#let argmin = $op("argmin", limits: #true)$
#let argmax = $op("argmax", limits: #true)$

// https://stackoverflow.com/a/77894083/
#let colorMath(x, color: rgb("#920576")) = text(fill: color)[$#x$]

// https://github.com/typst/typst/issues/2873#issuecomment-2138261314
#let pageref(label) = context [
    #let loc = locate(label)
    #let nums = counter(page).at(loc)
    page~#link(loc, numbering(loc.page-numbering(), ..nums))
]
