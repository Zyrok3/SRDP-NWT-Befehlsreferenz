#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Network Address Translation (NAT)

#table(
  theader[Interface definieren],
  [`ip nat <inside/outside>`], [],
)
#colbreak(weak: true)
#table(
  theader[Statisches NAT definieren],
  [`ip nat inside source static <INSIDE LOCAL> <INSIDE GLOBAL>`], [],
)

#table(
  theader[Port Address Translation (PAT) konfigurieren],
  [`access-list <NUMBER> permit <NETWORK> <WILDCARD>`], [],
  [`ip nat inside source list <NUMBER> interface <INT> overload`], [],
)
