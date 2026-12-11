#import "@preview/cram-snap:0.2.2": theader

= Zone-Based Firewall

#table(
  theader[Anlegen einer Class-Map],
  [`class-map type inspect match-any <CLASSMAP-NAME>`], [],
  [`  match access-group name <ACCESS-LIST>`], [],
)
#colbreak(weak: false)

#table(
  theader[Erstellen einer Policy-Map unter Verwendung einer Class-Map],
  [`policy-map type inspect <POLICYMAP-NAME>`], [],
  [`  class type inspect <CLASSMAP-NAME>`], [],
  [`    inspect`], [],
  [`  class class-default`], [],
  [`    drop`], [],
)

#table(
  theader[Security-Zone anlegen],
  [`zone security <ZONE-NAME>`], [],
)

#table(
  theader[Zone-Pair anlegen],
  [`zone-pair security <ZONE-NAME>_to_<ZONE-NAME> source <ZONE-NAME> destination <ZONE-NAME>`], [],
  [`  service-policy type inspect <POLICYMAP-NAME>`], [],
)

#table(
  theader[Interface mit einer Zone assoziieren],
  [`interface <INT>`], [],
  [`  zone-member security <ZONE-NAME>`], [],
)
