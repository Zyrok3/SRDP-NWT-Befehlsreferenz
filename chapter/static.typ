#import "@preview/cram-snap:0.2.2": theader

= Statische Routen

#table(
  theader[Statische Route / Default-Route],
  [`ip route <NETWORK> <SUBMASK> <NEXT-HOP>|<INT>`], [],
  [`ip route <IP> 255.255.255.255 <NEXT-HOP>`], [],
  [`! Host-Route, z.B. zum Tunnel-/BGP-Peer`], [],
  [`ip route 0.0.0.0 0.0.0.0 <NEXT-HOP>`], [],
)

#table(
  theader[Floating Static Route (Backup)],
  [`ip route <NETWORK> <SUBMASK> <NEXT-HOP> <AD>`], [],
  [`! AD höher als die Hauptroute (z.B. 10), nur aktiv, wenn diese wegfällt`], [],
  [`ip route <NETWORK> <SUBMASK> <NEXT-HOP> track <TRACK-NUMBER>`], [],
  [`! Route verschwindet, wenn der Track down ist (IP SLA)`], [],
)
