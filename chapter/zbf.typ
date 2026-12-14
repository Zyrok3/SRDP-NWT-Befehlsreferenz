#import "@preview/cram-snap:0.2.2": theader

= Zone-Based Firewall

#table(
  theader[Anlegen einer Class-Map (match-any = ODER)],
  [`class-map type inspect match-any <CLASSMAP-NAME>`], [],
  [`  match access-group name <ACCESS-LIST>`], [],
  [`  match protocol tcp|udp|icmp|http|https|ssh|dns`], [],
  [`class-map type inspect match-all <CLASSMAP-NAME>`], [],
  [`! match-all = UND, z.B. ACL (wer) + match protocol icmp (was)`], [],
  [`  match class-map <ANDERE-CLASSMAP>`], [],
)

#table(
  theader[Erstellen einer Policy-Map unter Verwendung einer Class-Map],
  [`policy-map type inspect <POLICYMAP-NAME>`], [],
  [`  class type inspect <CLASSMAP-NAME>`], [],
  [`    inspect|pass|drop`], [],
  [`  class class-default`], [],
  [`    drop log`], [],
)

#table(
  theader[Security-Zone anlegen],
  [`zone security <ZONE-NAME>`], [],
)

#table(
  theader[Zone-Pair anlegen (pro Richtung eins)],
  [`zone-pair security <ZONE-NAME>_to_<ZONE-NAME> source <ZONE-NAME> destination <ZONE-NAME>`], [],
  [`  service-policy type inspect <POLICYMAP-NAME>`], [],
  [`! Router selbst = Zone self`], [],
)

#table(
  theader[Interface mit einer Zone assoziieren (ganz zum Schluss)],
  [`interface <INT>`], [],
  [`  zone-member security <ZONE-NAME>`], [],
)

#table(
  theader[Regeln],
  [`! inspect = stateful, nur TCP/UDP/ICMP`], [],
  [`! pass = eine Richtung -> OSPF/EIGRP/GRE/ESP/HSRP in BEIDE`], [],
  [`! ohne zone-pair mit self: alles zum Router erlaubt`], [],
  [`! intra-zone (z.B. DMVPN->DMVPN) erlaubt`], [],
  [`! Tunnel-Interface in eigene Zone`], [],
)
