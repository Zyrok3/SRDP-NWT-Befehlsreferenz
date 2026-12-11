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
)

#table(
  theader[CBAC (Vorgänger der ZBF)],
  [`ip inspect name <NAME> tcp|udp|icmp`], [],
  [`interface <INT>`], [],
  [`  ip inspect <NAME> out`], [],
  [`  ip access-group <ACL> in`], [],
  [`! Rückverkehr wird dynamisch in der ACL geöffnet`], [],
)
