#import "@preview/cram-snap:0.2.2": theader

= Dynamic Host Configuration Protocol (DHCP)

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
)
