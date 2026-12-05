#import "/tests/utils.typ": test
#import "/src/lib.typ": cetz, interface, symbol

#let custom(name, ..params) = {
    let const = (w: 2, h: 1)
    let draw(ctx, position, style) = {
        interface(
            (-const.w / 2, -const.h / 2),
            (const.w / 2, const.h / 2),
            io: position.len() < 2,
        )
        cetz.draw.rect("bounds.north-east", "bounds.south-west", ..style)
    }
    symbol("my-custom-component", name, draw: draw, ..params)
}


// Test symbols
#test({
    custom("custom", (0, 0), (5, 0))
})

// Test global styling
#test({
    cetz.draw.set-style(ohmage: (my-custom-component: (stroke: red)))
    custom("custom", (0, 0), (5, 0))
})

// Test inline styling
#test({
    custom("custom", (0, 0), (5, 0), stroke: blue)
})
