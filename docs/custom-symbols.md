# Custom symbols

Every built-in symbol in Ohmage is made with the same two functions you can use yourself: `symbol` and `interface`. This guide shows how to draw a new symbol from scratch, how to build one out of existing symbols, and how to give an existing symbol a new name and defaults.

## A symbol from scratch

Here is a fan: a circle with three blades. It works between two points like a resistor, and on one point like a transistor.

```typst
#import "@preview/ohmage:26.12.5" as ohmage
#import ohmage: cetz, interface, symbol

#let fan(name, node, ..params) = {
    let draw(ctx, position, style) = {
        let r = 0.45
        interface((-r, -r), (r, r), io: position.len() < 2)
        cetz.draw.circle((0, 0), radius: r, stroke: style.stroke, fill: white)
        for a in (90deg, 210deg, 330deg) {
            cetz.draw.line((0, 0), (a, 0.8 * r), stroke: style.stroke)
        }
        cetz.draw.anchor("hub", (0, 0))
    }
    symbol("resistor", name, node, draw: draw, ..params)
}

#ohmage.circuit({
    import ohmage: *
    fan("f1", (0, 0), (3, 0), label: [Fan], i: $i$)
    fan("f2", (5, 0), variant: "ieee", stroke: blue)
})
```

What each part does:

- **`draw(ctx, position, style)`** is called with the drawing set up for you: the origin is the symbol's centre and the x axis points from `in` to `out`, so you draw the symbol lying flat. `position` holds the points the symbol was placed with, and `style` is the resolved style.
- **`interface(a, b, io: ...)`** declares the symbol's bounds, the rectangle from corner `a` to corner `b`. Ohmage draws the leads from the placement points to the left and right edges of that rectangle, and places the label and the decorations around it. Keep it symmetric about the x axis, otherwise the leads come out slanted. With `io: true` (one-point placement) it also creates the `in` and `out` anchors on those edges.
- **`symbol(uid, name, node, draw: draw, ..params)`** does the rest: placement with one or two points, rotation, scaling, the label, `i`/`u`/`f` decorations, `n` end dots and `pin` placement. The `uid` picks the style entry, so `"resistor"` makes the fan follow every `set-style` you apply to resistors. Pick the entry whose look is closest to your symbol.
- **`cetz.draw.anchor("hub", ...)`** adds a named point, reachable as `"f1.hub"`. Pins of one-point symbols, like a transistor's `b`, `c` and `e`, are made this way.

Passing `..params` on means your symbol accepts everything the built-in ones do: `label`, `variant`, `stroke`, `scale`, `angle`, `debug: true` to show the anchors, and so on.

## A symbol made of other symbols

When the new part is a combination of existing ones, put them in a CeTZ group and expose the points you want to connect to. This is how `darlington`, `relay` and the `sparks` are built.

```typst
#let pullup(name, node, ..params) = cetz.draw.group(name: name, {
    ohmage.resistor("r", node, (rel: (0, 2)), ..params)
    ohmage.vcc("v", "r.out")
    cetz.draw.anchor("pin", node)
})

#ohmage.circuit({
    import ohmage: *
    pullup("p1", (0, 0))
    wire("p1.pin", (rel: (1, 0)))
})
```

Names inside the group stay local to it, so two pull-ups don't clash over `"r"`.

## A new name for an existing symbol

Many built-in symbols are just an existing one with different defaults, for example `heater` is `resistor(heatable: true)` and `afuse` is `fuse(supply: true)`. You can do the same:

```typst
#let solar-heater(name, node, ..params) = ohmage.heater(name, node, label: [Solar], ..params)
```

Because `..params` comes last, whoever uses `solar-heater` can still override the label.

## Placing it

Custom symbols get the same placement options as built-in ones:

- `fan("f", (2, 0), pin: "hub")` puts the hub on the point instead of the centre.
- `angle: 90deg` rotates a one-point symbol; with two points the direction comes from the points.
- `ohmage.circuit(junctions: true, ...)` adds junction dots to the leads of your symbols too.

If you think your symbol belongs in Ohmage, please open a symbol request or a pull request; the [contribution guide](../CONTRIBUTING.md) explains how to add it to the gallery and the tests.
