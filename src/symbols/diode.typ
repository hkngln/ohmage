#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import "/src/mini.typ": radiation-arrows
#import "/src/symbols/wire.typ": wire
#import cetz.draw: anchor, circle, line, merge-path, polygon, scope, set-style, translate

/// Diode symbol to use inside a circuit
///
/// - name (str): symbole unique identifier
/// - node (coordinate): symbol position coordinates
/// - type ('emitting' | 'receiving' | 'tunnel' | 'zener' | 'schottky'): subvariants of diode
/// -> content
#let diode(name, node, type: none, ..params) = {
    assert((type in ("emitting", "receiving", "tunnel", "zener", "schottky", "cc") or type == none), message: "type must be tunnel, zener, schottky, cc, ...")

    // Drawing function
    let draw(ctx, position, style) = {
        translate((-style.radius / 4, 0))
        interface((-style.radius / 2, -style.radius), (style.radius, style.radius), io: position.len() < 2)

        set-style(stroke: style.stroke)
        polygon((0, 0), 3, radius: style.radius, fill: if style.variant == "ieee" { cetz.util.resolve-stroke(style.stroke).paint } else { none })
        if style.variant == "iec" {
            wire((0deg, style.radius), (180deg, style.radius / 2))
        }

        // Diode specific lines - horizontal lines orthogonal to cathode
        if (type in ("tunnel", "zener", "schottky", "cc")) {
            merge-path(close: false, {
                // Top lines
                if type == "schottky" {
                    line((style.radius + style.tunnel-length, style.width - style.tunnel-length), (rel: (0, style.tunnel-length)), (rel: (-style.tunnel-length, 0)))
                } else if type == "tunnel" {
                    line((style.radius - style.tunnel-length, style.width), (style.radius, style.width))
                } else if type == "cc" {
                    line((style.radius - style.tunnel-length * 0.7, style.width), (rel: (1.4 * style.tunnel-length, 0)))
                }

                // Main cathode line (vertical)
                line((style.radius, style.width), (style.radius, -style.width))

                // Bottom lines
                if type == "zener" {
                    line((style.radius - style.tunnel-length, -style.width), (style.radius, -style.width))
                } else if type == "schottky" {
                    line((style.radius, -style.width), (style.radius - style.tunnel-length, -style.width), (rel: (0, style.tunnel-length)))
                } else if type == "tunnel" {
                    line((style.radius - style.tunnel-length, -style.width), (style.radius, -style.width))
                } else if type == "cc" {
                    line((style.radius - style.tunnel-length * 0.7, -style.width), (rel: (1.4 * style.tunnel-length, 0)))
                }
            })
        } else {
            // Main cathode line (vertical)
            line((style.radius, style.width), (style.radius, -style.width))
        }

        if type in ("emitting", "receiving") {
            let reversed = (type == "receiving")
            radiation-arrows((to: (0, 0), rel: (0.25, 0.72)), reversed: reversed)
        }
    }

    // Constructor call
    symbol("diode", name, node, draw: draw, ..params)
}

#let led(name, node, ..params) = diode(name, node, ..params, type: "emitting")
#let photodiode(name, node, ..params) = diode(name, node, ..params, type: "receiving")
#let tunnel(name, node, ..params) = diode(name, node, ..params, type: "tunnel")
#let zener(name, node, ..params) = diode(name, node, ..params, type: "zener")
#let schottky(name, node, ..params) = diode(name, node, ..params, type: "schottky")
#let ccdiode(name, node, ..params) = diode(name, node, ..params, type: "cc")
