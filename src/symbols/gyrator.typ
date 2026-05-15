#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import cetz.draw: anchor, arc, line, set-style
#import "/src/symbols/wire.typ": wire

#let gyrator(name, node, ..params) = {
    assert(params.pos().len() == 0, message: "gyrator supports only one node")

    // Drawing function
    let draw(ctx, position, style) = {
        interface((-style.width / 2, -style.height / 2), (style.width / 2, style.height / 2), io: true)

        anchor("A1", (-style.width / 2 - style.padding, style.height / 2))
        anchor("A2", (-style.width / 2 - style.padding, -style.height / 2))
        anchor("B1", (style.width / 2 + style.padding, style.height / 2))
        anchor("B2", (style.width / 2 + style.padding, -style.height / 2))

        anchor("text", (0, style.height / 2))

        wire("A1", (-style.width / 2, style.height / 2), (-style.width / 2, -style.height / 2), "A2")
        wire("B1", (style.width / 2, style.height / 2), (style.width / 2, -style.height / 2), "B2")

        set-style(stroke: style.stroke)
        arc((-style.width / 2, 0), radius: style.height / 6, start: 90deg, stop: -90deg, anchor: "chord-center", fill: style.fill)
        arc((style.width / 2, 0), radius: style.height / 6, start: 90deg, stop: 270deg, anchor: "chord-center", fill: style.fill)
    }

    // Constructor call
    symbol("gyrator", name, node, draw: draw, ..params)
}
