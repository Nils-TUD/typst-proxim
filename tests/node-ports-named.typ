// Test named port lookup, clockwise order, and spacing on every side.
#import "@preview/cetz:0.5.2"
#import "/src/lib.typ": canvas, node, edge

#set page(width: 11cm, height: 7cm, margin: 5pt)

#canvas({
  cetz.draw.group(name: "rack", {
    node(
      (0, 0),
      [Controller],
      width: 6,
      height: 4,
      ports: (
        left: ("enable", "reset"),
        top: ("clock", "sync"),
        right: ("send", "ready", "receive"),
        bottom: ("power", "ground"),
      ),
      name: "controller",
    )
  })

  node(
    (8, 0),
    [Device],
    width: 2,
    height: 4,
    ports: (left: ("send", "receive"), bottom: 1),
    name: "device",
  )

  cetz.draw.get-ctx(ctx => {
    // West runs bottom to top, north left to right, east top to bottom,
    // and south right to left. Ports sit at the centers of equal segments.
    for (anchor, expected) in (
      ("rack.controller.w.enable", (0, 1, 0)),
      ("rack.controller.w.reset", (0, 3, 0)),
      ("rack.controller.n.clock", (1.5, 4, 0)),
      ("rack.controller.n.sync", (4.5, 4, 0)),
      ("rack.controller.e.send", (6, 10 / 3, 0)),
      ("rack.controller.e.ready", (6, 2, 0)),
      ("rack.controller.e.receive", (6, 2 / 3, 0)),
      ("rack.controller.s.power", (4.5, 0, 0)),
      ("rack.controller.s.ground", (1.5, 0, 0)),
      ("device.w.send", (8, 1, 0)),
      ("device.w.receive", (8, 3, 0)),
      ("device.s.1", (9, 0, 0)),
    ) {
      let actual = cetz.coordinate.resolve(ctx, anchor).at(1)
      assert(
        cetz.vector.dist(actual, expected) < 1e-6,
        message: anchor + ": expected " + repr(expected) + ", got " + repr(actual),
      )
    }
  })

  edge((-0.5, 1), "rack.controller.w.enable", stroke: blue)
  edge((-0.5, 3), "rack.controller.w.reset", stroke: red)
  edge((1.5, 4.5), "rack.controller.n.clock", stroke: blue)
  edge((4.5, 4.5), "rack.controller.n.sync", stroke: red)
  edge("rack.controller.e.send", "device.w.receive", stroke: blue)
  edge("device.w.send", "rack.controller.e.receive", stroke: red)
  edge("rack.controller.e.ready", (7, 2), stroke: green)
  edge((4.5, -0.5), "rack.controller.s.power", stroke: blue)
  edge((1.5, -0.5), "rack.controller.s.ground", stroke: red)
  edge("device.s.1", (9, -0.5), stroke: green)
})
