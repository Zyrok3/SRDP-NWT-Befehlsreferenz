#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Border Gateway Protocol (BGP)

#table(
  theader[AS konfigurieren],
  [`router bgp <AS>`], [],
  [`  bgp log-neighbor-changes`], [],
  [`  network <NETWORK> mask <SUBMASK>`], [],
  [`  neighbor <IP> remote-as <AS>`], [],
  [`  neighbor <IP> update-source <INT>`], [],
  [`  neighbor <IP> route-reflector`], [],
  [`  neighbor <IP> next-hop-self`], [],
  [`  neighbor <IP> default-originate`], [],
  [`  neighbor <IP> ebgp-multihop <AS>`], [],
)
