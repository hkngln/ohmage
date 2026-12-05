#import "/src/lib.typ" as ohmage

/// Generates a test circuit with a small margin for test canvas
///
/// - body (none, array, element): content of the circuit to draw
/// -> content
#let test(body) = {
    set page(margin: 4pt, width: auto, height: auto)
    pagebreak(weak: true)
    ohmage.circuit(body)
}
