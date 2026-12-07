// Renders one gallery entry: typst compile --input name=<id> [--input variant=ieee]
#import "/src/lib.typ" as ohmage
#import "entries.typ": entries
#import "pins.typ": draw-pins

// White background so the SVGs stay readable in GitHub dark mode
#set page(width: auto, height: auto, margin: 14pt, fill: white)

#let name = sys.inputs.at("name")
#let found = entries.filter(entry => entry.at(0) == name)
#assert(found.len() == 1, message: "expected exactly one gallery entry named " + name)

#ohmage.circuit({
    ohmage.set-ohmage-style(variant: sys.inputs.at("variant", default: "iec"))
    found.first().at(3)
    // --input pins=true marks and names every anchor a wire can attach to
    if sys.inputs.at("pins", default: "false") == "true" { draw-pins(name) }
})
