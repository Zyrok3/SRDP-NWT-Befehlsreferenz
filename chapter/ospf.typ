#import "@preview/cram-snap:0.2.2": theader

= Open Shortest Path First (OSPF)

#table(
  theader[OSPF konfigurieren],
  [`router ospf <ID>`], [],
  [`router-id <ID>`], [],
  [`network <NETWORK> <WILDCARD> area <AREA-ID>`], [],
  [`passive-interface <INT>`], [],
)

#table(
  theader[Priority konfigurieren],
  [`priority <NUMBER>`], [],
  [`ip ospf priority <NUMBER>`], [],
)

#table(
  theader[Authentication],
  [`int <INT>`], [],
  [`ip ospf authentication key-chain <KEY-CHAIN>`], [],
)
