#import "@preview/cram-snap:0.2.2": theader

= Basics

#table(
  theader[SSH / VTY / Sonstiges],
  [`line vty 0 <NUMBER>`], [],
  [`  login local`], [],
  [`  transport input ssh|telnet ssh`], [],
  [`  access-class <ACL> in`], [],
  [`! access-class: nur diese Quellen auf die VTYs`], [],
  [`ip ssh time-out <SEK>`], [],
  [`ip ssh authentication-retries <N>`], [],
  [`ip http server`], [],
  [`ip http secure-server`], [],
  [`ip default-gateway <IP>`], [],
  [`! default-gateway: Gerät ohne ip routing`], [],
)

#table(
  theader[Trunk / Access],
  [`switchport trunk encapsulation dot1q`], [],
  [`switchport mode trunk`], [],
  [`switchport trunk allowed vlan <LISTE>`], [],
  [`switchport trunk native vlan <ID>`], [],
  [`switchport nonegotiate`], [],
  [`! nonegotiate = DTP aus (nur bei fixem trunk/access)`], [],
  [`switchport mode access`], [],
  [`switchport access vlan <ID>`], [],
)
