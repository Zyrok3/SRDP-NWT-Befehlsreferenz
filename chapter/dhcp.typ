#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Dynamic Host Configuration Protocol (DHCP)

#table(
  theader[DHCP-Pool definieren],
  [`ip dhcp pool <NAME>`], [],
  [`  network <NETWORK> <SUBMASK>`], [],
  [`  default-router <IP>`], [],
  [`  dns-server <IP>`], [],
  [`  domain-name <NAME>`], [],
)

#table(
  theader[Adressen exkludieren],
  [`ip dhcp excluded-address <IP>`], [],
)

#table(
  theader[DHCP-Relay-Agent konfigurieren],
  [`ip helper-address <IP>`], [],
)
