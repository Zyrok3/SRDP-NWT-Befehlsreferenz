#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Routing Information Protocol (RIP)

#table(
  theader[RIP konfigurieren],
  [`router rip`], [],
  [`  version 2`], [],
  [`  no auto-summary`], [],
  [`  network <NETWORK>`], [],
  [`  passive-interface <INT>`], [],
)

#table(
  theader[Authentication],
  [`interface <INT>`], [],
  [`ip rip authentication key-chain <KEY-CHAIN>`], [],
)
