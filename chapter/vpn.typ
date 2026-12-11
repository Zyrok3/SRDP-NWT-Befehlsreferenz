#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Virtual Private Network (VPN)

== IPsec

#table(
  theader[ISAKMP-Policy konfigurieren],
  [`crypto isakmp policy <NUMBER>`], [],
  [`  authentication <AUTH>`], [],
  [`  encryption <ENC>`], [],
  [`  group <NUMBER>`], [],
  [`  hash <HASH>`], [],
  [`  lifetime <NUMBER>`], [],
)

#table(
  theader[Peer konfigurieren],
  [`crypto isakmp identity address`], [],
  [`  crypto isakmp key <PW> address <IP>`], [],
)

#table(
  theader[Transform-Set konfigurieren],
  [`crypto ipsec transform-set <NAME> <ENC> <HASH>`], [],
)

#table(
  theader[Crypto-Map konfigurieren],
  [`crypto map <NAME> <NUMBER> ipsec-isakmp`], [],
  [`  set transform-set <NAME>`], [],
  [`  match address <ACL>`], [],
  [`  set peer <IP>`], [],
)

#table(
  theader[Crypto-Map zuweisen (auf einem Interface)],
  [`crypto map <NAME>`], [],
)
#colbreak(weak: true)
== Dynamic Multipoint VPN (DMVPN)

#table(
  theader[Hub Config],
  [`interface Tunnel0`], [],
  [`  ip address <IP> <SUBNET>`], [],
  [`  no ip redirects`], [],
  [`  ip mtu 1440`], [],
  [`  ip nhrp authentication <SHARED-SECRET>`], [],
  [`  ip nhrp map multicast dynamic`], [],
  [`  ip nhrp network-id 1`], [],
  [`  tunnel source <INT>`], [],
  [`  tunnel mode gre multipoint`], [],
)

#table(
  theader[Spoke Config],
  [`interface Tunnel0`], [],
  [`  ip address <IP> <SUBNET>`], [],
  [`  no ip redirects`], [],
  [`  ip mtu 1440`], [],
  [`  ip nhrp authentication <SHARED-SECRET>`], [],
  [`  ip nhrp map multicast dynamic`], [],
  [`  ip nhrp map <HUB-IP-TUN> <HUB-IP>`], [],
  [`  ip nhrp map multicast <HUB-IP>`], [],
  [`  ip nhrp nhs <HUB-IP-TUN>`], [],
  [`  ip nhrp network-id 1`], [],
  [`  tunnel source <INT>`], [],
  [`  tunnel mode gre multipoint`], [],
)

== FlexVPN (Hub & Spoke)

=== Hub

#table(
  theader[IKEv2-Keyring anlegen],
  [`crypto ikev2 keyring IKEV2_KEYRING`], [],
  [`  peer SPOKE_ROUTERS`], [],
  [`    address 0.0.0.0 0.0.0.0`], [],
  [`    pre-shared-key local <SHARED-SECRET>`], [],
  [`    pre-shared-key remote <SHARED-SECRET>`], [],
)

#table(
  theader[AAA-Services initialisieren],
  [`aaa new-model`], [],
  [`aaa authorization network FLEXVPN_LOCAL local`], [],
)

#table(
  theader[IKEv2 Authorization-Policy anlegen],
  [`crypto ikev2 authorization policy IKEV2_AUTHORIZATION`], [],
  [`  route set interface`], [],
  [`  route set access-list FLEXVPN_ROUTES`], [],
)

#table(
  theader[Veröffentlichen einer Default-Route mit IKEv2-Routing],
  [`ip access-list standard FLEXVPN_ROUTES`], [],
  [`  permit any`], [],
)

#table(
  theader[IKEv2-Profile anlegen],
  [`crypto ikev2 profile IKEV2_PROFILE`], [],
  [`  match identity remote fqdn domain HTLW3R.AC.AT`], [],
  [`  identity local fqdn HUB.HTLW3R.AC.AT`], [],
  [`  authentication remote pre-share`], [],
  [`  authentication local pre-share`], [],
  [`  keyring local IKEV2_KEYRING`], [],
  [`  aaa authorization group psk list FLEXVPN_LOCAL IKEV2_AUTHORIZATION`], [],
  [`  virtual-template 1`], [],
)

#table(
  theader[IPsec-Profile mit IKEv2-Profile verknüpfen],
  [`crypto ipsec profile IPSEC_PROFILE`], [],
  [`  set ikev2-profile IKEV2_PROFILE`], [],
)

#table(
  theader[Loopback als "Vorlage" für ein Virtual-Template anlegen],
  [`int Loopback0`], [],
  [`  description FlexVPN-Hub`], [],
  [`  ip address <IP> <MASK>`], [],
)

#table(
  theader[Virtual-Template für Access-Interfaces anlegen],
  [`interface Virtual-Template 1 type tunnel`], [],
  [`  ip unnumbered <INT>`], [],
  [`  tunnel source <INT>`], [],
  [`  tunnel protection ipsec profile IPSEC_PROFILE`], [],
)
#colbreak(weak: true)
=== Spokes

#table(
  theader[IKEv2-Keyring anlegen],
  [`crypto ikev2 keyring IKEV2_KEYRING`], [],
  [`  peer HUB1`], [],
  [`    address <PEER-IP>`], [],
  [`    pre-shared-key local <SHARED-SECRET>`], [],
  [`    pre-shared-key remote <SHARED-SECRET>`], [],
)

#table(
  theader[AAA-Services initialisieren],
  [`aaa new-model`], [],
  [`aaa authorization network FLEXVPN_LOCAL local`], [],
)

#table(
  theader[IKEv2 Authorization-Policy anlegen],
  [`crypto ikev2 authorization policy IKEV2_AUTHORIZATION`], [],
  [`  route set interface`], [],
  [`  route set access-list FLEXVPN_ROUTES`], [],
)

#table(
  theader[Veröffentlichen eines privaten Netzes an den Peer via IKEv2-Routing],
  [`ip access-list standard FLEXVPN_ROUTES`], [],
  [`  permit <IP> <WILDCARD>`], [],
)

#table(
  theader[IKEv2-Profile anlegen],
  [`crypto ikev2 profile IKEV2_PROFILE`], [],
  [`  match identity remote fqdn HUB.HTLW3R.AC.AT`], [],
  [`  identity local fqdn SPOKE1.HTLW3R.AC.AT`], [],
  [`  authentication remote pre-share`], [],
  [`  authentication local pre-share`], [],
  [`  keyring local IKEV2_KEYRING`], [],
  [`  aaa authorization group psk list FLEXVPN_LOCAL IKEV2_AUTHORIZATION`], [],
)

#table(
  theader[IPsec-Profile mit IKEv2-Profile verknüpfen],
  [`crypto ipsec profile IPSEC_PROFILE`], [],
  [`  set ikev2-profile IKEV2_PROFILE`], [],
)
#colbreak(weak: true)
#table(
  theader[Tunnel-Interface anlegen und IPsec-Profile anwenden],
  [`interface Tunnel 0`], [],
  [`  ip address <IP> <SUBNET>`], [],
  [`  tunnel source <INT>`], [],
  [`  tunnel destination <IP>`], [],
  [`  tunnel protection ipsec profile IPSEC_PROFILE`], []
)

== Front-Door-VRFs

VRFs bei doppelten Default-Routen. Wenn gesamter Traffic über Hauptstandort laufen soll.

#table(
  theader[Anlegen eines VRFs],
  [`vrf definition FVRF`], [],
  [`  address-family ipv4 unicast`], [],
)

#table(
  theader[VRF auf Interface Richtung ISP anwenden],
  [`interface <INT>`], [],
  [`  vrf forwarding FVRF`], [],
)

#table(
  theader[Default-Route in VRF Richtung ISP anlegen],
  [`ip route vrf FVRF 0.0.0.0 0.0.0.0 1.1.1.254`], [],
)

#table(
  theader[VRF auf IKEv2 Profile anwenden],
  [`crypto ikev2 profile IKEV2_PROFILE`], [],
  [`  match fvrf FVRF`], [],
)

#table(
  theader[VRF für Tunnelaufbau verwenden (Hub)],
  [`interface Virtual-Template 1 type tunnel`], [],
  [`  tunnel vrf FVRF`], [],
)

#table(
  theader[VRF für Tunnelaufbau verwenden (Spoke)],
  [`interface Tunnel 0`], [],
  [`  tunnel vrf FVRF`], [],
)
