#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import "/src/mini.typ": ac-sign
#import "/src/utils.typ": opposite-anchor
#import "/src/symbols/wire.typ": wire
#import cetz.draw: anchor, circle, content, line, mark, polygon, rect, set-style

/// Stub symbol to use inside a circuit
///
/// - node (coordinate): stub position coordinates
/// - dir ('north' | 'east' | 'south' | 'west'): direction of the stub
/// - invert (bool): displays a bubble/wedge at the origin
/// -> content
#let stub(node, dir: "north", invert: false, ..params) = {
    assert(params.pos().len() == 0, message: "stub must have exactly one node")
    assert(invert in (true, false, "wedge"), message: "invert should be boolean or 'wedge'")

    let args = params.named()
    if "label" in args and args.label != none {
        if type(args.label) == dictionary {
            args = args + (label: args.label + (anchor: dir))
        } else {
            args = args + (label: (content: args.label, anchor: dir, align: opposite-anchor(dir)))
        }
    }

    // Drawing function
    let draw(ctx, position, style) = {

        let diff = {
            let thick = cetz.util.resolve-stroke(ctx.style.zap.wire.stroke).thickness
            if dir == "north" {
                (thick, style.length)
            } else if dir == "south" {
                (thick, -style.length)
            } else if dir == "east" {
                (style.length, thick)
            } else if dir == "west" {
                (-style.length, thick)
            }
        }

        interface((0, 0), diff, io: false)

        wire((0, 0), diff)

        if invert == true {
            let r = ctx.style.zap.invert.radius
            let cx = if dir == "east" { r } else if dir == "west" { -r } else { 0 }
            let cy = if dir == "north" { r } else if dir == "south" { -r } else { 0 }
            circle((cx, cy), radius: r, fill: white, stroke: style.stroke)
        } else if invert == "wedge" {
            if dir == "east" {
                line((0, style.invert-height), (style.invert-width, 0), stroke: 0.5pt)
                line((0, 0), (style.invert-width, 0), stroke: 0.5pt)
            } else if dir == "west" {
                line((0, style.invert-height), (-style.invert-width, 0), stroke: 0.5pt)
                line((0, 0), (-style.invert-width, 0), stroke: 0.5pt)
            } else if dir == "north" {
                line((-style.invert-height, 0), (0, style.invert-width), stroke: 0.5pt)
                line((0, 0), (0, style.invert-width), stroke: 0.5pt)
            } else {
                line((-style.invert-height, 0), (0, -style.invert-width), stroke: 0.5pt)
                line((0, 0), (0, -style.invert-width), stroke: 0.5pt)
            }
        }
    }

    // Constructor call
    symbol("stub", "l", node, draw: draw, ..args)
}

#let nstub(node, ..params) = stub(node, ..params, dir: "north")
#let sstub(node, ..params) = stub(node, ..params, dir: "south")
#let estub(node, ..params) = stub(node, ..params, dir: "east")
#let wstub(node, ..params) = stub(node, ..params, dir: "west")
