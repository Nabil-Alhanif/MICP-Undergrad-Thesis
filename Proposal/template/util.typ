// adapted from https://typst.app/universe/package/parcio-thesis

#let setup-numbering(doc, num: "1", reset: true, alternate: true) = {
    let footer = if alternate {
        context {
            let page-count = counter(page).get().first()
            let page-align = if calc.odd(page-count) { right } else { left }
            align(page-align, counter(page).display(num))
        }
    } else {
        auto
    }

    set page(footer: footer, numbering: num)
    if reset { counter(page).update(1) }

    doc
}

#let roman-numbering(doc, reset: true, alternate: true) = setup-numbering(
    doc,
    num: "i",
    reset: reset,
    alternate: alternate,
)
#let arabic-numbering(doc, reset: true, alternate: true) = setup-numbering(
    doc,
    reset: reset,
    alternate: alternate,
)

// Circle outline: position (dx, dy) is the circle's top-left corner
#let marker-circle(dx: 0pt, dy: 0pt, d: 1.2cm, stroke: 2pt) = place(
    top + left,
    dx: dx,
    dy: dy,
    circle(width: d, stroke: stroke + red, fill: none),
)

// Arrow: (dx, dy) is where the TAIL sits; angle rotates it around the tail.
// angle 0deg points right, 90deg points down, -90deg points up.
#let marker-arrow(
    dx: 0pt,
    dy: 0pt,
    angle: 0deg,
    len: 1.8cm,
    stroke: 2.5pt,
    head-len: 0.4cm,
    head-w: 0.4cm,
) = place(
    top + left,
    dx: dx,
    dy: dy,
    rotate(angle, origin: left + horizon, box(width: len, height: head-w, {
        // shaft: ends slightly inside the head so there is no gap or poke-through
        place(left + horizon, line(length: len - head-len + 1pt, stroke: (
            paint: red,
            thickness: stroke,
            cap: "butt",
        )))
        // head: all coordinates positive, tip at the right edge, centered vertically
        place(right + horizon, polygon(
            fill: red,
            stroke: none,
            (0pt, 0pt),
            (head-len, head-w / 2),
            (0pt, head-w),
        ))
    })),
)

