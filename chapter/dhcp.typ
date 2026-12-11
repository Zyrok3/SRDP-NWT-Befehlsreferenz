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
  theader[Manuelle Lease (fixe IP für einen Client)],
  [`ip dhcp pool <NAME>`], [],
  [`  host <IP> <MASK>`], [],
  [`  client-identifier <CLIENT-ID>`], [],
  [`  default-router <IP>`], [],
  [`! Client-ID nach erstem Lease: show ip dhcp binding`], [],
)

#table(
  theader[Router als DHCP-Client],
  [`interface <INT>`], [],
  [`  ip address dhcp`], [],
)

#table(
  theader[Adressen exkludieren],
  [`ip dhcp excluded-address <VON-IP> [<BIS-IP>]`], [],
)

#table(
  theader[DHCP-Relay-Agent (am Interface der Clients)],
  [`ip helper-address <IP>`], [],
)

#table(
  theader[DHCP Snooping (Switch)],
  [`ip dhcp snooping`], [],
  [`ip dhcp snooping vlan <ID>`], [],
  [`no ip dhcp snooping information option`], [],
  [`interface <INT>`], [],
  [`  ip dhcp snooping trust`], [],
  [`! trust nur Richtung DHCP-Server/Uplink`], [],
)
