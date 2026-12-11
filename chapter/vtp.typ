#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= VLAN Trunking Protocol (VTP)

#table(
  theader[VTP konfigurieren],
  [`vtp mode <MODE>`], [],
  [`vtp domain <NAME>`], [],
  [`vtp password <PW>`], [],
  [`vtp version 3`], [],
)

#table(
  theader[Gerät als VTP-Primary hochstufen (im EXEC-mode)],
  [`vtp primary`], [],
)
