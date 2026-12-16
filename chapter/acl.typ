#import "@preview/cram-snap:0.2.2": theader

= Access Control Lists (ACLs)

#table(
  theader[Dynamische ACL (Lock-and-Key)],
  [`username <NAME> password <PW>`], [],
  [`username <NAME> autocommand access-enable host timeout <MIN>`], [],
  [`ip access-list extended <ACL>`], [],
  [`  permit tcp any host <ROUTER-IP> eq telnet`], [],
  [`  dynamic <NAME> timeout <MIN> permit ip any any`], [],
  [`! erst nach Telnet-Login auf den Router offen`], [],
)
