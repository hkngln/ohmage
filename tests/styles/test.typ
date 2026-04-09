#import "/tests/utils.typ": test
#import "/src/styles.typ": default
#import "/src/lib.typ" as zap
#import "/src/deps.typ": cetz

// Test CeTZ shapes styling
#test({
    import zap: *
    cetz.draw.set-style(rect: (stroke: 1pt + red))

    cetz.draw.rect((0, 0), (3, 3))
})

// Default variant output
#let user-style = (:)
#let ctx = (:)
#let resolved-style = cetz.styles.resolve(ctx, base: default, merge: user-style)
#assert.eq(resolved-style.variant, "iec")

// Default symbol-specific auto resolution
#let user-style = (:)
#let ctx = (:)
#let resolved-style = cetz.styles.resolve(ctx, base: default, merge: user-style, root: ("resistor"))
#assert.eq(resolved-style.variant, "iec")

// Inline variant overrides global variant
#let user-style = (variant: "alt")
#let ctx = (variant: "ieee")
#let resolved-style = cetz.styles.resolve(ctx, base: default, merge: user-style)
#assert.eq(resolved-style.variant, "alt")

// Inline variant overrides default variant
#let user-style = (variant: "alt")
#let ctx = (:)
#let resolved-style = cetz.styles.resolve(ctx, base: default, merge: user-style)
#assert.eq(resolved-style.variant, "alt")

// Global variant overrides default variant
#let user-style = (:)
#let ctx = (variant: "alt")
#let resolved-style = cetz.styles.resolve(ctx, base: default, merge: user-style)
#assert.eq(resolved-style.variant, "alt")

// Inline variant overrides symbol-specific default variant
#let user-style = (variant: "alt")
#let ctx = (:)
#let resolved-style = cetz.styles.resolve(ctx, base: default, merge: user-style, root: ("resistor"))
#assert.eq(resolved-style.variant, "alt")

// Global symbol-specific variant overrides default variant
#let user-style = (:)
#let ctx = (resistor: (variant: "alt"))
#let resolved-style = cetz.styles.resolve(ctx, base: default, merge: user-style, root: ("resistor"))
#assert.eq(resolved-style.variant, "alt")

// Global symbol-specific global variant resolution
#let user-style = (variant: "alt")
#let ctx = (resistor: (variant: "ieee"))
#let resolved-style = cetz.styles.resolve(ctx, base: default, merge: user-style, root: ("resistor"))
#assert.eq(resolved-style.variant, "alt")