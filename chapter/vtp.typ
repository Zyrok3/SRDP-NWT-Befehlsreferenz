#import "@preview/cram-snap:0.2.2": theader

= VLAN Trunking Protocol (VTP)

#table(
  theader[VTP konfigurieren (Reihenfolge!)],
  [`vtp domain <NAME>`], [],
  [`vtp version 3`], [],
  [`vtp mode server|client|transparent`], [],
  [`vtp password <PW>`], [],
)

#table(
  theader[Gerät als VTP-Primary hochstufen (im EXEC-mode)],
  [`vtp primary vlan`], [],
)

#table(
  theader[VLAN],
  [`vlan <ID>`], [],
  [`  name <NAME>`], [],
)

#table(
  theader[SPAN (Port Mirroring)],
  [`monitor session <NR> source interface <INT> [rx|tx|both]`], [],
  [`monitor session <NR> destination interface <INT>`], [],
)
