#import "@preview/cram-snap:0.2.2": theader

= Show-Befehle

#table(
  theader[Allgemein],
  [`show ip interface brief`], [],
  [`show run | section <TEXT>`], [],
  [`show vlan brief`], [],
  [`show interfaces trunk`], [],
  [`show cdp neighbor`], [],
  [`show ip route [<NETZ>]`], [],
  [`show ip route static`], [],
  [`show ip protocols`], [],
  [`ping <IP> source <INT>`], [],
  [`traceroute <IP> source <INT>`], [],
)

#table(
  theader[STP / Etherchannel / Port-Security],
  [`show spanning-tree vlan <VLAN ID>`], [],
  [`show spanning-tree mst`], [],
  [`show vtp status`], [],
  [`show etherchannel summary`], [],
  [`show port-security interface <INT>`], [],
)

#table(
  theader[DHCP / NAT / HSRP / ACL],
  [`show ip dhcp binding`], [],
  [`show ip dhcp snooping binding`], [],
  [`show ip nat translations`], [],
  [`show standby brief`], [],
  [`show track`], [],
  [`show access-lists`], [],
)

#table(
  theader[OSPF / EIGRP],
  [`show ip ospf neighbor`], [],
  [`show ip ospf interface brief`], [],
  [`show ip ospf database`], [],
  [`show ip eigrp neighbors`], [],
  [`show ip eigrp topology`], [],
  [`show ip rip database`], [],
  [`show ip route rip`], [],
)

#table(
  theader[MPLS / Logging],
  [`show mpls ldp neighbor`], [],
  [`show mpls forwarding-table`], [],
  [`show logging`], [],
)


#table(
  theader[BGP],
  [`show ip bgp summary`], [],
  [`show ip bgp`], [],
  [`show ip bgp <NETZ>`], [],
  [`show ip bgp neighbors <IP> advertised-routes`], [],
  [`show ip bgp neighbors <IP> routes`], [],
  [`show ip bgp neighbors <IP> received-routes`], [],
  [`! received-routes nur mit soft-reconfiguration inbound`], [],
  [`show ip bgp regexp <REGEX>`], [],
  [`show ip bgp community`], [],
  [`show bgp ipv6 unicast [summary]`], [],
  [`show route-map`], [],
  [`show ip prefix-list`], [],
)

#table(
  theader[VPN],
  [`show crypto isakmp sa`], [],
  [`show crypto ipsec sa`], [],
  [`show crypto ikev2 sa [detailed]`], [],
  [`show crypto session`], [],
  [`show dmvpn [detail]`], [],
  [`show ip nhrp`], [],
  [`show ip route next-hop-override`], [],
)

#table(
  theader[ZBF],
  [`show zone security [<ZONE>]`], [],
  [`show zone-pair security [<ZONE-PAIR>]`], [],
  [`show policy-map type inspect zone-pair sessions`], [],
)

#table(
  theader[Debugging],
  [`debug ip dhcp server packet`], [],
  [`debug crypto ikev2`], [],
  [`debug nhrp`], [],
  [`undebug all`], [],
)
