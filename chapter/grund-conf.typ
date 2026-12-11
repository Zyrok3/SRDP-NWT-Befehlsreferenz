#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Grundkonfiguration

#table(
  theader[User erstellen],
  [`username <NAME> privilege 15`], [],
  [`username <NAME> algorithm-type scrypt secret <PW>`], [],
)

#table(
  theader[SSH konfigurieren],
  [`ip domain-name <NAME>`], [],
  [`ip ssh version 2`], [],
  [`crypto key generate rsa modulus <NUMBER>`], [],
  [], [],
  [`line vty 0 <NUMBER>`], [],
  [`  login local`], [],
  [`  transport input ssh`], [],
)
