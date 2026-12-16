#import "@preview/cram-snap:0.2.2": theader

= Advanced BGP

#table(
  theader[BGP Peer Groups],
  [`router bgp <AS>`], [],
  [`  neighbor <PEER-GROUP> peer-group`], [],
  [`  neighbor <PEER-GROUP> remote-as <AS>`], [],
  [`  neighbor <PEER-GROUP> update-source <INT>`], [],
  [`  neighbor <PEER-GROUP> next-hop-self`], [],
  [`  neighbor <PEER-GROUP> route-map <MAP-NAME> in|out`], [],
  [`  neighbor <IP> peer-group <PEER-GROUP>`], [],
)

#table(
  theader[BGP-IPv6],
  [`ipv6 unicast-routing`], [],
  [`router bgp <AS>`], [],
  [`  bgp router-id <IPv4-ID>`], [],
  [`  neighbor <IPv6> remote-as <AS>`], [],
  [`  address-family ipv6`], [],
  [`    network <PREFIX>/<LEN>`], [],
  [`    neighbor <IPv6> activate`], [],
  [`! ohne IPv4: router-id manuell`], [],
  [`  no bgp default ipv4-unicast`], [],
  [`! sonst Neighbor auch in IPv4 aktiv`], [],
)

#table(
  theader[IPv6 Adressen / Prefix-List],
  [`interface <INT>`], [],
  [`  ipv6 address <PREFIX>/<LEN>`], [],
  [`  ipv6 address <PREFIX>/64 eui-64`], [],
  [`ipv6 prefix-list <NAME> seq <NUMBER> permit <PREFIX>/<LEN> [ge <N>] [le <N>]`], [],
  [`route-map <NAME> permit <NUMBER>`], [],
  [`  match ipv6 address prefix-list <NAME>`], [],
)

#table(
  theader[BGP Confederations],
  [`router bgp <SUB-AS>`], [],
  [`  bgp confederation identifier <CONFED-AS>`], [],
  [`  bgp confederation peers <ANDERE-SUB-AS>`], [],
  [`  neighbor <IP> remote-as <ANDERES-SUB-AS>`], [],
  [`  neighbor <IP> remote-as <EIGENES-SUB-AS>`], [],
  [`! Externe Peers: remote-as <CONFED-AS>`], [],
)


== BGP Manipulation

#table(
  theader[BGP Communities],
  [`ip bgp-community new-format`], [],
  [`route-map <NAME> permit <NUMBER>`], [],
  [`  set community <AS:NN> [additive]`], [],
  [`  set community no-export|no-advertise|local-AS`], [],
  [`! no-export: nicht an eBGP | no-advertise: an niemanden`], [],
  [`ip community-list <NUMBER> permit <AS:NN>`], [],
  [`route-map <NAME> permit <NUMBER>`], [],
  [`  match community <NUMBER>`], [],
  [`router bgp <AS>`], [],
  [`  neighbor <IP> send-community`], [],
)

