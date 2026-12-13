#import "@preview/cram-snap:0.2.2": theader

= VLAN Trunking Protocol (VTP)

#table(
  theader[VTP konfigurieren (Reihenfolge!)],
  [`vtp domain <NAME>`], [],
  [`vtp version 3`], [],
  [`vtp mode server|client|transparent`], [],
  [`vtp password <PW>`], [],
)

#table(
  theader[Gerät als VTP-Primary hochstufen (im EXEC-mode)],
  [`vtp primary vlan`], [],
)

#table(
  theader[VLAN / Trunk / Access],
  [`vlan <ID>`], [],
  [`  name <NAME>`], [],
  [`switchport trunk encapsulation dot1q`], [],
  [`switchport mode trunk`], [],
  [`switchport trunk allowed vlan <LISTE>`], [],
  [`switchport trunk native vlan <ID>`], [],
  [`switchport nonegotiate`], [],
  [`! nonegotiate = DTP aus (nur bei fixem trunk/access)`], [],
  [`switchport mode access`], [],
  [`switchport access vlan <ID>`], [],
)

#table(
  theader[Router-on-a-Stick],
  [`interface <INT>.<ID>`], [],
  [`  encapsulation dot1q <ID> [native]`], [],
  [`  ip address <IP> <MASK>`], [],
)

#table(
  theader[Nicht benötigte Ports deaktivieren],
  [`interface range <INT>-<NR>, <INT>-<NR>`], [],
  [`  shutdown`], [],
)

#table(
  theader[Layer-3-Switch (SVI)],
  [`ip routing`], [],
  [`interface vlan <ID>`], [],
  [`  ip address <IP> <MASK>`], [],
  [`  no shutdown`], [],
  [`interface <INT>`], [],
  [`  no switchport`], [],
  [`  ip address <IP> <MASK>`], [],
)

#table(
  theader[SPAN (Port Mirroring)],
  [`monitor session <NR> source interface <INT> [rx|tx|both]`], [],
  [`monitor session <NR> destination interface <INT>`], [],
)
