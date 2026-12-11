#import "@preview/cram-snap:0.2.2": theader

= Grundkonfiguration

#table(
  theader[User erstellen],
  [`hostname <NAME>`], [],
  [`no ip domain-lookup`], [],
  [`username <NAME> privilege 15 algorithm-type scrypt secret <PW>`], [],
)

#table(
  theader[SSH konfigurieren (hostname + domain vor dem Key!)],
  [`ip domain-name <NAME>`], [],
  [`crypto key generate rsa modulus 2048`], [],
  [`ip ssh version 2`], [],
  [`line vty 0 <NUMBER>`], [],
  [`  login local`], [],
  [`  transport input ssh`], [],
)

#table(
  theader[AAA (danach gilt login local nicht mehr)],
  [`aaa new-model`], [],
  [`aaa authentication login <LISTE> local`], [],
  [`line con 0`], [],
  [`  login authentication <LISTE>`], [],
)
