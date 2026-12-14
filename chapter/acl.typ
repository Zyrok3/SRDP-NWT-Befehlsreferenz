#import "@preview/cram-snap:0.2.2": theader

= Access Control Lists (ACLs)

#table(
  theader[Standard (nah am Ziel)],
  [`ip access-list standard <NUMBER|NAME>`], [],
  [`  [<SEQ>] permit|deny <SOURCE> <WILDCARD>`], [],
  [`  permit|deny host <IP> [log]`], [],
)

#table(
  theader[Extended (nah an der Quelle)],
  [`ip access-list extended <NUMBER|NAME>`], [],
  [`  [<SEQ>] permit|deny <PROTOCOL> <SOURCE> <WILDCARD> <DESTINATION> <WILDCARD> eq <PORT>`], [],
  [`  permit|deny <PROTOCOL> host <IP> host <IP> eq <PORT> [log]`], [],
)

#table(
  theader[Anwenden],
  [`interface <INT>`], [],
  [`  ip access-group <NAME> in|out`], [],
  [`! am Ende immer implizites deny ip any any`], [],
  [`no ip access-list extended <NAME>`], [],
  [`! vor dem Neu-Einfügen löschen, sonst bleiben alte Einträge`], [],
)

#table(
  theader[CBAC (Vorgänger der ZBF)],
  [`ip inspect name <NAME> tcp|udp|icmp`], [],
  [`interface <INT>`], [],
  [`  ip inspect <NAME> out`], [],
  [`  ip access-group <ACL> in`], [],
  [`! Rückverkehr wird dynamisch in der ACL geöffnet`], [],
)

#table(
  theader[Reflexive ACL],
  [`ip access-list extended <OUT-ACL>`], [],
  [`  permit tcp|udp|icmp any any reflect <REFL>`], [],
  [`ip access-list extended <IN-ACL>`], [],
  [`  evaluate <REFL>`], [],
  [`  deny ip any any`], [],
  [`! OUT-ACL out, IN-ACL in am selben Interface`], [],
)

#table(
  theader[Zeitgesteuerte ACL],
  [`time-range <NAME>`], [],
  [`  periodic weekdays 08:00 to 17:00`], [],
  [`ip access-list extended <ACL>`], [],
  [`  permit tcp any any eq <PORT> time-range <NAME>`], [],
)

#table(
  theader[Dynamische ACL (Lock-and-Key)],
  [`username <NAME> password <PW>`], [],
  [`username <NAME> autocommand access-enable host timeout <MIN>`], [],
  [`ip access-list extended <ACL>`], [],
  [`  permit tcp any host <ROUTER-IP> eq telnet`], [],
  [`  dynamic <NAME> timeout <MIN> permit ip any any`], [],
  [`! erst nach Telnet-Login auf den Router offen`], [],
)
