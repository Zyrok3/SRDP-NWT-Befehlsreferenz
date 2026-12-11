#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Spanning Tree Protocol (STP)

#table(
  theader[STP-Mode setzen],
  [`spanning-tree mode <MODE>`], [],
)

#table(
  theader[Priority einstellen],
  [`spanning-tree vlan <ID> priority <NUMBER>`], [],
)

#table(
  theader[STP-Security],
  [`spanning-tree portfast`], [],
  [`spanning-tree bpduguard`], [],
)
