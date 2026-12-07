// Pin names of every gallery entry, for scripts/gallery.sh:
// typst eval --root . --in docs/gallery/pin-list.typ 'query(<pins>).map(m => m.value)'
#import "/src/lib.typ" as ohmage
#import "/src/deps.typ": cetz
#import "entries.typ": entries
#import "pins.typ": find-pins

#for (id, group, desc, drawing) in entries {
    ohmage.circuit({
        drawing
        cetz.draw.get-ctx(ctx => cetz.draw.content((0, 0), [#metadata((
                id: id,
                pins: find-pins(ctx, id).map(p => p.name),
            )) <pins>]))
    })
}
