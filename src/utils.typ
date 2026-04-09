#import "/src/deps.typ": cetz
#import cetz.draw: anchor

// Gives the anchor for the label depending on the component orientation in degrees
#let get-label-anchor(angle-deg) = {
    let angle = angle-deg.deg()
    let normalized-angle = calc.rem(if angle < 0 { angle + 360 } else { angle }, 360)

    let tolerance = 15

    if calc.abs(normalized-angle) < tolerance {
        return "south"
    } else if calc.abs(normalized-angle - 90) < tolerance {
        return "east"
    } else if calc.abs(normalized-angle - 180) < tolerance {
        return "north"
    } else if calc.abs(normalized-angle - 270) < tolerance {
        return "west"
    } else {
        if normalized-angle > 0 and normalized-angle < 90 {
            return "south-east"
        } else if normalized-angle > 90 and normalized-angle < 180 {
            return "north-east"
        } else if normalized-angle > 180 and normalized-angle < 270 {
            return "north-west"
        } else {
            return "south-west"
        }
    }
}

// Gives the opposite anchor
#let opposite-anchor(anchor) = {
    if anchor == "north" {
        "south"
    } else if anchor == "south" {
        "north"
    } else if anchor == "east" {
        "west"
    } else if anchor == "west" {
        "east"
    } else if anchor == "north-east" {
        "south-west"
    } else if anchor == "north-west" {
        "south-east"
    } else if anchor == "south-east" {
        "north-west"
    } else if anchor == "south-west" {
        "north-east"
    } else if anchor == "center" {
        "center"
    } else {
        panic("anchor not recognized: " + anchor)
    }
}

#let zigzag(ctx, nodes, axis, ratio, ..params) = {
    let generated = ()
    for i in range(nodes.len() - 1) {
        let p1 = nodes.at(i)
        let p2 = nodes.at(i + 1)
        let (ctx, p-mid) = cetz.coordinate.resolve(ctx, (p1, ratio, p2))

        let p-mid1 = if axis == "x" { (p-mid.at(0), p1.at(1)) } else { (p1.at(0), p-mid.at(1)) }
        let p-mid2 = if axis == "x" { (p-mid.at(0), p2.at(1)) } else { (p2.at(0), p-mid.at(1)) }

        cetz.draw.group(name: "p" + str(i) + "-p" + str(i + 1), {
            anchor("a", p-mid1)
            anchor("b", p-mid2)
        })
        generated = (..generated, p1, p-mid1, p-mid2)
    }
    cetz.draw.line(..generated, nodes.last(), ..params)
}
