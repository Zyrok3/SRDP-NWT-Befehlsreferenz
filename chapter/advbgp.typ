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
  theader[BGP-IPv4 (Address-Family)],
  [`router bgp <AS>`], [],
  [`  neighbor <IP> remote-as <AS>`], [],
  [`  address-family ipv4`], [],
  [`    network <NETWORK> mask <SUBMASK>`], [],
  [`    neighbor <IP> activate`], [],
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
  [`! ohne IPv4: router-id von Hand setzen`], [],
  [`  no bgp default ipv4-unicast`], [],
  [`! sonst wird jeder Neighbor auch in IPv4 aktiviert`], [],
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
  columns: 3,
  align: left,
  [*Nr*], [*Attribut*], [*Gewinnt / Richtung*],
  [1], [Weight], [höher, nur lokal / IN],
  [2], [Local-Pref], [höher, ganzes AS / IN],
  [3], [lokal erzeugt], [network/aggregate],
  [4], [AS-Path], [kürzer / OUT (prepend)],
  [5], [Origin], [i vor e vor ?],
  [6], [MED], [niedriger / OUT],
  [7], [eBGP vor iBGP], [-],
  [8], [IGP-Metrik zum NH], [niedriger],
  [9], [Router-ID], [niedriger],
)

#table(
  theader[Merksatz],
  [`! Mein Traffic raus:  Weight/Local-Pref -> route-map IN`], [],
  [`! Traffic zu mir rein: Prepend/MED      -> route-map OUT`], [],
)

#table(
  theader[Route-Map anwenden + neu einlesen],
  [`router bgp <AS>`], [],
  [`  neighbor <IP> route-map <MAP-NAME> in|out`], [],
  [`clear ip bgp * soft`], [],
)

#table(
  theader[Setting Local Preference],
  [`route-map <MAP-NAME> permit <NUMBER>`], [],
  [`  set local-preference <VALUE>`], [],
  [`! global: bgp default local-preference <VALUE>`], [],
)

#table(
  theader[AS-Path Prepending],
  [`route-map <MAP-NAME> permit <NUMBER>`], [],
  [`  set as-path prepend <EIGENES-AS> <EIGENES-AS>`], [],
)

#table(
  theader[MED (Multi-Exit Discriminator)],
  [`route-map <MAP-NAME> permit <NUMBER>`], [],
  [`  set metric <VALUE>`], [],
  [`! optional, auch MED aus versch. AS vergleichen: bgp always-compare-med`], [],
)
#table(
  theader[Weight Attribute],
  [`route-map <MAP-NAME> permit <NUMBER>`], [],
  [`  set weight <VALUE>`], [],
  [`! oder: neighbor <IP> weight <VALUE>`], [],
)

#table(
  theader[BGP-Filter],
  [`router bgp <AS>`], [],
  [`  neighbor <IP> prefix-list <NAME> in|out`], [],
  [`  neighbor <IP> route-map <MAP-NAME> in|out`], [],
  [`  neighbor <IP> filter-list <AS-PATH-LIST> in|out`], [],
)

#table(
  theader[Prefix-List Example],
  [`ip prefix-list <NAME> seq <NUMBER> permit <NETWORK>/<LEN> [ge <N>] [le <N>]`], [],
  [`ip prefix-list <NAME> seq <NUMBER> deny <NETWORK>/<LEN>`], [],
  [`ip prefix-list preflist permit 192.168.0.0/16 ge 24 le 28`], [],
)

#table(
  theader[AS Path Filter],
  [`ip as-path access-list <NUMBER> permit|deny <REGEX>`], [],
  [`ip as-path access-list <NUMBER> permit ^<AS>$`], [],
  [`! ^$ = eigene Routen | _<AS>_ = AS im Pfad`], [],
  [`route-map <NAME> permit <NR>`], [],
  [`  match as-path <NUMBER>`], [],
)

#table(
  theader[Route Map Example],
  [`route-map <NAME> permit|deny <NUMBER>`], [],
  [`  match ip address prefix-list <NAME>`], [],
  [`  set <ATTRIBUTE MANIPULATION>`], [],
  [`route-map <NAME> permit <NUMBER>`], [],
  [`! Explizites Permit-Statement angeben, sonst implizites Deny`], [],
)

#table(
  theader[Blacklist],
  [`route-map <NAME> deny <NUMBER>`], [],
  [`  match <CONDITION>`], [],
  [`route-map <NAME> permit <NUMBER>`], [],
)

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

#table(
  theader[Soft Reconfiguration],
  [`router bgp <AS>`], [],
  [`  neighbor <IP> soft-reconfiguration inbound`], [],
  [`clear ip bgp <IP> soft in|out`], [],
)

#table(
  theader[BGP Multipath],
  [`router bgp <AS>`], [],
  [`  maximum-paths <NUMBER>`], [],
  [`! Weight, LP, Origin, MED, IGP-Metrik gleich, AS-Path identisch`], [],
  [`  bgp bestpath as-path multipath-relax`], [],
  [`! AS-Path nur gleich lang -> auch über versch. Provider`], [],
  [`  maximum-paths ibgp <NUMBER>`], [],
)

#table(
  theader[Dampening],
  [`router bgp <AS>`], [],
  [`  bgp dampening <HALF-LIFE> <REUSE> <SUPPRESS> <MAX-SUPPRESS>`], [],
  [`! Default: 15 750 2000 60`], [],
  [`show ip bgp dampening dampened-paths`], [],
)

#table(
  theader[Auto Summary (Default aus)],
  [`router bgp <AS>`], [],
  [`  auto-summary`], [],
  [`! fasst nur redistributete Netze klassenweise zusammen`], [],
)

#table(
  theader[Origin / Redistribution mit Route-Map],
  [`route-map <NAME> permit <NUMBER>`], [],
  [`  set origin igp|incomplete`], [],
  [`router bgp <AS>`], [],
  [`  redistribute connected|static|ospf <ID> route-map <NAME>`], [],
)
