#import "@preview/manifesto:0.2.0": example, info, schema, template, warning
#import "/src/lib.typ" as ohmage
#import "/examples/example2.typ": canvas as ex
#import "/src/deps.typ": cetz

#set document(title: [Ohmage – circuit diagrams for Typst], description: [])

#show: it => template(it, toml: toml("/typst.toml"))

#example(title: "Ohmage, a fork of Zap")[
    *Ohmage* continues #link("https://codeberg.org/grangelouis/zap")[Zap] by Louis Grange and its contributors, starting from Zap 0.6.0. Zap 0.6.0 brought new stunning symbols, bug fixes, a new documentation website and a very robust styling and coordinate system.

    ==== New symbols

    New variants of voltage sources, lamps, IEEE-styled logic gates, battery cells and piezoelectric devices.

    #schema(ohmage.circuit({
        import ohmage: *
        vsource("v1", (0, 0), (2, 0), current: "tri", label: [vsource])
        lamp("l1", (), (rel: (2, 0)), label: [lamp])
        lnor("l2", (rel: (1, 0)), variant: "ieee", label: [lnor (IEEE)])
        battery("b1", (rel: (1, 0)), (rel: (2, 0)), label: [battery])
        piezo("p1", (rel: (1, 0)), (rel: (2, 0)), label: [piezo])
        rground("s6", "p1.out")
        swire("l1.out", "l2.in1", axis: "y")
        swire("l1.out", "l2.in2", axis: "y")
        swire("l2.out", "b1.in", axis: "y")
    }))

    ==== What's next

    The next priorities are robust decorations (incl. standalone) and symbol anchors.

    There is so much more!  For a complete list please check the #link("https://github.com/hkngln/ohmage/releases")[release notes]. Thank you to all the contributors ♥
]

= Introduction <introduction>

== About the project <about>

Ohmage continues #link("https://codeberg.org/grangelouis/zap")[Zap], which Louis Grange started in 2025 during microengineering studies at #link("https://epfl.ch/en")[EPFL] (Federal Institute of Technology, Lausanne). Zap is no longer maintained, so I picked it up to keep it going, with the same aim: a circuit library that is both powerful and a pleasure to use.

#schema(
    leftnote: [Example by #link("https://codeberg.org/grangelouis")[\@grangelouis\@codeberg.org]],
    rightnote: link(
        "https://github.com/hkngln/ohmage/blob/main/examples/example2.typ",
    )[Source code],
    ex,
)

== Philosophy <philosophy>

This project tries to establish *a new foundation*. Ohmage is built around two core principles:
1. *Keep functions clean and intuitive*. This ensures the library is easy to use, requiring minimal code while remaining highly customizable. Users can take advantage of Typst's modernity, avoiding the need to input overly complex symbols or lengthy commands.
2. *Always rely on standard-inspired symbols when possible*. With Ohmage, you get direct access to symbols inspired by international standards used in industry.

    Purely aesthetic symbol variations are therefore excluded, as this project is focusing on making the standard symbols visually excellent. This ensures your circuits will be understandable by anyone, anywhere. Of course, I know this might be a constraint, so Ohmage will always give you the freedom to create your own #link("#custom-symbols")[custom symbols].

== Contributors <contributors>

Special thanks to all the #link("https://github.com/hkngln/ohmage/graphs/contributors")[contributors] who bring amazing features and bug fixes.

#info(
    title: "How to contribute?",
)[Contributions are very welcome, and it's very easy to set up. You can find more information on how to start on the dedicated #link("https://github.com/hkngln/ohmage/blob/main/CONTRIBUTING.md")[contribution guidelines].]

= Getting started <getting-started>

After this quick introduction, let's get started! You can start using Ohmage simply by adding the following import at the top of your Typst file. It will automatically install the library from Typst Universe.

```typst
#import "@preview/ohmage:26.12.6"

#ohmage.circuit({
    import ohmage: *

    isource("i1", (0, 0), (5, 0))
})
```

#info(
    title: "Development version testing",
)[If you need features or symbols only available in a future release, you can try the development version by downloading the `main` branch of the #link("https://github.com/hkngln/ohmage")[repository] and following the #link("https://github.com/typst/packages#local-packages")[`local` namespace setup].]

== Moving from Zap <moving-from-zap>

Ohmage keeps Zap's function names, arguments and anchors, so most Zap 0.6.0 diagrams compile unchanged once the import is swapped. Every test and example from the Zap 0.6.0 repository compiles with Ohmage without errors. If you want to keep the `zap.` prefix in your code, import Ohmage under that name:

```typst
// before
#import "@preview/zap:0.6.0"
// after
#import "@preview/ohmage:26.12.6" as zap
```

A few things look or behave differently:

- *Global style key.* Circuit-wide styles now live under `ohmage` instead of `zap`. A leftover `set-style(zap: ...)` is ignored without an error, so search your files for it. Use `set-ohmage-style(variant: "ieee")` or `cetz.draw.set-style(ohmage: (variant: "ieee"))`.
- *Bipolar transistors.* `npn`, `pnp` and the other bipolar symbols draw a short base lead, so the `b` anchor sits at the end of that lead instead of on the base bar. Wire to `"q1.base"` for the old point on the bar, or pass `base-lead: false` to drop the lead. `collector` and `emitter` are accepted next to `c` and `e`.
- *Converters.* `adc` and `dac` have an IEC drawing, which is now the default. Pass `variant: "ieee"` for the arrow-shaped Zap look.
- *Decorations.* Current, voltage and flow arrows (`i`, `u`, `f`) are placed so their labels no longer overlap, and the voltage arrow sits on the opposite side of the symbol from the current arrow. Diagrams that relied on the old positions may need a `label` anchor tweak.
- *Spacing.* The canvas has a little more padding so strokes at the edge are not clipped, so a figure can be one or two points larger.

If something else changes when you switch, please #link("https://github.com/hkngln/ohmage/issues")[open an issue] and I'll add it here.

= Positioning <positioning>

The most important part of this library is to know how to position your symbols within your circuit, as it can make your experience a lot more pleasant.

You can choose to either attach your symbols to a single node, or place them between two nodes. If you choose the latest option, wires will be automatically placed between the nodes, like below.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    // using one node ...
    resistor("r1", (-2, 0))

    // ... or using two nodes
    resistor("r2", (1, 0), (4, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        resistor("r1", (-2, 0))
        resistor("r2", (1, 0), (4, 0))
    })
]

#warning[Note that *some symbols can only be placed using one node*, like operational amplifiers, grounds and transistors.]

You can also customize the position of the symbol alongside the wire using the `position` parameter like below.


#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    resistor("r1", (0, 0), (3, 0), position: 70%)
})
```)[
    #ohmage.circuit({
        import ohmage: *
        resistor("r1", (0, 0), (3, 0), position: 70%)
    })
]

The `position` parameter also accepts a distance, which is always relative to the `in` anchor.

== Mirroring or flipping <mirroring>

If you would like to display your component upside-down (vertically and/or horizontally), it is possible to mirror it using the `scale` parameter.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    nobutton("b1", (0, 0), (3, 0))
    nobutton("b2", (3, 0), (6, 0), scale: (y: -1))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        nobutton("b1", (0, 0), (3, 0))
        nobutton("b2", (3, 0), (6, 0), scale: (y: -1))
    })
]

== Named anchors <named-anchors>

Sometimes, you just want to connect one symbol to another without worrying about coordinates or doing mental math. That's where named anchors come in.

The name provided as the first argument acts as an identifier for the symbol. If we draw a `resistor` identified as `r1`, we can attach a voltage source to its `out` anchor like below.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    resistor("r1", (0, 0), (3, 0))
    vsource("v1", "r1.out", (3, 3))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        resistor("r1", (0, 0), (3, 0))
        vsource("v1", "r1.out", (3, 3))
    })
]

A list of available named anchors is available on each #link(<resistor>)[symbols]. You can also activate #link(<debug>)[debugging] to display the available anchors directly on your circuit.

== Nodes <nodes>

You can also use the `node` symbol instead of anchors. They work pretty much the same, but nodes are visible on the circuit.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    node("n1", (0, 0), label: "MyNode")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        node("n1", (0, 0), label: "MyNode")
    })
]

It's also possible to display nodes directly when calling your symbol, and they will represent the `in` and `out` anchors.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    resistor("r1", (1, 0), (4, 0), n: "*-*")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        resistor("r1", (1, 0), (4, 0), n: "*-*")
    })
]

You can either have circles using `o` or a filled one using `*`. For example, `o-*` will have a circle on the `in` anchor and a filled circle on the `out` anchor.

== Coordinates <coordinates>

Coordinates are fully managed by CeTZ, and you'll find a very extensive list of features on their #link("https://cetz-package.github.io/docs/basics/coordinate-systems")[online documentation], like relative, perpendicular and polar coordinates. Let's just have a quick look at the main features you'll use in your circuits.

=== Perpendicular <perpendicular-coordinates>

You can easily define a new coordinate with the perpendicular position between 2 other coordinates.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    node("n0", (0, 0), label: "O")
    node("n1", (3, -1), label: "A")

    // using either (A, "-|", B) or (A, "|-", B) is possible
    node("n2", ((0, 0), "-|", "n1"), label: "P")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        node("n0", (0, 0), label: "O")
        node("n1", (3, -1), label: "A")
        node("n2", ((0, 0), "-|", "n1"), label: "P")
    })
]

=== Relative coordinates <relative-coordinates>

You can also define the new coordinate using a previously defined anchor.

In the example below, we want to point `r2` to the `out` anchor of `r1`, but a little bit on the right.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    // relative to the previous coordinate, here (1, 0)
    resistor("r1", (1, 0), (rel: (3, 0)))

    // relative to a specific coordinate
    resistor("r2", (5, -3), (rel: (1, 0), to: "r1.out"))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        resistor("r1", (1, 0), (rel: (3, 0)))
        resistor("r2", (5, -3), (rel: (1, 0), to: "r1.out"))
    })
]

=== Previous coordinate <previous-coordinate>

Finally, you can also reference the latest used coordinate you declared using `()`.

```typst
#ohmage.circuit({
    import ohmage: *
    resistor("r1", (1, 0), (rel: (3, 0)))
    resistor("r2", (), (rel: (3, 0)))
})
```

Note that `(rel: (3, 0))` is in fact a shortcut for `(rel: (3, 0), to: ())`.

= Labels <labels>

You can name your symbols by giving them a label using the `label` parameter.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    heater("h1", (1, 0), (4, 0), label: $R$)
})
```)[
    #ohmage.circuit({
        import ohmage: *
        heater("h1", (1, 0), (4, 0), label: $R$)
    })
]

Sometimes, the label is not displayed where you want (like in the middle of another symbol). In that case, you can just give a dictionary to customize this behavior.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    heater("h1", (1, 0), (4, 0), label: $R$)
    heater("h2", (5, 0), (8, 0), label: (content: $R$, anchor: "south", distance: 0pt))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        heater("h1", (1, 0), (4, 0), label: $R$)
        heater("h2", (5, 0), (8, 0), label: (content: $R$, anchor: "south", distance: 0pt))
    })
]

= Decorations <decorations>

You can add labels for current, voltage, or generic flow to your symbols using the `i` (current), `u` (voltage), or `f` (flow) parameters, which accept either a string for a simple label or a dictionary for more detailed customization.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    vsource("v1", (1, 0), (5, 0), u: $u_1$, i: $i_1$)
})
```)[
    #ohmage.circuit({
        import ohmage: *
        vsource("v1", (1, 0), (5, 0), u: $u_1$, i: $i_1$)
    })
]

== Current <current>

#schema(
    code: ```typst
    #ohmage.circuit({
        import ohmage: *

        // simple current
        isource("v1", (1, 0), (4, 0), i: $i_1$)

        // custom current (only "content" key is required)
        isource("v1", (5, 0), (8, 0), i: (content: $i_1$, anchor: "west", invert: true, distance: 17pt, label-distance: 15pt))
    })
    ```,
    ohmage.circuit({
        import ohmage: *
        isource("v1", (1, 0), (4, 0), i: $i_1$)
        isource("v1", (5, 0), (8, 0), i: (content: $i_1$, anchor: "west", invert: true, distance: 17pt, label-distance: 15pt))
    }),
)

== Voltage <voltage>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    // simple voltage
    vsource("v1", (1, 0), (4, 0), u: $u_1$)

    // custom voltage (only "content" key is required)
    vsource("v1", (5, 0), (8, 0), u: (content: $u_1$, anchor: "south-west", label-distance: 8pt, distance: 17pt))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        vsource("v1", (1, 0), (4, 0), u: $u_1$)
        vsource("v1", (5, 0), (8, 0), u: (content: $u_1$, anchor: "south-west", label-distance: 8pt, distance: 17pt))
    })
]

== Flow <flow>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    // simple flow
    vsource("v1", (1, 0), (4, 0), f: $f_1$)

    // custom flow (only "content" key is required)
    vsource("v1", (5, 0), (8, 0), f: (content: $f_1$, anchor: "south-west", label-distance: -20pt, distance: 17pt))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        vsource("v1", (1, 0), (4, 0), f: $f_1$)
        vsource("v1", (5, 0), (8, 0), f: (content: $f_1$, anchor: "south-west", label-distance: -20pt, distance: 17pt))
    })
]

= Annotations <annotations>

As the `circuit` is just a boosted version of CeTZ' `canvas`, you can also directly draw shapes on it. Be sure to use the CeTZ version provided by ohmage to avoid version conflicts.

#schema(code: ```typst

#ohmage.circuit({
    // exports the correct version of cetz
    import ohmage: *

    // classic circuit
    vsource("v1", (1, 0), (1, 3), u: $u_1$)
    resistor("r1", "v1.out", (rel: (3, 0)), i: $i_1$)

    // annotations
    cetz.draw.rect((0.7, 2.5), (4, 4), stroke: (dash: "dashed", thickness: .8pt, paint: red), name: "rect")
    cetz.draw.content("rect.north", text(fill: red)[This is a rectangle], anchor: "south")
    cetz.draw.line((2, 2), (4, 0), mark: (end: ">", fill: purple), stroke: purple + .8pt)
})
```)[
    #ohmage.circuit({
        import ohmage: *
        vsource("v1", (1, 0), (1, 3), u: $u_1$)
        resistor("r1", "v1.out", (rel: (3, 0)), i: $i_1$)
        cetz.draw.rect((0.7, 2.5), (4, 4), stroke: (dash: "dashed", thickness: .8pt, paint: red), name: "rect")
        cetz.draw.content("rect.north", text(fill: red)[This is a rectangle], anchor: "south")
        cetz.draw.line((2, 2), (4, 0), mark: (end: ">", fill: purple), stroke: purple + .8pt)
    })
]

== Stubs <stubs>

Sometimes, you'll just want to add a small wire with a label to show an entry point. Stubs do just that, in any *vertical or horizontal* direction you want.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    mcu("m1", (0, 0), pins: 10, label: "ESP32", fill: green.lighten(80%), stroke: none)
    wstub("m1.pin2", label: "PORTB2") // or stub(..., dir: "west")
    estub("m1.pin6", label: "PORTC2", invert: true)
    estub("m1.pin9", label: "PORTD5", invert: "wedge", length: 0.5)
})
```)[
    #ohmage.circuit({
        import ohmage: *
        mcu("m1", (0, 0), pins: 10, label: "ESP32", fill: green.lighten(80%), stroke: none)
        wstub("m1.pin2", label: "PORTB2")
        estub("m1.pin6", label: "PORTC2", invert: true)
        estub("m1.pin9", label: "PORTD5", invert: "wedge", length: 0.5)
    })
]

To simplify your code, you can use `nstub`, `sstub`, `estub`, and `wstub` for quick directions.

= Styling <styling>

If you want to customize the appearance of a *single symbol* instance, rather than all, simply use the various `params` optional arguments.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    resistor("r1", (0, 0), (3, 0))
    resistor("r2", (3, 0), (6, 0), variant: "ieee", stroke: 1pt + red)
})
```)[
    #ohmage.circuit({
        import ohmage: *
        resistor("r1", (0, 0), (3, 0))
        resistor("r2", (3, 0), (6, 0), variant: "ieee", stroke: 1pt + red)
    })
]

#info[As the list of available styles for each component is too long, it is only available in the #link("https://github.com/hkngln/ohmage/blob/main/src/styles.typ")[source code].]

== Global <styling-global>

If you wish to change the default appearance of *all symbols of a specific type* throughout the same circuit, use `set-ohmage-style`, which works like CeTZ's `set-style` but only touches Ohmage symbols.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    set-ohmage-style(resistor: (stroke: red, scale: (x: 0.5, y: 1.5)))

    resistor("r1", (0, 0), (3, 0))
    heater("r2", (3, 0), (6, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        set-ohmage-style(resistor: (stroke: red, scale: (x: 0.5, y: 1.5)))

        resistor("r1", (0, 0), (3, 0))
        heater("r2", (3, 0), (6, 0))
    })
]

== Standards <standards>

As industries have become more interconnected through globalization, numerous standards have emerged. Many of these have since been replaced by a smaller set of conventions that have gained wider global acceptance.

- *IEC 60617* (default) — The leading international standard, widely adopted.
- *IEEE/ANSI 315-1975* — The United States standard for electrical and electronics symbols, getting closer to IEC.
- *JIS C 0617* — The official Japanese standard, largely harmonized with the international IEC series.
- *GB/T 4728* — The official Chinese national standard, also closely aligned with IEC guidelines.

Ohmage currently supports either `iec` (default) or `ieee` in the `variant` styling parameter.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    // remember you can use global styling
    // set-ohmage-style(variant: "ieee")

    resistor("r1", (0, 0), (3, 0))
    resistor("r2", (3, 0), (6, 0), variant: "ieee")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        resistor("r1", (0, 0), (3, 0))
        resistor("r2", (3, 0), (6, 0), variant: "ieee")
    })
]

= Wiring <wiring>

You can choose between squared, zigzag or straight wires using `swire`, `zwire` or `wire`.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    wire((0, 0), (1, 0))
    zwire((2, 0), (4, 2), stroke: blue)
    swire((5, 2), (6, -1), stroke: red)
})
```)[
    #ohmage.circuit({
        import ohmage: *
        wire((0, 0), (1, 0))
        zwire((2, 0), (4, 2), stroke: blue)
        swire((5, 2), (6, -1), stroke: red)
    })
]

== Customization

The position and axis of the wire can also be altered using the `axis` and `ratio` parameters.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    wire((0, 0), (1, 0)) // N/A
    zwire((2, 0), (4, 2), stroke: blue, axis: "y", ratio: 80%)
    swire((5, 2), (6, -1), stroke: red, axis: "y")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        wire((0, 0), (1, 0))
        zwire((2, 0), (4, 2), stroke: blue, axis: "y", ratio: 80%)
        swire((5, 2), (6, -1), stroke: red, axis: "y")
    })
]

== Anchors

- `in`: the first point
- `out`: the last point
- `p<i>`: an anchor for each given point of the wire (by index i)
- `p<i>-p<i+1>.a`: the first zigzag corner between the points i and i+1 (only for zigzag)
- `p<i>-p<i+1>.b`: the second zigzag corner between the points i and i+1 (only for zigzag)

= Debug <debug>

If you want to know all the anchors available in a symbol, you can either activate the `debug` mode on a single symbol...

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    resistor("r1", (0, 0), (3, 0), debug: true)
})
```)[
    #ohmage.circuit({
        import ohmage: *
        resistor("r1", (0, 0), (3, 0), debug: true)
    })
]

...or on the whole circuit.

#schema(code: ```typst
#ohmage.circuit(debug: true, {
    import ohmage: *

    resistor("r1", (0, 0), (3, 0))
})
```)[
    #ohmage.circuit(debug: true, {
        import ohmage: *
        resistor("r1", (0, 0), (3, 0))
    })
]

= Available symbols <symbols>

As there is a lot of symbols available in Ohmage, they have been grouped by their original version; the chapters below cover the main ones with their options. The #link("#catalog")[symbol catalog] lists every symbol, with its pins and an example. If you're not finding yours there, and think it should be included in the library, please #link("https://github.com/hkngln/ohmage/issues/new")[open an issue].

== Resistor <resistor>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    resistor("r1", (0, 0), (3, 0))
    resistor("r2", (4, 0), (7, 0), variant: "ieee")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        resistor("r1", (0, 0), (3, 0))
        resistor("r2", (4, 0), (7, 0), variant: "ieee")
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // heatable
    `heatable`,
    `false`,
    `heater`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            resistor("r1", (0, 0), (3, 0), heatable: true)
        }),
    ),
    // adjustable
    `adjustable`,
    `false`,
    `potentiometer`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            resistor("r1", (0, 0), (3, 0), adjustable: true)
        }),
    ),
    // variable
    `variable`,
    `false`,
    `rheostat`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            resistor("r1", (0, 0), (3, 0), variable: true)
        }),
    ),
    // sensor
    `sensor`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            resistor("r1", (0, 0), (3, 0), sensor: true)
        }),
    ),
    // preset
    `preset`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            resistor("r1", (0, 0), (3, 0), preset: true)
        }),
    ),
)

== Inductor <inductor>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    inductor("i1", (0, 0), (3, 0))
    inductor("i2", (4, 0), (7, 0), variant: "ieee")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        inductor("i1", (0, 0), (3, 0))
        inductor("i2", (4, 0), (7, 0), variant: "ieee")
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // variable
    `variable`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            inductor("i1", (0, 0), (3, 0), variable: true)
        }),
    ),
    // preset
    `preset`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            inductor("i1", (0, 0), (3, 0), preset: true)
        }),
    ),
    // sensor
    `sensor`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            inductor("i1", (0, 0), (3, 0), sensor: true)
        }),
    ),
)

== Capacitor <capacitor>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    capacitor("c1", (0, 0), (3, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        capacitor("c1", (0, 0), (3, 0))
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // variable
    `variable`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            capacitor("c1", (0, 0), (3, 0), variable: true)
        }),
    ),
    // preset
    `preset`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            capacitor("c1", (0, 0), (3, 0), preset: true)
        }),
    ),
    // sensor
    `sensor`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            capacitor("c1", (0, 0), (3, 0), sensor: true)
        }),
    ),
    // polarized
    `polarized`,
    `false`,
    `pcapacitor`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            capacitor("c1", (0, 0), (3, 0), polarized: true)
        }),
    ),
)

== Button <button>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    button("b1", (0, 0), (3, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        button("b1", (0, 0), (3, 0))
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // nc
    `nc`,
    `false`,
    `ncbutton`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            button("b1", (0, 0), (3, 0), nc: true)
        }),
    ),
    // illuminated
    `illuminated`,
    `false`,
    `noibutton`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            button("b1", (0, 0), (3, 0), illuminated: true)
        }),
    ),
    // head
    `head`,
    `"standard"`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            button("b1", (0, 0), (3, 0), head: "mushroom")
        }),
    ),
    // latching
    `latching`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            button("b1", (0, 0), (3, 0), latching: true)
        }),
    ),
)

== Voltage source <vsource>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    vsource("s1", (0, 0), (2, 0))
    vsource("s2", (3, 0), (5, 0), variant: "ieee")

    vsource("s3", (0, -2), (2, -2), current: "sin")
    vsource("s4", (3, -2), (5, -2), current: "tri")
    vsource("s5", (6, -2), (8, -2), current: "saw")
    vsource("s6", (9, -2), (11, -2), current: "rect")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        vsource("b1", (0, 0), (3, 0))
        vsource("b2", (4, 0), (7, 0), variant: "ieee")

        vsource("b1", (0, -1.7), (3, -1.7), current: "sin")
        vsource("b1", (4, -1.7), (7, -1.7), current: "tri")
        vsource("b1", (8, -1.7), (11, -1.7), current: "saw")
        vsource("b1", (12, -1.7), (15, -1.7), current: "rect")
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // dependent
    `dependent`,
    `false`,
    `dvsource`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            vsource("b1", (0, 0), (3, 0), dependent: true)
        }),
    ),
    // current
    `current`,
    `"dc"`,
    `acvsource`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            vsource("b1", (0, 0), (3, 0), current: "ac")
        }),
    ),
)

== Current source <isource>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    isource("b1", (0, 0), (3, 0))
    isource("b2", (4, 0), (7, 0), variant: "ieee")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        isource("b1", (0, 0), (3, 0))
        isource("b2", (4, 0), (7, 0), variant: "ieee")
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // dependent
    `dependent`,
    `false`,
    `disource`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            isource("b1", (0, 0), (3, 0), dependent: true)
        }),
    ),
)

== Battery <battery>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    battery("b1", (0, 0), (3, 0))
    battery("b2", (4, 0), (7, 0), cells: "multi")
    cell("b3", (8, 0), (11, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        battery("b1", (0, 0), (3, 0))
        battery("b2", (4, 0), (7, 0), cells: "multi")
        battery("b3", (8, 0), (11, 0), cells: 1)
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    `polarity`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *
            battery("b1", (0, 0), (3, 0), polarity: true)
        }),
    ),

    `cells`,
    `2`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *
            battery("b1", (0, 0), (3, 0))
        }),
    ),
)

== Diode <diode>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    diode("b1", (0, 0), (3, 0))
    diode("b2", (4, 0), (7, 0), variant: "ieee")
})
```)[
    #ohmage.circuit({
        import ohmage: *
        diode("b1", (0, 0), (3, 0))
        diode("b2", (4, 0), (7, 0), variant: "ieee")
    })
]

==== Types

The `diode` symbol accepts only one parameter, called `type`, and its appearance changes a lot depending on the value.

#table(
    columns: (auto, auto, auto),
    align: left + top,
    table.header([*Value*], [*Alias*], [*Image*]),
    // zener
    `zener`,
    `zener`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            zener("b1", (0, 0), (3, 0))
        }),
    ),
    // tunnel
    `tunnel`,
    `tunnel`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            tunnel("b1", (0, 0), (3, 0))
        }),
    ),
    // schottky
    `schottky`,
    `schottky`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            schottky("b1", (0, 0), (3, 0))
        }),
    ),
    // constant-current
    `ccdiode`,
    `ccdiode`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            ccdiode("b1", (0, 0), (3, 0))
        }),
    ),
    // led
    `emitting`,
    `led`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            led("b1", (0, 0), (3, 0))
        }),
    ),
    // recieving
    `recieving`,
    `photodiode`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            photodiode("b1", (0, 0), (3, 0))
        }),
    ),
)

== Supply <supply>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    wire((0, 0), (8, 0))
    vcc("s1", (0, 0))
    vee("s2", (2, 0))
    earth("s3", (4, 0))
    frame("s4", (6, 0))
    ground("s5", (8, 0))
    rground("s6", (10, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *

        wire((0, 0), (10, 0))
        vcc("s1", (0, 0))
        vee("s2", (2, 0))
        earth("s3", (4, 0))
        frame("s4", (6, 0))
        ground("s5", (8, 0))
        rground("s6", (10, 0))
    })
]

== Lamp <lamp>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    lamp("l1", (0, 0), (3, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *

        lamp("l1", (0, 0), (3, 0))
    })
]

== Fuse <fuse>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    fuse("f1", (0, 0), (3, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        fuse("f1", (0, 0), (3, 0))
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // dependent
    `supply`,
    `false`,
    `afuse`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            fuse("b1", (0, 0), (3, 0), supply: true)
        }),
    ),
)

== Operational amplifier <opamp>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    opamp("o1", (0, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        import cetz.draw: *
        opamp("o1", (0, 0))
        set-style(ohmage: (stub: (length: 0.4)))
        wstub("o1.minus", label: "minus")
        wstub("o1.plus", label: "plus")
        nstub("o1.v", label: "v")
        sstub("o1.g", label: "g")
        estub("o1.out", label: "out")
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // dependent
    `invert`,
    `false`,
    `iopamp`,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            opamp("o1", (0, 0), invert: true)
        }),
    ),
)

== Converter <converter>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    adc("c1", (0, 0), (3, 0))
    dac("c2", (4, 0), (7, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        adc("c1", (0, 0), (3, 0))
        dac("c2", (4, 0), (7, 0))
    })
]

== Gyrator <gyrator>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    gyrator("g1", (0, 0), (3, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *

        gyrator("g1", (0, 0), (3, 0))
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Type*], [*Image*]),
    // invert
    `invert`,
    `false`,
    [`bool`],
    html.frame(
        ohmage.circuit({
            import ohmage: *

            gyrator("t1", (0, 0), (3, 0), invert: true)
        }),
    ),
)

== Ideal Gyrator <gyrator>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    igyrator("g1", (0, 0))
    igyrator("g2", (3, 0), label: $ R_d $)
})
```)[
    #ohmage.circuit({
        import ohmage: *

        igyrator("g1", (0, 0))
        igyrator("g2", (3, 0), label: $ R_d $)
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Type*], [*Image*]),
    // invert
    `invert`,
    `false`,
    [`bool`],
    html.frame(
        ohmage.circuit({
            import ohmage: *

            igyrator("g1", (0, 0), invert: true, label: $ R_d $)
        }),
    ),
)

== BJT transistors <bjt>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    bjt("t1", (0, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        bjt("t1", (0, 0))
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Type*], [*Alias*], [*Image*]),
    // polarisation
    `polarisation`,
    `"npn"`,
    [`"npn"` / `"pnp"`],
    [`npn` / `pnp`],
    html.frame(
        ohmage.circuit({
            import ohmage: *

            bjt("t1", (0, 0), polarisation: "pnp")
        }),
    ),
    // envelope
    `envelope`,
    `false`,
    `bool`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            bjt("t1", (0, 0), envelope: true)
        }),
    ),
)

== MOSFET transistors <mosfet>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    mosfet("t1", (0, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        nmosd("t1", (0, 0), bulk: none)
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Type*], [*Alias*], [*Image*]),
    // dependent
    `channel`,
    `"n"`,
    [`"n"` / `"p"`],
    [`pmos` / `nmos`],
    html.frame(
        ohmage.circuit({
            import ohmage: *

            mosfet("t1", (0, 0), channel: "p")
        }),
    ),
    // envelope
    `envelope`,
    `false`,
    [`bool`],
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            mosfet("t1", (0, 0), envelope: true)
        }),
    ),
    // mode
    `mode`,
    `"enhancement"`,
    [`"enhancement"` / `"depletion"`],
    [`nmosd` / `pmosd`],
    html.frame(
        ohmage.circuit({
            import ohmage: *

            mosfet("t1", (0, 0), mode: "depletion")
        }),
    ),
    // bulk
    `bulk`,
    `"internal"`,
    [`"internal"` / `"external"` / `none`],
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            mosfet("t1", (0, 0), bulk: none)
        }),
    ),
)

== JFET transistors <jfet>

#schema(
    code: ```typst
    #ohmage.circuit({
        import ohmage: *

        jfet("t1", (0, 0))
    })
    ```,
    ohmage.circuit({
        import ohmage: *
        jfet("t1", (0, 0))
    }),
)

==== Options

#table(
    columns: (auto, auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Type*], [*Alias*], [*Image*]),
    // dependent
    `channel`,
    `"n"`,
    [`"n"` / `"p"`],
    [`pjfet` / `njfet`],
    html.frame(
        ohmage.circuit({
            import ohmage: *

            jfet("t1", (0, 0), channel: "p")
        }),
    ),
    // envelope
    `envelope`,
    `false`,
    [`bool`],
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            jfet("t1", (0, 0), envelope: true)
        }),
    ),
)

== Transformer <transformer>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    transformer("t1", (0, 0), (3, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        transformer("t1", (0, 0), (3, 0))
    })
]

== Motor <motor>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    dcmotor("m1", (0, 0), (3, 0))
    acmotor("m2", (4, 0), (7, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        dcmotor("m1", (0, 0), (3, 0))
        acmotor("m2", (4, 0), (7, 0))
    })
]

== Instruments <instruments>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    voltmeter("i1", (0, 0), (3, 0))
    ammeter("i2", (4, 0), (7, 0))
    ohmmeter("i3", (8, 0), (11, 0))
    wattmeter("i4", (12, 0), (15, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        voltmeter("i1", (0, 0), (3, 0))
        ammeter("i2", (4, 0), (7, 0))
        ohmmeter("i3", (8, 0), (11, 0))
        wattmeter("i4", (12, 0), (15, 0))
    })
]

== Switch <switch>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    switch("s1", (0, 0), (3, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        switch("s1", (0, 0), (3, 0))
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // closed
    `closed`,
    `false`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            switch("s1", (0, 0), (3, 0), closed: true)
        }),
    ),
)

== Antenna <antenna>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    wire((0, 0), (2, 0))
    antenna("a1", (1, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        wire((0, 0), (2, 0))
        antenna("a1", (1, 0))
    })
]

== Circulator <circulator>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    circulator("c1", (0, 0), (3, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        circulator("c1", (0, 0), (3, 0))
    })
]

== Logic <logic>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    lnot("l1", (0, 0))
    land("l2", (2, 0))
    lor("l3", (4, 0))
    lxor("l4", (6, 0))

    cetz.draw.set-style(ohmage: (variant: "ieee"))
    lnot("l1", (0, -1.5))
    land("l2", (2, -1.5))
    lor("l3", (4, -1.5))
    lxor("l4", (6, -1.5))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        lnot("l1", (0, 0))
        land("l2", (2, 0))
        lor("l3", (4, 0))
        lxor("l4", (6, 0))
        cetz.draw.set-style(ohmage: (variant: "ieee"))
        lnot("l1", (0, -1.5))
        land("l2", (2, -1.5))
        lor("l3", (4, -1.5))
        lxor("l4", (6, -1.5))
    })
]

=== Options

#table(
    columns: (auto, auto, auto, auto),
    align: left + top,
    table.header([*Name*], [*Default value*], [*Alias*], [*Image*]),
    // dependent
    `invert`,
    `false`,
    [`lnand` / `lnor` / `lxnor`],
    html.frame(
        ohmage.circuit({
            import ohmage: *

            land("b1", (0, 0), invert: true)
        }),
    ),
    // inputs
    `inputs`,
    `2`,
    none,
    html.frame(
        ohmage.circuit({
            import ohmage: *

            land("b1", (0, 0), inputs: 5)
        }),
    ),
)

The `invert` option also accepts `"wedge"` as a value for specific use cases. This will display a wedge instead of the classic bubble at the symbol output.

#info(
    title: [Inputs],
)[When setting a number of inputs, each input will be available at `inX` anchor. For example, for three inputs you will have access to `l1.in1`, `l1.in2` and `l1.in3`.]

== Microcontrolling unit <mcu>

#schema(code: ```typst
#let pins = (
    (content: "VCC", side: "west"),
    (content: "UVCC", side: "west"),
    (content: "AVCC", side: "west"),
    (side: "west"),
    (content: "PD0", side: "west"),
    (content: "PD1", side: "west"),
    // ...
)

#ohmage.circuit({
    import ohmage: *

    mcu("mcu", (3, 0), pins: pins)
})
```)[
    #{
        let pins = (
            (content: "VCC", side: "west"),
            (content: "UVCC", side: "west"),
            (content: "AVCC", side: "west"),
            (side: "west"),
            (content: "PD0", side: "west"),
            (content: "PD1", side: "west"),
        )
        ohmage.circuit({
            import ohmage: *
            mcu("mcu", (3, 0), pins: pins)
        })
    }
]

You have to provide either a number of pins or a complete list of dictionaries. Each pin can have these keys:

- `content` is the label of the pin displayed on the controller. If not provided, the pin is considered as a gap instead of an actual pin.
- `side` represents the position of the pin on the microcontroller. It is only possible to represent `west` and `east` labels for now, but support for more positions is planned.

== Flipflop <flipflop>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *

    srlatch("f1", (0, 0))
    flipflop("f2", (3, 0))
    dflipflop("f3", (6, 0))
    jkflipflop("f4", (9, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        srlatch("f1", (0, 0))
        flipflop("f2", (3, 0))
        dflipflop("f3", (6, 0))
        jkflipflop("f4", (9, 0))
    })
]

= More symbols <more-symbols>

These families were added after the fork. The #link("#catalog")[symbol catalog] shows every one of them in IEC and IEEE style with the code that draws it; here is one example per family.

== Semiconductors <more-semiconductors>

Thyristors, special diodes and transistor variants.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *
    scr("s1", (0, 0), (2, 0))
    triac("t1", (2.5, 0), (4.5, 0))
    tvs("d1", (5, 0), (7, 0))
    varactor("d2", (7.5, 0), (9.5, 0))
    npn("q1", (1, -2), schottky: true)
    nmos("m1", (3.5, -2), body-diode: true)
    hemt("h1", (6, -2))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        scr("s1", (0, 0), (2, 0))
        triac("t1", (2.5, 0), (4.5, 0))
        tvs("d1", (5, 0), (7, 0))
        varactor("d2", (7.5, 0), (9.5, 0))
        npn("q1", (1, -2), schottky: true)
        nmos("m1", (3.5, -2), body-diode: true)
        hemt("h1", (6, -2))
    })
]

== Digital blocks and packages <more-digital>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *
    counter("c1", (0, 0))
    dip("u1", (4, 0), pins: 8, title: [NE555])
    qfp("u2", (8, 0), pins: 8)
})
```)[
    #ohmage.circuit({
        import ohmage: *
        counter("c1", (0, 0))
        dip("u1", (4, 0), pins: 8, title: [NE555])
        qfp("u2", (8, 0), pins: 8)
    })
]

== Signal and system blocks <more-signal>

Filters (IEC frequency marks, or a response sketch in IEEE style) and block-diagram parts.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *
    lowpass("f1", (0, 0), (2, 0))
    bandpass("f2", (2.5, 0), (4.5, 0), variant: "ieee")
    adder("s1", (5, 0), (6.5, 0))
    mixer("m1", (7, 0), (8.5, 0))
    fft("b1", (9, 0), (11, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        lowpass("f1", (0, 0), (2, 0))
        bandpass("f2", (2.5, 0), (4.5, 0), variant: "ieee")
        adder("s1", (5, 0), (6.5, 0))
        mixer("m1", (7, 0), (8.5, 0))
        fft("b1", (9, 0), (11, 0))
    })
]

== RF and microwave <more-rf>

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *
    microstrip("t1", (0, 0), (2, 0))
    wilkinson("w1", (3.5, 0))
    coupler("c1", (6.5, 0))
    biast("b1", (9.5, 0))
    dipole("a1", (12, -0.3))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        microstrip("t1", (0, 0), (2, 0))
        wilkinson("w1", (3.5, 0))
        coupler("c1", (6.5, 0))
        biast("b1", (9.5, 0))
        dipole("a1", (12, -0.3))
    })
]

== Specialty <more-specialty>

Lamps, optics, mechanical analogues and vacuum tubes.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *
    neonlamp("l1", (0, 0), (2, 0))
    mzm("o1", (2.5, 0), (5.5, 0))
    spring("k1", (6, 0), (8, 0))
    damper("c1", (8.5, 0), (10.5, 0))
    triode("v1", (12, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        neonlamp("l1", (0, 0), (2, 0))
        mzm("o1", (2.5, 0), (5.5, 0))
        spring("k1", (6, 0), (8, 0))
        damper("c1", (8.5, 0), (10.5, 0))
        triode("v1", (12, 0))
    })
]

= Placement and wiring tools <tools>

== Placing by a pin <pin>

`pin` puts a chosen anchor on the node instead of the symbol's origin, so an op-amp's `+` input lands exactly where a wire ends, with no offsets to work out.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *
    wire((0, 0), (2, 0))
    opamp("u1", (2, 0), pin: "plus")
    wire("u1.out", (rel: (1, 0)))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        wire((0, 0), (2, 0))
        opamp("u1", (2, 0), pin: "plus")
        wire("u1.out", (rel: (1, 0)))
    })
]

== Junction dots and wire labels <junctions>

`circuit(junctions: true)` puts a dot wherever three or more wires meet or a wire ends on another; bare crossings stay without one. Wires take a `label` and a flow arrow `f` next to the current `i`.

#schema(code: ```typst
#ohmage.circuit(junctions: true, {
    import ohmage: *
    resistor("r1", (0, 0), (3, 0))
    resistor("r2", (3, 0), (3, -2))
    wire((3, 0), (5, 0), label: $V_"out"$)
    wire((0, -2), (5, -2), i: $i$)
})
```)[
    #ohmage.circuit(junctions: true, {
        import ohmage: *
        resistor("r1", (0, 0), (3, 0))
        resistor("r2", (3, 0), (3, -2))
        wire((3, 0), (5, 0), label: $V_"out"$)
        wire((0, -2), (5, -2), i: $i$)
    })
]

== Sparks <sparks>

Sparks are prebuilt subcircuits with anchors to wire them in: `voltage-divider`, `rc-lowpass`, `inverting-amplifier`, `noninverting-amplifier`, `hbridge` and `rectifier-bridge`.

#schema(code: ```typst
#ohmage.circuit({
    import ohmage: *
    sparks.inverting-amplifier("a1", (0, 0))
    sparks.rectifier-bridge("b1", (8, 0))
})
```)[
    #ohmage.circuit({
        import ohmage: *
        sparks.inverting-amplifier("a1", (0, 0))
        sparks.rectifier-bridge("b1", (8, 0))
    })
]

= Symbol catalog <catalog>

Every symbol ohmage exports, in IEC and IEEE style, with the call that draws it. Each row links to the symbol's pin map and example further down, and each example links back to its row. Connect a wire to a pin as `"name.pin"`, for example `wire("u1.out", (rel: (1, 0)))`.

// Built from the gallery source, the same data as SYMBOLS.md: rows of
// ("id", "group", "description", call), with the a/b shorthands written out as coordinates
#let catalog = (read("/docs/gallery/entries.typ")
    .split("\n")
    .map(line => line.match(regex(`^\s*\("([^"]+)", "([^"]+)", "([^"]+)", (.*)\),$`.text)))
    .filter(m => m != none)
    .map(m => {
        let (id, group, desc, code) = m.captures
        code = code
            .replace("\"x\"", "\"u1\"", count: 1)
            .replace(regex(", a([,)])"), c => ", (0, 0)" + c.captures.first())
            .replace(regex(", b([,)])"), c => ", (2, 0)" + c.captures.first())
            .replace("(a, ", "((0, 0), ")
            .replace("(a)", "((0, 0))")
        (id: id, group: group, desc: desc, code: code)
    }))
#let catalog-pins = json("/docs/gallery/pins.json")

#let catalog-img(id, kind) = html.elem("img", attrs: (
    src: "gallery/" + id + "-" + kind + ".svg",
    alt: id + " " + kind,
    loading: "lazy",
    style: "max-height: 6rem; max-width: 9rem; display: inline",
))

#for group in catalog.map(e => e.group).dedup() [
    == #group

    #html.elem("table", {
        html.elem("thead", html.elem("tr", {
            for h in ("IEC", "IEEE", "Description", "Usage", "Pins") { html.elem("th", h) }
        }))
        html.elem("tbody", for e in catalog.filter(e => e.group == group) {
            html.elem("tr", attrs: (id: "row-" + e.id), {
                html.elem("td", catalog-img(e.id, "iec"))
                html.elem("td", catalog-img(e.id, "ieee"))
                html.elem("td", e.desc)
                html.elem("td", raw(e.code, lang: "typst"))
                html.elem("td", link("#pins-" + e.id)[example])
            })
        })
    })
]

== Pin maps and examples

Each symbol with its pins marked in red and named, and the code that draws it.

#for e in catalog {
    let pins = catalog-pins.at(e.id, default: ()).map(p => if p == "default" { "\"u1\"" } else { "\"u1." + p + "\"" })
    html.elem("section", attrs: (id: "pins-" + e.id), {
        html.elem("h3", e.id)
        html.elem("p", e.desc)
        // Twice the SVG's natural size so the pin names stay readable
        html.elem("img", attrs: (src: "gallery/" + e.id + "-pins.svg", alt: e.id + " pins", loading: "lazy", style: "zoom: 2"))
        raw(
            block: true,
            lang: "typst",
            "#ohmage.circuit({\n    import ohmage: *\n    " + e.code + "\n"
                + if pins.len() > 0 { "    // connect to " + pins.join(", ") + "\n" } else { "" }
                + "})",
        )
        html.elem("p", link("#row-" + e.id)[Back to the table])
    })
}

= Custom symbols <custom-symbols>

Ohmage will take care of styles, positioning and anchors for you. All you need to do is draw the symbol. The symbol in the example below is just a rectangle, you can use it as a starting point to draw your own symbols.

#schema(code: ```typst
#import "@preview/ohmage:26.12.6": cetz

#let custom(name, ..params) = {
    let const = (w:2, h:1)

    let draw(ctx, position, style) = {
        interface(
            (-const.w / 2, -const.h / 2),
            (const.w / 2, const.h / 2),
            io: position.len() < 2
        )

        // pass style to entire scope: `cetz.draw.set-style(..style)`
        // or just a single item:
        cetz.draw.rect("bounds.north-east", "bounds.south-west", ..style)
    }
    symbol("my-custom-component", name, draw: draw, ..params)
}

#ohmage.circuit({
    custom("c1", (0, 0), (5, 0))
})
```)[
    #{
        let custom(name, ..params) = {
            let const = (w: 2, h: 1)
            let draw(ctx, position, style) = {
                ohmage.interface(
                    (-const.w / 2, -const.h / 2),
                    (const.w / 2, const.h / 2),
                    io: position.len() < 2,
                )
                cetz.draw.rect("bounds.north-east", "bounds.south-west", ..style)
            }
            ohmage.symbol("my-custom-component", name, draw: draw, ..params)
        }

        ohmage.circuit({
            custom("c1", (0, 0), (5, 0))
        })
    }
]
