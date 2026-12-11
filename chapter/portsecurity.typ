#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Port-Security

#table(
  theader[Port-Security aktivieren],
  [`switchport port-security`], [],
)

#table(
  theader[Violation-Mode setzen],
  [`switchport port-security violation <MODE>`], [],
)

#table(
  theader[Maximum an MAC-Adressen definieren],
  [`switchport port-security maximum <NUMBER>`], [],
)

#table(
  theader[Aging definieren],
  [`switchport port-security aging time <NUMBER>`], [],
)
