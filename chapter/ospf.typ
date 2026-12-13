#import "@preview/cram-snap:0.2.2": theader

= Open Shortest Path First (OSPF)

#table(
  theader[OSPF konfigurieren],
  [`router ospf <ID>`], [],
  [`  router-id <ID>`], [],
  [`  network <NETWORK> <WILDCARD> area <AREA-ID>`], [],
  [`  passive-interface <INT>`], [],
  [`  passive-interface default`], [],
  [`  no passive-interface <INT>`], [],
  [`  default-information originate`], [],
  [`  redistribute connected|static|bgp <AS> subnets`], [],
  [`! oder direkt am Interface:`], [],
  [`interface <INT>`], [],
  [`  ip ospf <ID> area <AREA-ID>`], [],
)

#table(
  theader[Priority / Netzwerktyp (am Interface)],
  [`ip ospf priority <0-255>`], [],
  [`! 0 = nie DR (DMVPN-Spokes Phase 2)`], [],
  [`ip ospf network broadcast|point-to-point|point-to-multipoint`], [],
  [`ip ospf cost <N>`], [],
  [`router ospf <ID>`], [],
  [`  auto-cost reference-bandwidth <MBIT>`], [],
  [`! reference-bandwidth auf allen Routern gleich`], [],
)

#table(
  theader[Authentication (am Interface)],
  [`ip ospf authentication message-digest`], [],
  [`ip ospf message-digest-key <ID> md5 <PW>`], [],
  [`! oder SHA per Key-Chain:`], [],
  [`ip ospf authentication key-chain <KEY-CHAIN>`], [],
  [`! für die ganze Area statt pro Interface:`], [],
  [`router ospf <ID>`], [],
  [`  area <AREA-ID> authentication message-digest`], [],
  [`! Key trotzdem am Interface: ip ospf message-digest-key`], [],
)
