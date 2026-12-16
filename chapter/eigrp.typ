#import "@preview/cram-snap:0.2.2": theader

= EIGRP

#table(
  theader[EIGRP konfigurieren],
  [`router eigrp <AS>`], [],
  [`  eigrp router-id <ID>`], [],
  [`  network <NETWORK> <WILDCARD>`], [],
  [`  passive-interface <INT>`], [],
  [`  no auto-summary`], [],
)

#table(
  theader[Authentication (am Interface)],
  [`ip authentication mode eigrp <AS> md5`], [],
  [`ip authentication key-chain eigrp <AS> <KEY-CHAIN>`], [],
)

