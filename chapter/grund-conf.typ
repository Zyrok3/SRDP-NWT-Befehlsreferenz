#import "@preview/cram-snap:0.2.2": theader

= Grundkonfiguration

#table(
  theader[User erstellen],
  [`hostname <NAME>`], [],
  [`no ip domain-lookup`], [],
  [`username <NAME> privilege 15 algorithm-type scrypt secret <PW>`], [],
  [`enable secret <PW>`], [],
)

#table(
  theader[SSH konfigurieren (hostname + domain vor dem Key!)],
  [`ip domain-name <NAME>`], [],
  [`crypto key generate rsa modulus 2048`], [],
  [`ip ssh version 2`], [],
  [`line vty 0 <NUMBER>`], [],
  [`  login local`], [],
  [`  transport input ssh|telnet ssh`], [],
  [`  access-class <ACL> in`], [],
  [`! access-class: nur diese Quellen dürfen auf die VTYs`], [],
)

#table(
  theader[Konsole & VTY (vor Abgabe auf ALLEN Geräten!)],
  [`line con 0`], [],
  [`  logging synchronous`], [],
  [`  exec-timeout 0 0`], [],
  [`line vty 0 <NUMBER>`], [],
  [`  logging synchronous`], [],
  [`  exec-timeout 0 0`], [],
  [`service password-encryption`], [],
  [`! verschlüsselt Klartext-PW in der Config (password 7)`], [],
)

#table(
  theader[AAA (danach gilt login local nicht mehr)],
  [`aaa new-model`], [],
  [`aaa authentication login <LISTE> local`], [],
  [`line con 0`], [],
  [`  login authentication <LISTE>`], [],
)

#table(
  theader[Absicherung / Sonstiges],
  [`banner motd #<TEXT>#`], [],
  [`login block-for <SEK> attempts <N> within <SEK>`], [],
  [`ip ssh time-out <SEK>`], [],
  [`ip ssh authentication-retries <N>`], [],
  [`ip http server`], [],
  [`ip http secure-server`], [],
  [`ip default-gateway <IP>`], [],
  [`! default-gateway: L2-Switch / Gerät ohne ip routing`], [],
)
