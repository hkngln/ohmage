#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import cetz.draw: set-style, line

/// Battery symbol to use inside a circuit
///
/// - name (str): symbole unique identifier
/// - node (coordinate): symbol position coordinates
/// - cells (int): number of battery cells
/// -> content
#let battery(name, node, cells: 1, ..params) = {
    // Drawing function
    let draw(ctx, position, style) = {
        let width = style.distance * (cells * 2 - 1)
        interface((-width / 2, -style.plus-width / 2), (width / 2, style.plus-width / 2), io: position.len() < 2)

        set-style(stroke: style.stroke)
        for i in range(cells * 2, step: 2) {
            line((-width / 2 + style.distance * i, -style.plus-width / 2), (rel: (0, style.plus-width)))
            line((-width / 2 + style.distance * (i + 1), -style.minus-width / 2), (rel: (0, style.minus-width)))
        }
    }

    // Constructor call
    symbol("battery", name, node, draw: draw, ..params)
}
