#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Show-Befehle

#table(
  theader[Allgemein],
  [`show ip interface [brief]`], [],
  [`show vlan [brief]`], [],
  [`show cdp neighbor`], [],
  [`show lldp`], [],
  [`show ip route`], [],
)

#table(
  theader[STP],
  [`show spanning-tree vlan <VLAN ID>`], [],
)

#colbreak(weak: false)

#table(
  theader[Etherchannel],
  [`show etherchannel`], [],
  [`show etherchannel summary`], [],
  [`show etherchannel port-channel`], [],
)

#table(
  theader[DHCP],
  [`show ip dhcp bindings`], [],
)

#table(
  theader[NAT],
  [`show ip nat translations`], [],
)

#table(
  theader[HSRP],
  [`show standby neighbors`], [],
)

#table(
  theader[ACL],
  [`show access-lists`], [],
)

#table(
  theader[OSPF],
  [`show ip ospf database`], [],
  [`show ip ospf neighbor`], [],
)

#table(
  theader[RIP],
  [`show ip rip database`], [],
  [`show ip rip neighbor`], [],
)

#table(
  theader[VPN],
  [`show crypto isakmp sa`], [],
  [`show crypto ipsec sa`], [],
  [`show crypto ikev2 sa`], [],
  [`show dmvpn`], [],
  [`show ip nhrp`], [],
)

#table(
  theader[Logging],
  [`show logging`], [],
  [`show vrf`], [],
)

#table(
  theader[ZBF],
  [`show zone security <ZONE>`], [],
  [`show zone-pair security <ZONE-PAIR>`], [],
)

#colbreak(weak: false)

#table(
  theader[BGP],
  [`show ip bgp`], [],
  [`show ip bgp neighbors`], [],
  [`show ip bgp summary`], [],
  [`show ip bgp community`], [],
  [`show ip bgp route-map`], [],
  [`show ip bgp filter-list`], [],
  [`show ip bgp prefix-list`], [],
  [`show ip bgp ipv4`], [],
  [`show ip bgp ipv6`], [],
)

#table(
  theader[VRF],
  [`show ip route vrf CUSTOMER_A`], [],
  [`show vrf`], [],
)

#table(
  theader[NET/RESTCONF],
  [`show platform software yang-management process`], [],
)

#table(
  theader[SNMP],
  [`show snmp`], [],
  [`show snmp user <USER_NAME>`], [],
  [`show snmp group`], [],
  [`show snmp sessions <brief)`], [],
  [`show snmp pending`], [],
)

#table(
  theader[Debugging],
  [`debug ip dhcp server packet`], [],
  [`undebug all`], [],
)
