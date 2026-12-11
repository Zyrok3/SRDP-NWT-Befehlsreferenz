#import "@preview/cram-snap:0.2.2": theader

= Network Address Translation (NAT)

#table(
  theader[Interface definieren],
  [`ip nat inside|outside`], [],
)
#table(
  theader[Statisches NAT definieren],
  [`ip nat inside source static <INSIDE LOCAL> <INSIDE GLOBAL>`], [],
)

#table(
  theader[Dynamisches NAT mit Pool],
  [`ip nat pool <NAME> <START-IP> <END-IP> netmask <MASK>`], [],
  [`ip nat inside source list <ACL> pool <NAME> [overload]`], [],
)

#table(
  theader[Port Address Translation (PAT) konfigurieren],
  [`ip access-list extended NAT`], [],
  [`  deny ip <LAN> <WC> <REMOTE-LAN> <WC>`], [],
  [`  permit ip <LAN> <WC> any`], [],
  [`ip nat inside source list NAT interface <INT> overload`], [],
  [`! deny = VPN-Traffic nicht NATen, sonst kein IPsec-Match`], [],
)
