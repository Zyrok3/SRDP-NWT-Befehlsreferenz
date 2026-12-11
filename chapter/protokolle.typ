#import "@preview/cram-snap:0.2.2": theader

= Erlauben von Protokollen (ACL)
#table(
  columns: 3,
  align: left,
  [*Protokoll*], [*Port/Protokoll*], [*Multicast-Adresse*],
  table.cell(rowspan: 2, [*OSPF*]), table.cell(
    rowspan: 2,
    "ospf",
  ), [224.0.0.5 (All OSPF Routers)], [224.0.0.6 (All OSPF DR/BDR)],
  [*EIGRP*], [eigrp], [224.0.0.10],
  [*RIP*], [udp 520], [224.0.0.9 (RIP v2)],
  [*LDP*], [udp/tcp 646], [224.0.0.2],
  [*Syslog*], [udp 514], [-],
  [*HSRP*], [udp 1985], [v1: 224.0.0.2 / v2: 224.0.0.102],
  [*ISAKMP*], [udp 500 (isakmp)], [-],
  [*NAT-T*], [udp 4500 (non500-isakmp)], [-],
  [*IPsec ESP*], [esp], [-],
  [*IPsec AH*], [ahp], [-],
  [*IKEv2*], [udp 500 / udp 4500], [-],
  [*GRE*], [gre], [-],
  [*BGP*], [tcp 179 (bgp)], [-],
  [*DHCP*], [udp 67/68], [-],
  [*DNS*], [tcp/udp 53], [-],
  [*SSH*], [tcp 22], [-],
  [*Telnet*], [tcp 23], [-],
  [*HTTP*], [tcp 80], [-],
  [*HTTPS*], [tcp 443], [-],
  [*traceroute*], [udp 33434-33534], [-],
)
