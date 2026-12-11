#import "@preview/cetz:0.5.2"
#import "/src/lib.typ": canvas, edge, node

#set page(width: 6cm, height: 6cm, margin: 5pt)

#canvas({
  node((0, 0), [A], width: 2, height: 2, ports: (left: 0, top: 2, right: ("in", "out", "enable"), bottom: 1), name: "a")
  node((east-of: ("a", 1)), [B], width: 2, height: 2, ports: 2, name: "b")
  node((north-of: ("a", 1)), [C], width: 2, height: 2, ports: (bottom: 2, right: 1), name: "c")
  node((north-of: ("b", 1)), [D], width: 2, height: 2, ports: (bottom: 2, left: 1), name: "d")

  cetz.draw.get-ctx(ctx => {
    // Cover a per-side count and an integer applied to all four sides.
    for (anchor, expected) in (
      ("a.n.1", (0.5, 2, 0)),
      ("a.n.2", (1.5, 2, 0)),
      ("a.s.1", (1, 0, 0)),
      ("b.w.1", (3, 0.5, 0)),
      ("b.w.2", (3, 1.5, 0)),
      ("b.n.1", (3.5, 2, 0)),
      ("b.n.2", (4.5, 2, 0)),
      ("b.e.1", (5, 1.5, 0)),
      ("b.e.2", (5, 0.5, 0)),
      ("b.s.1", (4.5, 0, 0)),
      ("b.s.2", (3.5, 0, 0)),
    ) {
      let actual = cetz.coordinate.resolve(ctx, anchor).at(1)
      assert(
        cetz.vector.dist(actual, expected) < 1e-6,
        message: anchor + ": expected " + repr(expected) + ", got " + repr(actual),
      )
    }
  })

  edge("a.e.in", "b.w.2", stroke: red)
  edge("a.e.enable", "b.w.1", stroke: green)
  edge("a.n.1", "c.s.2", stroke: blue)
  edge("a.n.2", "c.s.1", stroke: blue)
  edge("b.n.1", "d.s.2", stroke: purple)
  edge("b.n.2", "d.s.1", stroke: purple)
  edge("c.e.1", "d.w.1", stroke: orange)
})
