#import "@preview/cram-snap:0.2.2": theader

= Routing Information Protocol (RIP)

#table(
  theader[RIP konfigurieren],
  [`router rip`], [],
  [`  version 2`], [],
  [`  no auto-summary`], [],
  [`  network <NETWORK>`], [],
  [`  passive-interface <INT>`], [],
  [`  default-information originate`], [],
  [`  redistribute <PROTOKOLL> metric <HOPS>`], [],
)

#table(
  theader[Authentication (am Interface)],
  [`interface <INT>`], [],
  [`  ip rip authentication mode md5`], [],
  [`  ip rip authentication key-chain <KEY-CHAIN>`], [],
)
