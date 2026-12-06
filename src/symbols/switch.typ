#import "/src/symbol.typ": interface, symbol
#import "/src/deps.typ": cetz
#import "/src/symbols/wire.typ": wire
#import cetz.draw: anchor, circle, hide, line, mark, rect

/// Switch symbol to use inside a circuit
///
/// - name (str): symbole unique identifier
/// - node (coordinate): symbol position coordinates
/// - closed (bool): switch state
/// -> content
#let switch(name, node, closed: false, ..params) = {
    // Drawing function
    let draw(ctx, position, style) = {
        interface((-style.width / 2, -0.2), (style.width / 2, 0.2), io: position.len() < 2)

        wire((-style.width / 2, 0), (radius: style.width / 2, angle: if closed { 0deg } else { style.angle }))
    }

    // Constructor call
    symbol("switch", name, node, draw: draw, ..params)
}

/// Reed switch: a make contact sealed in a glass capsule (CircuiTikZ `reed`)
///
/// - closed (bool): switch state
#let reed(name, node, closed: false, ..params) = {
    let draw(ctx, position, style) = {
        let (hw, hh) = (0.56, 0.22)
        let c = 0.32
        interface((-hw, -hh), (hw, hh), io: position.len() < 2)
        rect((-hw, -hh), (hw, hh), radius: hh, stroke: style.stroke)
        line((-hw, 0), (-c, 0), (c, if closed { 0 } else { 0.16 }), stroke: style.stroke)
        line((c - 0.06, 0), (hw, 0), stroke: style.stroke)
    }
    symbol("switch", name, node, draw: draw, ..params)
}

/// Rotary switch: a wiper on `in` that selects one of `channels` contacts `out1` (top) to
/// `outN` (bottom), spread over plus or minus `angle` (CircuiTikZ `rotaryswitch`)
///
/// - channels (int): number of contacts
/// - angle (angle): half the angle the contacts span
/// - wiper (angle): direction of the wiper
#let rotary(name, node, channels: 5, angle: 60deg, wiper: 20deg, ..params) = {
    assert(params.pos().len() == 0, message: "a rotary switch supports only one node")
    assert(type(channels) == int and channels >= 2, message: "a rotary switch needs at least 2 channels")
    let (arm, dot) = (0.75, 0.05)
    let step = 2 * angle / (channels - 1)
    let contact(a) = (arm * calc.cos(a), arm * calc.sin(a))

    let draw(ctx, position, style) = {
        interface((-dot, -arm), (arm + dot, arm), io: false)
        line((0, 0), contact(wiper), stroke: style.stroke)
        circle((0, 0), radius: dot, fill: white, stroke: style.stroke)
        anchor("in", (-dot, 0))
        for i in range(channels) {
            let a = angle - i * step
            circle(contact(a), radius: dot, fill: white, stroke: style.stroke)
            anchor("out" + str(i + 1), (arm * calc.cos(a) + dot, arm * calc.sin(a)))
        }
    }
    symbol("switch", name, node, draw: draw, ..params)
}
