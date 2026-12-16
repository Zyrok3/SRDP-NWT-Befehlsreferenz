#import "@preview/cram-snap:0.2.2": theader

= Virtual Private Network (VPN)

== IKEv2 Proposal / Policy

#table(
  theader[Eigenes Proposal (sonst Smart Defaults)],
  [`crypto ikev2 proposal <PROP>`], [],
  [`  encryption aes-cbc-256`], [],
  [`  integrity sha256`], [],
  [`  group 14`], [],
  [`crypto ikev2 policy <POL>`], [],
  [`  proposal <PROP>`], [],
)

== FlexVPN Site-to-Site (sVTI)

#table(
  theader[IKEv2 + Tunnel (Gegenseite spiegeln)],
  [`crypto ikev2 keyring <KR>`], [],
  [`  peer <NAME>`], [],
  [`    address <PEER-IP>`], [],
  [`    pre-shared-key <SHARED-SECRET>`], [],
  [`crypto ikev2 profile <IKEV2-PROF>`], [],
  [`  match identity remote address <PEER-IP> 255.255.255.255`], [],
  [`  identity local address <EIGENE-IP>`], [],
  [`  authentication remote pre-share`], [],
  [`  authentication local pre-share`], [],
  [`  keyring local <KR>`], [],
  [`crypto ipsec profile <IPSEC-PROF>`], [],
  [`  set ikev2-profile <IKEV2-PROF>`], [],
  [`interface Tunnel <NR>`], [],
  [`  ip address <IP> <MASK>`], [],
  [`  tunnel source <INT>`], [],
  [`  tunnel destination <PEER-IP>`], [],
  [`  tunnel mode ipsec ipv4`], [],
  [`  tunnel protection ipsec profile <IPSEC-PROF>`], [],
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

#table(
  theader[Tunnel-Interface anlegen und IPsec-Profile anwenden],
  [`interface Tunnel 0`], [],
  [`  ip address <IP> <SUBNET>`], [],
  [`  tunnel source <INT>`], [],
  [`  tunnel destination <IP>`], [],
  [`  tunnel protection ipsec profile IPSEC_PROFILE`], []
)

=== Config Exchange (Adresse + Routen per IKEv2)

#table(
  theader[Hub],
  [`ip local pool <POOL> <START-IP> <END-IP>`], [],
  [`crypto ikev2 authorization policy <AUTH-POL>`], [],
  [`  pool <POOL>`], [],
  [`  route set remote ipv4 <NETWORK> <SUBMASK>`], [],
)

#table(
  theader[Spoke / Client],
  [`crypto ikev2 authorization policy <AUTH-POL>`], [],
  [`  route accept any`], [],
  [`interface Tunnel<NR>`], [],
  [`  ip address negotiated`], [],
  [`! Policy im Profil: aaa authorization group psk list <LISTE> <AUTH-POL>`], [],
)
