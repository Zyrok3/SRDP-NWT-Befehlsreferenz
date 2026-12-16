#import "@preview/cram-snap:0.2.2": theader

= Grundkonfiguration

#table(
  theader[User erstellen],
  [`hostname <NAME>`], [],
  [`no ip domain-lookup`], [],
  [`username <NAME> privilege 15 secret <PW>`], [],
  [`enable secret <PW>`], [],
)

#table(
  theader[SSH konfigurieren (hostname + domain vor dem Key!)],
  [`ip domain-name <NAME>`], [],
  [`crypto key generate rsa modulus <BITS>`], [],
  [`ip ssh version <NUMBER>`], [],
)

#table(
  theader[Konsole & VTY (vor Abgabe auf ALLEN Geräten!)],
  [`logging synchronous`], [],
  [`exec-timeout 0 0`], [],
  [`service password-encryption`], [],
)

#table(
  theader[AAA (danach gilt login local nicht mehr)],
  [`aaa new-model`], [],
  [`aaa authentication login <LISTE> local`], [],
  [`login authentication <LISTE>`], [],
)

#table(
  theader[Absicherung / Sonstiges],
  [`banner motd #<TEXT>#`], [],
  [`login block-for <SEK> attempts <N> within <SEK>`], [],
)
