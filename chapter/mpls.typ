#import "@preview/cram-snap:0.2.2": theader

= MPLS

#table(
  theader[MPLS / LDP (alle Core-Links, P und PE)],
  [`ip cef`], [],
  [`mpls label protocol ldp`], [],
  [`mpls ldp router-id Loopback0 force`], [],
  [`interface <INT>`], [],
  [`  mpls ip`], [],
  [`! oder: router ospf <ID>`], [],
  [`!   mpls ldp autoconfig`], [],
)
