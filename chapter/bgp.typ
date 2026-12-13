#import "@preview/cram-snap:0.2.2": theader

= Border Gateway Protocol (BGP)

#table(
  theader[AS konfigurieren],
  [`router bgp <AS>`], [],
  [`  bgp router-id <ID>`], [],
  [`  bgp log-neighbor-changes`], [],
  [`  network <NETWORK> mask <SUBMASK>`], [],
  [`! Netz muss exakt in der Routing-Tabelle stehen`], [],
  [`  neighbor <IP> remote-as <AS>`], [],
  [`  neighbor <IP> update-source <INT>`], [],
  [`  neighbor <IP> route-reflector-client`], [],
  [`  neighbor <IP> next-hop-self`], [],
  [`  neighbor <IP> default-originate`], [],
  [`  neighbor <IP> ebgp-multihop <TTL>`], [],
  [`  neighbor <IP> password <PW>`], [],
)

#table(
  theader[Fallen (iBGP / Confed)],
  [`! iBGP über Loopback: update-source + IGP nötig`], [],
  [`! next-hop-self auf iBGP-/Confed-Peers, sonst NH unerreichbar`], [],
  [`! Idle/Active = keine Session -> Route, AS, Quelle prüfen`], [],
)

#table(
  theader[Aggregation / Route Reflector / Limits],
  [`router bgp <AS>`], [],
  [`  aggregate-address <NETWORK> <SUBMASK> [summary-only]`], [],
  [`! summary-only = nur das Aggregat, keine Einzelnetze`], [],
  [`  neighbor <IP> next-hop-self all`], [],
  [`! all = auch für reflektierte iBGP-Routen (am RR)`], [],
  [`  bgp cluster-id <ID>`], [],
  [`! redundante RRs: gleiche cluster-id`], [],
  [`  neighbor <IP> maximum-prefix <N> [<SCHWELLE-%>] [warning-only]`], [],
)
