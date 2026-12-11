#import "@preview/cram-snap:0.2.2": theader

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
  [`ip dhcp excluded-address <VON-IP> [<BIS-IP>]`], [],
)

#table(
  theader[DHCP-Relay-Agent (am Interface der Clients)],
  [`ip helper-address <IP>`], [],
)
