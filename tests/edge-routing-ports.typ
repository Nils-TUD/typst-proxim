// Test that routed edges use port coordinates rather than snapping to node borders.
#import "@preview/cetz:0.5.2"
#import "/src/lib.typ": canvas, edge, node

#set page(width: 8cm, height: 11cm, margin: 5pt)

#canvas({
  cetz.draw.group(name: "rack", {
    node(
      (0, 0), [A], name: "a", width: 2, height: 2,
      ports: (right: ("out", "ready"), top: 1, bottom: 1),
    )
    node((0, 4), [C], name: "c", width: 2, height: 2, ports: (right: 1))
  })
  node(
    (4, 0), [B], name: "b", width: 2, height: 2,
    ports: (left: 2, right: 1, bottom: ("out",)),
  )
  node(
    (4, 6), [D], name: "d", width: 2, height: 2,
    ports: (bottom: 1, right: ("out",)),
  )

  edge("rack.a.e.out", "b.w.2", name: "horizontal", routing: "horizontal", stroke: blue)
  edge("rack.a.n.1", "rack.c", name: "vertical", routing: "vertical", stroke: red)
  edge("rack.c.e.1", "d.s.1", name: "two", routing: "2w-east", stroke: green)
  edge("b.e.1", "d.e.out", name: "three", routing: "3w-east", bend: 1, stroke: purple)
  edge("b.s.out", "rack.a.s.1", name: "curve", routing: "bezier", control: (3, -1.5), stroke: orange)

  cetz.draw.get-ctx(ctx => {
    // The bare, group-qualified target still snaps to C's south border.
    for (name, start, end) in (
      ("horizontal", "rack.a.e.out", "b.w.2"),
      ("vertical", "rack.a.n.1", "rack.c.south"),
      ("two", "rack.c.e.1", "d.s.1"),
      ("three", "b.e.1", "d.e.out"),
      ("curve", "b.s.out", "rack.a.s.1"),
    ) {
      for (anchor, target) in (("start", start), ("end", end)) {
        let endpoint = name + "." + anchor
        let (_, actual, expected) = cetz.coordinate.resolve(ctx, endpoint, target)
        assert(
          cetz.vector.dist(actual, expected) < 1e-6,
          message: endpoint + " should match " + target,
        )
      }
    }
  })
})
