#import "@preview/cram-snap:0.2.2": theader

= Virtual Private Network (VPN)

== IPsec

#table(
  theader[ISAKMP-Policy konfigurieren],
  [`crypto isakmp policy <NUMBER>`], [],
  [`  authentication pre-share`], [],
  [`  encryption aes`], [],
  [`  hash sha256`], [],
  [`  group 16`], [],
  [`  lifetime <SEK>`], [],
)

#table(
  theader[Peer konfigurieren],
  [`crypto isakmp identity address`], [],
  [`crypto isakmp key <PW> address <IP>`], [],
  [`! DMVPN: address 0.0.0.0 0.0.0.0`], [],
)

#table(
  theader[Transform-Set konfigurieren],
  [`crypto ipsec transform-set <NAME> esp-aes esp-sha256-hmac`], [],
  [`  mode tunnel|transport`], [],
)

#table(
  theader[Crypto-Map konfigurieren],
  [`crypto map <NAME> <NUMBER> ipsec-isakmp`], [],
  [`  set transform-set <NAME>`], [],
  [`  match address <ACL>`], [],
  [`  set peer <IP>`], [],
  [`  set pfs group14`], [],
  [`  set security-association lifetime seconds <SEK>`], [],
  [`  set ikev2-profile <IKEV2-PROF>`], [],
  [`! ikev2-profile nur bei IKEv2-Crypto-Map`], [],
  [`! ACL auf der Gegenseite spiegelbildlich`], [],
)

#table(
  theader[Crypto-Map zuweisen (Outside-Interface)],
  [`interface <INT>`], [],
  [`  crypto map <NAME>`], [],
)

#table(
  theader[SA-Idle-Timeout (global)],
  [`crypto ipsec security-association idle-time <SEK>`], [],
  [`! 4 Stunden = 14400`], [],
)

== IPsec-VTI mit IKEv1

#table(
  theader[ISAKMP-Policy, Key, Transform-Set wie oben, dann:],
  [`crypto ipsec profile <IPSEC-PROF>`], [],
  [`  set transform-set <NAME>`], [],
  [`interface Tunnel<NR>`], [],
  [`  ip address <IP> <MASK>`], [],
  [`  tunnel source <INT>`], [],
  [`  tunnel destination <PEER-IP>`], [],
  [`  tunnel mode ipsec ipv4`], [],
  [`  tunnel protection ipsec profile <IPSEC-PROF>`], [],
  [`! keine Crypto-Map, Routing über den Tunnel`], [],
)

== GRE-Tunnel (Point-to-Point)

#table(
  theader[Tunnel konfigurieren (beide Seiten spiegeln)],
  [`interface Tunnel<NR>`], [],
  [`  ip address <IP> <MASK>`], [],
  [`  tunnel source <INT>|<IP>`], [],
  [`  tunnel destination <PEER-IP>`], [],
  [`! Default-Mode: tunnel mode gre ip`], [],
  [`ip route <REMOTE-LAN> <MASK> <TUNNEL-IP-GEGENSEITE>`], [],
)
== Dynamic Multipoint VPN (DMVPN)

#table(
  theader[Hub Config],
  [`interface Tunnel0`], [],
  [`  ip address <IP> <SUBNET>`], [],
  [`  no ip redirects`], [],
  [`  ip mtu 1400`], [],
  [`  ip tcp adjust-mss 1360`], [],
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
  [`  ip mtu 1400`], [],
  [`  ip tcp adjust-mss 1360`], [],
  [`  ip nhrp authentication <SHARED-SECRET>`], [],
  [`  ip nhrp map <HUB-IP-TUN> <HUB-IP>`], [],
  [`  ip nhrp map multicast <HUB-IP>`], [],
  [`  ip nhrp nhs <HUB-IP-TUN>`], [],
  [`  ip nhrp network-id 1`], [],
  [`  tunnel source <INT>`], [],
  [`  tunnel mode gre multipoint`], [],
  [`! Phase 1 statt mGRE: tunnel destination <HUB-IP>`], [],
)

#table(
  theader[Phase 2 / Phase 3],
  [`! P2 Hub:   ip ospf network broadcast + ip ospf priority 255`], [],
  [`! P2 Spoke: ip ospf network broadcast + ip ospf priority 0`], [],
  [`! P3 Hub:   ip nhrp redirect`], [],
  [`! P3 Spoke: ip nhrp shortcut`], [],
  [`! P3 alle:  ip ospf network point-to-multipoint`], [],
  [`! Wechsel P1->P2: zuerst no tunnel destination`], [],
  [`clear ip nhrp`], [],
)

#table(
  theader[DMVPN mit IPsec (Hub + Spokes)],
  [`crypto ipsec transform-set <TS> <ENC> <HASH>`], [],
  [`  mode transport`], [],
  [`crypto ipsec profile <PROFIL>`], [],
  [`  set transform-set <TS>`], [],
  [`interface Tunnel0`], [],
  [`  tunnel protection ipsec profile <PROFIL>`], [],
)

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
