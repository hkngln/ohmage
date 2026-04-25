#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import cetz.draw: set-style, line

/// Battery symbol to use inside a circuit
///
/// - name (str): symbole unique identifier
/// - node (coordinate): symbol position coordinates
/// - cells (int): number of battery cells
/// -> content
#let battery(name, node, cells: 2, show-polarity: false, ..params) = {
    assert(cells >= 1, message: "cells must be at least 1")

    // Drawing function
    let draw(ctx, position, style) = {
        let width = style.distance * (cells * 2 - 1)
        interface((-width / 2, -style.plus.width / 2), (width / 2, style.plus.width / 2), io: position.len() < 2)

        for i in range(cells * 2, step: 2) {
            line((-width / 2 + style.distance * i, -style.plus.width / 2), (rel: (0, style.plus.width)), stroke: style.plus.stroke)
            line((-width / 2 + style.distance * (i + 1), -style.minus.width / 2), (rel: (0, style.minus.width)), stroke: style.minus.stroke)
        }
        if show-polarity {
            set-style(stroke: ctx.style.zap.sign.stroke)
            line((-width / 2 - style.polarity.padding.at(0) - style.sign.size, (style.plus.width / 2 + style.polarity.padding.at(1)) * style.polarity.side), (rel: (0, 2 * style.sign.size)))
            line((rel: (style.sign.size, -style.sign.size)), (rel: (-2 * style.sign.size, 0)))
            line((width / 2 + style.polarity.padding.at(0), (style.plus.width / 2 + style.polarity.padding.at(1) + style.sign.size) * style.polarity.side), (rel: (2 * style.sign.size, 0)))
        }
    }

    // Constructor call
    symbol("battery", name, node, draw: draw, ..params)
}

#let cell(name, node, ..params) = battery(name, node, ..params, cells: 1)
