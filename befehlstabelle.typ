// Befehlstabelle (hochkant, Tabellenstil, kurze Beschreibungen)
// Bauen:            typst compile befehlstabelle.typ Befehlstabelle.pdf
// Ohne Basics:      typst compile --input basics=false befehlstabelle.typ Befehlstabelle.pdf
// Basics stehen am Ende auf eigenen Seiten und lassen sich so weglassen oder nicht mitdrucken.

#let stand = sys.inputs.at("stand", default: datetime.today().display("[day].[month].[year]"))
#let mit-basics = sys.inputs.at("basics", default: "true") != "false"

#set document(title: [Befehlstabelle], author: "5AX")
#set page(
  paper: "a4",
  margin: (x: 0.8cm, top: 0.8cm, bottom: 1.2cm),
  footer-descent: 25%,
  footer: context align(right, text(size: 8pt)[
    #text(weight: "bold")[Blatt #counter(page).display()]#text(fill: luma(130))[ von #counter(page).final().first()]
  ]),
)
#set text(font: ("Arial", "Liberation Sans"), size: 6.9pt, lang: "de")
#show raw: set text(font: ("DejaVu Sans Mono", "Liberation Mono"), size: 6.3pt)
#show heading.where(level: 1): set block(above: 1.5em, below: 0.2em)
#show heading.where(level: 1): set text(size: 11pt)

// ---------- Bausteine ----------
// Zeile: (Befehl, Gerät, Modus (wird nicht angezeigt), Beschreibung, Kürzel)
#let tbl(title, rows) = block(breakable: false, above: 1em, below: 0em, width: 100%, table(
  columns: (2.9fr, 0.8cm, 2.6fr, 1.7fr),
  inset: (x: 3pt, y: 2.7pt),
  stroke: none,
  align: left + horizon,
  fill: (_, y) => if y >= 2 and calc.even(y) { luma(240) } else { none },
  table.header(
    table.cell(colspan: 4, inset: (x: 3pt, y: 3pt), text(weight: "bold", size: 8pt, title)),
    table.hline(stroke: 1.2pt + black),
    ..([Befehl], [Gerät], [Beschreibung], [Kürzel]).map(c => text(weight: "bold", size: 0.9em, fill: luma(90), c)),
    table.hline(stroke: 0.4pt + luma(120)),
  ),
  ..rows.map(r => (raw(r.at(0)), r.at(1), r.at(3), if r.at(4) == "" { [] } else { raw(r.at(4)) })).flatten(),
))

// Show-/Debug-Befehle: immer Privileged
#let sh(cmd, dev, desc, short: "") = (cmd, dev, "PRIV", desc, short)

// Einfache Tabelle mit eigenen Spalten
#let tbl2(title, heads, cols, rows) = block(breakable: false, above: 1em, below: 0em, width: 100%, table(
  columns: cols,
  inset: (x: 3pt, y: 2.7pt),
  stroke: none,
  align: left + horizon,
  fill: (_, y) => if y >= 2 and calc.even(y) { luma(240) } else { none },
  table.header(
    table.cell(colspan: cols.len(), inset: (x: 3pt, y: 3pt), text(weight: "bold", size: 8pt, title)),
    table.hline(stroke: 1.2pt + black),
    ..heads.map(c => text(weight: "bold", size: 0.9em, fill: luma(90), c)),
    table.hline(stroke: 0.4pt + luma(120)),
  ),
  ..rows.flatten(),
))

// ---------- Titel ----------
#align(center)[
  #text(size: 15pt, weight: "bold")[Befehlstabelle] \
  #text(size: 7.5pt)[für die PLF und SRDP in Netzwerktechnik (NWT) · Stand #stand]
]

#v(2pt)
#text(size: 6.6pt)[
  *Gerät:* S = Switch, R = Router, A = beide. *Kürzel:* verkürzte Eingabe.
]

// =====================================================================
= Switching / Layer 2

#tbl("VLAN / Trunk / DTP", (
  ("vlan <nr>", "S", "CONF", "VLAN erstellen", "vl"),
  ("name <name>", "S", "VLAN", "VLAN benennen", "name"),
  ("interface vlan <nr>", "S", "CONF", "SVI öffnen", "int vl"),
  ("ip address <ip> <snm>", "S", "IF", "IP auf SVI", "ip add"),
  ("ip default-gateway <ip>", "S", "CONF", "Gateway des Switches", "ip default-gateway"),
  ("switchport mode access", "S", "IF", "Access-Port", "sw mo ac"),
  ("switchport access vlan <vlan>", "S", "IF", "Access-Port einem VLAN zuweisen", "sw ac vl"),
  ("switchport trunk encapsulation dot1q", "S", "IF", "Trunk-Encapsulation 802.1Q", "sw tr enc dot"),
  ("switchport mode trunk", "S", "IF", "Trunk-Port", "sw mo tr"),
  ("switchport trunk allowed vlan <add|remove|none> <nr>", "S", "IF", "Erlaubte VLANs (erst none)", "sw tr al vl"),
  ("switchport trunk native vlan <vlan>", "S", "IF", "Native VLAN (untagged)", "sw tr na vl"),
  ("switchport nonegotiate", "S", "IF", "DTP aus", "sw non"),
  ("switchport mode dynamic auto|desirable", "S", "IF", "DTP: auto wartet, desirable fragt", "sw mo dy au|de"),
  ("interface <int>.<sub>", "R", "CONF", "Subinterface (Router-on-a-Stick)", "int <int>.<sub>"),
  ("encapsulation dot1q <vlan> [native]", "R", "IF", "VLAN des Subinterfaces", "enc do <vl>"),
))

#tbl("VTP", (
  ("vtp version <ver>", "S", "CONF", "VTP-Version, aktiviert VTP", "vtp ver"),
  ("vtp mode server|client|transparent", "S", "CONF", "VTP-Modus", "vtp mo"),
  ("vtp domain <name>", "S", "CONF", "Domäne anlegen/beitreten", "vtp do"),
  ("vtp password <pw>", "S", "CONF", "Domänen-Passwort", "vtp pw"),
  ("delete vlan.dat", "S", "PRIV", "VLAN-Datenbank löschen", "del vlan.dat"),
))

#tbl("STP", (
  ("spanning-tree mode pvst|rapid-pvst|mst", "S", "CONF", "STP-Modus", "span tr mode"),
  ("spanning-tree vlan <vlan> priority <prio>", "S", "CONF", "Priorität (4096er-Schritte), niedrig = Root", "span tr vl <vlan> p"),
  ("spanning-tree vlan <vlan> root primary|secondary", "S", "CONF", "Root / Backup-Root automatisch", "span vl <vlan> ro p|sec"),
  ("spanning-tree vlan <vlan> hello-time <sek>", "S", "CONF", "Hello-Intervall (1–10 s)", "span tr hello"),
  ("spanning-tree vlan <vlan> forward-time <sek>", "S", "CONF", "Forward Delay (4–30 s, Std 15)", "span tr forw"),
  ("spanning-tree cost <nr>", "S", "IF", "Portkosten manuell", "span tr cost"),
  ("spanning-tree port-priority <prio>", "S", "IF", "Portwahl bei gleichen Kosten", "span tr port-pri"),
  ("spanning-tree portfast", "S", "IF", "Sofort Forwarding, nur Endgeräte", "span tr portf"),
  ("spanning-tree bpduguard enable", "S", "IF", "BPDU empfangen → err-disabled", "span tr bp en"),
  ("spanning-tree portfast bpduguard default", "S", "CONF", "BPDU-Guard auf allen Portfast-Ports", "span tr p b d"),
  ("errdisable recovery cause bpduguard|all", "S", "CONF", "Port nach Fehler automatisch aktivieren", "err r c b|all"),
  ("errdisable recovery interval <sek>", "S", "CONF", "Wartezeit (30–86400 s, Std 300)", "err r i"),
))

#tbl("EtherChannel", (
  ("channel-protocol lacp|pagp", "S", "IF", "Aushandlungsprotokoll", "ch p"),
  ("channel-group <nr> mode active|passive", "S", "IF", "LACP (mind. ein active)", "ch g <nr> mo ac|pa"),
  ("channel-group <nr> mode desirable|auto", "S", "IF", "PAgP (mind. ein desirable)", "ch g <nr> mo de|au"),
  ("channel-group <nr> mode on", "S", "IF", "Statisch, ohne Protokoll", "ch g <nr> mo on"),
  ("interface port-channel <nr>", "S", "CONF", "Port-Channel konfigurieren", "int po <nr>"),
))

#tbl("Port-Security", (
  ("switchport port-security", "S", "IF", "Port-Security ein", "sw po sec"),
  ("switchport port-security maximum <nr>", "S", "IF", "Max. MAC-Adressen", "sw po sec max"),
  ("switchport port-security violation protect|restrict|shutdown", "S", "IF", "Aktion bei Verstoß", "sw po sec vi"),
  ("switchport port-security mac-address <mac>|sticky", "S", "IF", "MAC fest / sticky lernen", "sw po sec mac"),
  ("switchport port-security aging time <min>", "S", "IF", "MACs nach Zeit entfernen", "sw po sec ag ti"),
  ("switchport port-security aging type absolute|inactivity", "S", "IF", "Art des Alterns", "sw po sec ag ty"),
  ("errdisable recovery cause psecure-violation", "S", "CONF", "Port nach Verstoß automatisch aktivieren", "err r c psecure"),
))

#tbl("DHCP Snooping / ARP Inspection", (
  ("ip dhcp snooping", "S", "CONF", "Snooping global ein", "ip dhcp snooping"),
  ("ip dhcp snooping vlan <vlan>", "S", "CONF", "Snooping für VLAN", "ip dhcp snooping vlan"),
  ("ip dhcp snooping trust", "S", "IF", "Vertrauenswürdiger Port (Server/Uplink)", "ip dhcp snooping trust"),
  ("ip dhcp snooping limit rate <nr>", "S", "IF", "Max. DHCP-Pakete pro Sekunde", "ip dhcp snooping limit rate"),
  ("ip arp inspection vlan <vlan>", "S", "CONF", "ARP-Inspection für VLAN", "ip arp insp vlan"),
  ("ip arp inspection trust", "S", "IF", "Trusted Port, z. B. Uplink", "ip arp insp trust"),
  ("ip arp inspection validate src-mac|dst-mac|ip", "S", "CONF", "ARP-Pakete zusätzlich prüfen", "ip arp in val"),
))

#tbl("802.1X / AAA", (
  ("aaa new-model", "S", "CONF", "AAA aktivieren (zuerst)", "aaa n"),
  ("aaa authentication dot1x default group radius", "S", "CONF", "802.1X über RADIUS", "aaa auth dot1x def grp rad"),
  ("aaa authentication network default group radius", "S", "CONF", "Netzwerk-Login über RADIUS", "aaa auth net def grp rad"),
  ("radius-server host <ip> key <key>", "S", "CONF", "RADIUS-Server", "radius-server host"),
  ("dot1x system-auth-control", "S", "CONF", "802.1X global ein", "dot1x sys-auth-control"),
  ("dot1x pae authenticator", "S", "IF", "Switch = Authenticator", "dot1x pae auth"),
  ("authentication port-control auto", "S", "IF", "Port erst nach Login offen", "auth p a"),
  ("mab", "S", "IF", "MAC-Authentication-Bypass (z. B. IoT)", "mab"),
))

#tbl("SPAN / RSPAN", (
  ("monitor session <nr> source interface|vlan <int|vlan> [both|rx|tx]", "S", "CONF", "Quelle spiegeln (Std: both)", "mon s <nr> so"),
  ("monitor session <nr> destination interface <int>", "S", "CONF", "Zielport (Wireshark)", "mon s <nr> d i"),
  ("monitor session <nr> source|destination remote vlan <vlan>", "S", "CONF", "RSPAN über Remote-VLAN", "mon s <nr> so|d rem vl"),
))

// =====================================================================
= Redundanz / Tracking

#tbl("HSRP", (
  ("standby version 2", "R", "IF", "HSRPv2 (mehr Gruppen, Namen)", "stand ver 2"),
  ("standby <gr> ip <ip>", "R", "IF", "Virtuelle IP = Gateway", "stand <gr> ip"),
  ("standby <gr> priority <prio>", "R", "IF", "Priorität (Std 100), höchste = Active", "stand <gr> pri"),
  ("standby <gr> preempt", "R", "IF", "Active-Rolle zurückholen", "stand <gr> preempt"),
  ("standby <gr> name <name>", "R", "IF", "Gruppenname (ab v2)", "stand <gr> name"),
  ("standby <gr> timers <hello> <hold>", "R", "IF", "Timer in Sek. (Hold ≈ 3× Hello)", "stand <gr> timers"),
  ("standby <gr> authentication md5 key-string <key>", "R", "IF", "HSRP-Authentifizierung", "stand <gr> auth"),
  ("standby <gr> track <track-nr> decrement <nr>", "R", "IF", "Priorität senken bei Track-Down", "stand <gr> track"),
))

#tbl("IP SLA / Track", (
  ("ip sla <nr>", "R", "CONF", "SLA-Test anlegen", "ip sla <nr>"),
  ("icmp-echo <ip> source-interface <int>", "R", "SLA", "Ping als Test", "icmp-e <ip> so-int"),
  ("frequency <sek>", "R", "SLA", "Test-Intervall", "fre"),
  ("timeout <ms>", "R", "SLA", "Max. Wartezeit auf Antwort", "time"),
  ("ip sla schedule <nr> life forever start-time now", "R", "CONF", "SLA sofort und dauerhaft starten", "ip sla sch <nr> l f st n"),
  ("track <nr> ip sla <sla-nr> reachability", "R", "CONF", "Track-Objekt auf SLA", "tr <nr> ip sla"),
))

// =====================================================================
= Routing

#tbl("Statische Routen", (
  ("ip route <netz> <snm> <next-hop|int|Null0> [<AD>]", "A", "CONF", "Statisch / Default (0.0.0.0) / Null / Floating (AD)", "ip ro"),
  ("ip route <netz> <snm> tunnel <nr>", "R", "CONF", "Route über Tunnel", "ip ro <ip> <snm> tu"),
))

#tbl("RIP", (
  ("router rip", "R", "CONF", "RIP starten", "ro r"),
  ("version 2", "R", "RTR", "RIPv2 (VLSM, Multicast)", "v 2"),
  ("no auto-summary", "R", "RTR", "Keine klassenbasierte Summary", "no a"),
  ("network <netz>", "R", "RTR", "Interfaces per Netz aktivieren", "net"),
  ("passive-interface <int>", "R", "RTR", "Keine Updates senden", "pa"),
))

#tbl("OSPF", (
  ("router ospf <pid>", "R", "CONF", "OSPF-Prozess starten", "ro o <pid>"),
  ("router-id <id>", "R", "RTR", "Eindeutige Router-ID", "ro-id"),
  ("network <ip> <wildcard> area <area>", "R", "RTR", "Netz/Interface in Area", "net"),
  ("passive-interface <int>|default", "R", "RTR", "Keine Hellos (default = alle)", "pass"),
  ("default-information originate [always]", "R", "RTR", "Default-Route weitergeben", "def-i o"),
  ("ip ospf cost <cost>", "R", "IF", "Kosten manuell", "ip o c"),
  ("ip ospf priority <0-255>", "R", "IF", "DR-Wahl (0 = nie DR)", "ip o p"),
  ("ip ospf hello-interval <sek>", "R", "IF", "Hello-Intervall (10 s, WAN 30 s)", "ip o h"),
  ("ip ospf dead-interval <sek>", "R", "IF", "Dead-Intervall (4× Hello), beidseitig gleich", "ip o d"),
  ("auto-cost reference-bandwidth <mbit>", "R", "RTR", "Referenz-Bandbreite (Std 100)", "a r"),
  ("clear ip ospf process", "R", "PRIV", "OSPF-Prozess neu starten", "cl ip os pr"),
  ("ip ospf authentication key-chain <name>", "R", "IF", "OSPF-Auth per Key-Chain", "ip ospf auth k"),
))

#tbl("Key-Chain", (
  ("key chain <name>", "R", "CONF", "Key-Chain anlegen", "key c"),
  ("key <id>", "R", "KC", "Schlüssel-ID", "k"),
  ("key-string <pw>", "R", "KC", "Schlüssel", "key-s"),
  ("cryptographic-algorithm <algo>", "R", "KC", "hmac-sha-1|256|384|512, md5", "cryp"),
  ("send-lifetime <start> infinite|<ende>|duration <sek>", "R", "KC", "Gültigkeit", "send-l"),
))

#tbl("BGP", (
  ("router bgp <as>", "R", "CONF", "BGP starten", "ro bgp"),
  ("bgp router-id <ip>", "R", "RTR", "Router-ID (meist Loopback)", "bgp ro"),
  ("neighbor <ip> remote-as <as>", "R", "RTR", "Nachbar + dessen AS", "nei rem"),
  ("network <ip> mask <snm>", "R", "RTR", "Netz ankündigen (muss in Routing-Tabelle sein)", "net ma"),
  ("neighbor <ip> update-source <int>", "R", "RTR", "Quell-Interface der Session", "nei upd"),
  ("neighbor <ip> next-hop-self", "R", "RTR", "Eigene IP als Next-Hop (iBGP)", "nei next"),
  ("neighbor <ip> ebgp-multihop <ttl>", "R", "RTR", "eBGP über mehrere Hops", "nei eb"),
  ("neighbor <ip> route-map <name> in|out", "R", "RTR", "Route-Map anwenden", "nei ro"),
  ("route-map <name> permit|deny <seq>", "R", "CONF", "Route-Map anlegen", "ro <name> p|d"),
  ("match ip address prefix-list <name>", "R", "RM", "Prefix-List matchen", "match ip ad pre"),
  ("set local-preference <wert>", "R", "RM", "Höher = bevorzugt im AS", "set lo"),
  ("set metric <wert>", "R", "RM", "MED für Nachbar-AS", "set me"),
  ("ip prefix-list <name> seq <nr> permit|deny <netz>/<len> [ge <n>] [le <n>]", "R", "CONF", "Prefix-List", "ip pre li"),
))

// =====================================================================
= IP-Dienste

#tbl("NAT / PAT", (
  ("ip nat inside|outside", "R", "IF", "Interface = innen / außen", "ip n i|o"),
  ("ip nat inside source static <privat-ip> <öffentl-ip>", "R", "CONF", "Statisches NAT", "ip n i s s"),
  ("ip nat pool <name> <start> <ende> netmask <snm>", "R", "CONF", "Adress-Pool", "ip nat pool"),
  ("ip nat inside source list <acl> pool <name> [overload]", "R", "CONF", "Dynamisches NAT (overload = PAT)", "ip n i s l"),
  ("ip nat inside source list <acl> interface <int> overload", "R", "CONF", "PAT über Interface-IP", "ip n i s l <acl> i <int> o"),
))

#tbl("DHCP", (
  ("service dhcp", "R", "CONF", "DHCP-Dienst ein (immer)", "ser dhcp"),
  ("ip dhcp excluded-address <ip> [<ip>]", "R", "CONF", "Adressen aus Pool ausnehmen", "ip dh ex"),
  ("ip dhcp pool <name>", "R", "CONF", "Pool anlegen", "ip dh po"),
  ("network <ip> <snm>", "R", "DHCP", "Adressbereich", "net"),
  ("default-router <ip>", "R", "DHCP", "Gateway für Clients", "defa"),
  ("dns-server <ip>", "R", "DHCP", "DNS-Server für Clients", "dns"),
))

#tbl("IPv6 / DHCPv6 / SLAAC", (
  ("ipv6 unicast-routing", "R", "CONF", "IPv6-Routing ein", "ipv6 uni"),
  ("ipv6 enable", "R", "IF", "IPv6 + Link-Local-Adresse", "ipv6 enable"),
  ("sdm prefer dual-ipv4-and-ipv6 default", "S", "CONF", "Switch-Template für Dual-Stack", "sdm pre du def"),
  ("clear ipv6 neighbors", "R", "CONF", "Neighbor-Cache löschen", "cl ipv6 ne"),
  ("ipv6 nd other-config-flag", "R", "IF", "O-Flag: Zusatzinfos per DHCPv6", "ipv6 nd ot"),
  ("ipv6 nd managed-config-flag", "R", "IF", "M-Flag: Adresse per DHCPv6", "ipv6 nd ma"),
  ("ipv6 nd prefix <prefix> default no-autoconfig", "R", "IF", "Prefix im RA, kein SLAAC", "ipv6 nd pre def no-au"),
  ("ipv6 dhcp relay destination <ipv6> [<int>]", "R", "IF", "DHCPv6-Relay", "ipv6 dhcp relay dest"),
))

// =====================================================================
= Security / ACL

#tbl("ACL", (
  ("access-list <nr> permit|deny <ip> <wildcard>|any|host <ip>", "R", "CONF", "Nummerierte ACL (std 1–99, ext 100–199)", "acc <nr> p|d"),
  ("ip access-list standard|extended <name|nr>", "R", "CONF", "Benannte ACL", "ip acc stan|ext"),
  ("permit|deny [<seq>] <protokoll> <quelle> <ziel>", "R", "ACL", "Regel, Seq in 10er-Schritten", "permit|deny"),
  ("ip access-group <name|nr> in|out", "R", "IF", "ACL ans Interface", "ip acc-g"),
  ("access-class <name|nr> in|out", "R", "LINE", "ACL auf VTY (Zugriff aufs Gerät)", "access-class"),
))

#tbl2("ACE-Syntax (extended)", ([Teil], [Format]), (1.2fr, 5fr), (
  ([Regel], [#raw("{permit|deny} <protokoll> <quelle> [<ports>] <ziel> [<ports>] [established] [log] [time-range <name>]")]),
  ([Protokoll], [#raw("ip | tcp | udp | icmp | ospf | eigrp | gre | esp | ahp")]),
  ([Adresse], [#raw("<ip> <wildcard> | any | host <ip>")]),
  ([Ports (tcp/udp)], [#raw("eq | neq | gt | lt | range <port> [<port>]")]),
  ([ICMP], [#raw("<icmp-type> z. B. echo")]),
))

#tbl2("Port-Aliase", ([Alias], [Port], [Proto]), (1.3fr, 1fr, 1fr), (
  ([domain], [53], [TCP/UDP]), ([ftp], [21], [TCP]), ([tftp], [69], [UDP]),
  ([smtp], [25], [TCP]), ([pop3], [110], [TCP]), ([www], [80], [TCP]),
  ([telnet], [23], [TCP]), ([bootps / bootpc], [67 / 68], [UDP]),
  ([isakmp / non500-isakmp], [500 / 4500], [UDP]), ([snmp], [161], [UDP]),
))

#tbl("CBAC", (
  ("ip inspect name <name> icmp|tcp|udp", "R", "CONF", "Stateful Inspection", "ip ins <name>"),
  ("ip inspect <name> in|out", "R", "IF", "Inspection am Interface", "ip ins <name> in"),
))

#tbl("GRE", (
  ("interface tunnel <nr>", "R", "CONF", "Tunnel-Interface", "int tu"),
  ("ip address <ip> <snm>", "R", "IF", "Tunnel-IP", "ip add"),
  ("tunnel source <ip|int>", "R", "IF", "Tunnel-Quelle", "tun s"),
  ("tunnel destination <ip>", "R", "IF", "Tunnel-Ziel", "tun d"),
  ("tunnel mode gre ip", "R", "IF", "GRE over IP (Standard)", "tun m gre ip"),
  ("tunnel mode gre multipoint", "R", "IF", "mGRE (dynamische Tunnel)", "tun m gre multi"),
))

#tbl("IPsec (IKEv1, Crypto-Map)", (
  ("crypto isakmp identity address", "R", "CONF", "Eigene IP als IKE-Identität", "crypto isa id addr"),
  ("crypto isakmp policy <nr>", "R", "CONF", "Phase-1-Policy (niedrig = Vorrang)", "crypto isa pol"),
  ("encryption <algo>", "R", "ISA", "Verschlüsselung, z. B. aes", "encr"),
  ("hash <algo>", "R", "ISA", "Hash, z. B. sha / md5", "hash"),
  ("group <nr>", "R", "ISA", "Diffie-Hellman-Gruppe", "group"),
  ("crypto isakmp key <key> address <ip>", "R", "CONF", "Pre-Shared-Key des Peers", "crypto isa key"),
  ("crypto ipsec transform-set <name> esp-<enc> esp-<hash>", "R", "CONF", "Phase 2: Verschlüsselung + Integrität", "crypto ipsec trans"),
  ("mode tunnel|transport", "R", "TS", "IPsec-Modus", "mode tun"),
  ("crypto map <name> <seq> ipsec-isakmp", "R", "CONF", "Crypto-Map anlegen", "crypto map"),
  ("set peer <ip>", "R", "CM", "Peer-IP", "set peer"),
  ("set transform-set <name>", "R", "CM", "Transform-Set zuweisen", "set trans"),
  ("match address <acl>", "R", "CM", "Interessanter Traffic (ACL)", "match addr"),
  ("crypto map <name>", "R", "IF", "Crypto-Map ans Interface", "crypto map"),
))

// =====================================================================
= WAN (Layer 2)

#tbl("HDLC / PPP / PPPoE", (
  ("encapsulation hdlc", "R", "IF", "HDLC (seriell)", "enc hdlc"),
  ("encapsulation ppp", "R", "IF", "PPP (seriell)", "enc ppp"),
  ("ppp authentication pap|chap|chap pap|pap chap", "R", "IF", "PPP-Authentifizierung", "ppp auth"),
  ("ppp chap hostname <user>", "R", "IF", "CHAP-Benutzername", "ppp c h"),
  ("ppp chap password <pw>", "R", "IF", "CHAP-Passwort", "ppp c p"),
  ("compress predictor", "R", "IF", "Kompression", "comp pred"),
  ("ppp quality <0-100>", "R", "IF", "Mindest-Linkqualität in %", "ppp qual"),
  ("ppp multilink group <nr>", "R", "IF", "Links bündeln", "ppp multi"),
  ("interface dialer <nr>", "R", "CONF", "Dialer-Interface", "int d"),
  ("ip address negotiated", "R", "IF", "IP per PPP aushandeln", "ip add n"),
  ("ip mtu 1492", "R", "IF", "MTU für PPPoE-Header", "ip mtu"),
  ("dialer pool <nr>", "R", "IF", "Dialer-Pool", "dial p"),
  ("pppoe enable", "R", "IF", "PPPoE-Client ein", "pppoe en"),
  ("pppoe-client dial-pool-number <nr>", "R", "IF", "Physisches Interface an Dialer-Pool", "pppoe-c dial-p"),
))

// =====================================================================
= Betrieb

#tbl("Syslog / Debug / Uhrzeit / Nachbarn", (
  ("logging <ip>", "A", "CONF", "Syslog-Server (UDP 514)", "log"),
  ("logging trap <0-7|name>", "A", "CONF", "Level bis zu dem gesendet wird", "logging trap"),
  ("service timestamps log datetime msec", "A", "CONF", "Zeitstempel in Logs", "serv time l dat ms"),
  ("debug <protokoll>", "A", "PRIV", "Debug ein", "debug"),
  ("undebug all | no debug <protokoll>", "A", "PRIV", "Debug aus", "un all"),
  ("terminal monitor", "A", "PRIV", "Logs im Terminal anzeigen", "terminal monitor"),
  ("clock set <hh:mm:ss> <tag> <monat> <jahr>", "A", "PRIV", "Uhrzeit manuell", "cl se"),
  ("clock timezone <name> <offset>", "A", "CONF", "Zeitzone", "cl ti"),
  ("clock summer-time <name> recurring", "A", "CONF", "Automatisch Sommerzeit", "cl su"),
  ("ntp server <ip>", "A", "CONF", "NTP-Server", "ntp se"),
  ("ntp update-calendar", "A", "CONF", "Hardware-Uhr mit NTP abgleichen", "ntp up"),
  ("cdp run  |  cdp enable", "A", "CONF/IF", "CDP global / am Interface", "cdp ru | en"),
  ("lldp run  |  lldp transmit  |  lldp receive", "A", "CONF/IF", "LLDP global / senden / empfangen", "lldp ru | tr | re"),
  ("boot system flash:/<datei>", "A", "CONF", "IOS-Image für Start", "boot sys"),
))

#tbl2("Syslog-Level", ([Level], [Name]), (1fr, 4fr), (
  ([0], [Emergency]), ([1], [Alert]), ([2], [Critical]), ([3], [Error]),
  ([4], [Warning]), ([5], [Notice]), ([6], [Informational]), ([7], [Debug]),
))

// =====================================================================
= Show-Befehle

#tbl("Allgemein / Interfaces / VLAN / STP", (
  sh("show interfaces [<int>]", "A", "Details zu Interfaces", short: "sh int"),
  sh("show interface status", "S", "Kurzübersicht aller Ports", short: "sh int sta"),
  sh("show interfaces trunk", "S", "Trunk-Ports, erlaubte VLANs", short: "sh int tr"),
  sh("show vlan brief", "S", "VLANs und Ports", short: "sh vlan br"),
  sh("show interface vlan <vlan>", "S", "SVI-Status", short: "sh int vlan"),
  sh("show spanning-tree [vlan <vlan>|summary]", "S", "STP-Status", short: "sh span"),
  sh("show vtp status", "S", "VTP-Status", short: "sh vtp sta"),
))

#tbl("EtherChannel / Port-Security / SPAN / Snooping", (
  sh("show etherchannel summary", "S", "Bündel, Mitglieder, Protokoll", short: "sh eth sum"),
  sh("show etherchannel port-channel", "S", "Port-Channel-Details", short: "sh eth po"),
  sh("show interfaces etherchannel", "S", "Lastverteilung, Status", short: "sh int ether"),
  sh("show port-security [address|interface <int>]", "S", "Gesicherte MACs / Port-Parameter", short: "sh port-sec"),
  sh("show monitor session <nr>", "S", "SPAN/RSPAN-Session", short: "sh mon ses"),
  sh("show vlan remote-span", "S", "RSPAN-VLANs", short: "sh vlan rem"),
  sh("show ip dhcp snooping [binding]", "S", "Snooping-Konfig / Bindings", short: "sh ip dhcp snooping"),
))

#tbl("Routing / HSRP / NAT / DHCP / ACL", (
  sh("show ip route [ospf]", "A", "Routing-Tabelle", short: "sh ip ro"),
  sh("show ip protocols", "R", "Aktive Routing-Protokolle", short: "sh ip pro"),
  sh("show ip ospf [interface <int>|neighbor|database]", "R", "OSPF-Status, Nachbarn, LSDB", short: "sh ip ospf nei"),
  sh("show standby [brief]", "R", "HSRP-Status", short: "sh stan bri"),
  sh("show ip nat translations|statistics", "R", "NAT-Tabelle / Statistik", short: "sh ip nat tr"),
  sh("show ip dhcp pool|binding|conflict|server statistics", "R", "DHCP-Pools, Leases, Konflikte", short: "sh ip dhcp b"),
  sh("show access-lists [<name|nr>]", "R", "ACLs und Treffer", short: "sh acc"),
))

#tbl("IPv6", (
  sh("show ipv6 interface [brief|<int>]", "R", "IPv6-Adressen und Status", short: "sh ipv6 int br"),
  sh("show ipv6 route", "R", "IPv6-Routing-Tabelle", short: "sh ipv6 ro"),
  sh("show ipv6 neighbors", "R", "NDP-Nachbarn", short: "sh ipv6 nei"),
  sh("show ipv6 dhcp pool|binding", "R", "DHCPv6-Pools / Leases", short: "sh ipv6 dhcp"),
  sh("show sdm prefer", "S", "Aktives SDM-Template", short: "sh sdm pref"),
))

#tbl("Nachbarn / SSH / Zeit / WAN / Sicherheit", (
  sh("show cdp|lldp neighbors [detail]", "A", "Direkte Nachbarn", short: "sh cdp nei det"),
  sh("show cdp|lldp [traffic|entry <gerät>]", "A", "Status, Statistik, Nachbar", short: "sh cdp"),
  sh("show ip ssh", "A", "SSH-Status und Version", short: "sh ip ssh"),
  sh("show crypto key mypubkey rsa", "A", "Öffentlicher RSA-Schlüssel", short: "sh cry key mypub rsa"),
  sh("show clock  |  show ntp status", "A", "Uhrzeit / NTP-Sync", short: "sh clo | sh ntp sta"),
  sh("show controllers <int>", "R", "Layer-1-Details (seriell)", short: "sh controllers"),
  sh("show ppp multilink", "R", "PPP-Multilink-Status", short: "sh ppp multi"),
  sh("show ip ports all", "A", "Offene Ports", short: "sh ip ports all"),
  sh("show control-plane host open-ports", "A", "Offene Ports der Control Plane", short: "sh ctrl-plane host open-ports"),
))

// =====================================================================
= Standards

#tbl2("IEEE-Standards", ([Standard], [Name], [Kurz]), (1.3fr, 2.2fr, 5fr), (
  ([802.1D], [STP], [Schleifen verhindern (Port-Kosten 10G: 2, 1G: 4, 100M: 19, 10M: 100)]),
  ([802.1w], [RSTP], [Schnelles STP (Kosten 10G: 2 000, 1G: 20 000, 100M: 200 000, 10M: 2 000 000)]),
  ([802.1s], [MSTP], [Mehrere Spanning Trees, in 802.1Q integriert]),
  ([802.1Q], [VLAN-Tagging], [VLANs über Trunk]),
  ([802.1X], [Port-Based NAC], [Authentifizierung vor Netzzugang (RADIUS)]),
  ([802.1AB], [LLDP], [Geräteerkennung, offen (CDP-Alternative)]),
  ([802.2], [LLC], [Data-Link-Teilschicht zu Layer 3]),
  ([802.3], [Ethernet], [10 Mbit/s]),
  ([802.3u], [Fast Ethernet], [100 Mbit/s]),
  ([802.3ab], [Gigabit (Kupfer)], [1000BASE-T]),
  ([802.3z], [Gigabit (Glasfaser)], [1000BASE-X]),
  ([802.3ae], [10-Gigabit], [10 Gbit/s über Glasfaser]),
  ([802.3af], [PoE], [bis 15,4 W]),
  ([802.3at], [PoE+], [bis 25,5 W]),
  ([802.11], [WLAN], [a/b/g/n/ac/ax, 2,4 und 5 GHz]),
  ([802.15], [WPAN], [Bluetooth u. Ä.]),
  ([802.16], [WiMAX], [Breitband über Funk]),
))

// =====================================================================
// Basics (Grundlagen): am Ende, mit --input basics=false weglassen
#if mit-basics [
  #pagebreak()
  #align(center)[#text(size: 13pt, weight: "bold")[Basics (Grundlagen)]]

  #tbl("Grundkonfiguration / Management", (
    ("enable", "A", ">", "In den Privileged-Modus", "en"),
    ("configure terminal", "A", "PRIV", "In den Global-Config-Modus", "conf t"),
    ("hostname <name>", "A", "CONF", "Hostname", "host"),
    ("no ip domain-lookup", "A", "CONF", "Kein DNS-Lookup bei Tippfehlern", "no ip domain-lookup"),
    ("service password-encryption", "A", "CONF", "Klartext-PWs verschleiern (Typ 7)", "serv password-encryption"),
    ("enable password <pw>", "A", "CONF", "Enable-PW (Klartext)", "en password"),
    ("enable secret <pw>", "A", "CONF", "Enable-PW (Hash)", "en secret"),
    ("username <name> privilege <0-15> algorithm-type scrypt secret <pw>", "A", "CONF", "Lokaler User (scrypt-Hash)", "username <n> priv"),
    ("banner motd #<text>#", "A", "CONF", "Login-Banner", "banner motd"),
    ("no banner exec|incoming|login|motd", "A", "CONF", "Banner entfernen", "no banner"),
    ("line con <nr>", "A", "CONF", "Konsole konfigurieren", "line con"),
    ("line vty <von> <bis>", "A", "CONF", "VTY-Leitungen konfigurieren", "line vty"),
    ("password <pw>", "A", "LINE", "Line-Passwort", "password"),
    ("login [local]", "A", "LINE", "Login verlangen (local = Benutzerdatenbank)", "login"),
    ("logging synchronous", "A", "LINE", "Logmeldungen stören die Eingabe nicht", "logging synchronous"),
    ("exec-timeout <min> <sek>", "A", "LINE", "Inaktivitäts-Timeout (0 0 = nie)", "exec-timeout"),
    ("transport input|output <ssh|telnet|all|none>", "A", "LINE", "Erlaubte Protokolle", "transport input"),
    ("interface <int>", "A", "CONF", "Interface öffnen", "int"),
    ("no shutdown", "A", "IF", "Interface aktivieren", "no shut"),
    ("description <text>", "A", "IF", "Beschreibung", "desc"),
    ("ip address <ip> <snm>", "A", "IF", "IP-Adresse", "ip add"),
    ("copy running-config startup-config", "A", "PRIV", "Config speichern", "copy runn star"),
    ("write memory", "A", "PRIV", "Config speichern", "wr mem"),
    ("erase startup-config", "A", "PRIV", "Startup-Config löschen", "erase start"),
    ("reload", "A", "PRIV", "Neustart", "rel"),
  ))

  #tbl("SSH / Telnet / SCP", (
    ("ip domain-name <domain>", "A", "CONF", "Domain (nötig für RSA-Key)", "ip domain-name"),
    ("crypto key generate rsa modulus <1024|2048>", "A", "CONF", "RSA-Schlüssel erzeugen", "crypto key gen rsa mod"),
    ("ip ssh version 2", "A", "CONF", "Nur SSHv2", "ip ssh ver 2"),
    ("ip ssh rsa keypair-name <name>", "A", "CONF", "RSA-Schlüsselpaar für SSH wählen", "ip ssh r k"),
    ("ip ssh time-out <sek>", "A", "CONF", "Login-Zeitlimit", "ip ssh ti"),
    ("ip ssh authentication-retries <nr>", "A", "CONF", "Max. Loginversuche (Std 3)", "ip ssh au"),
    ("ssh -l <user> <host|ip> [-p <port>] [-v <1|2>]", "A", "PRIV", "SSH-Client", "ssh -l"),
    ("telnet <ip> [<port>]", "A", "PRIV", "Telnet-Client", "telnet"),
    ("copy scp:<quelle> <ziel>", "A", "PRIV", "Datei per SCP kopieren", "copy scp:"),
    ("quit | exit", "A", "PRIV", "SSH-Sitzung beenden", "exit"),
  ))

  #tbl("Passwort-Sicherheit", (
    ("security passwords min-length <len>", "A", "CONF", "Mindestlänge für PWs", "sec pass min-l"),
    ("login block-for <sek> attempts <nr> within <sek>", "A", "CONF", "Login sperren nach Fehlversuchen", "login bl-for"),
    ("exec-timeout <min> <sek>", "A", "LINE", "Logout bei Inaktivität", "ex-ti"),
  ))

  #tbl("Pipe / History / Basis-Show", (
    sh("show <befehl> | include <text>", "A", "Zeilen mit Text", short: "| inc"),
    sh("show <befehl> | exclude <text>", "A", "Zeilen ohne Text", short: "| exc"),
    sh("show <befehl> | section <text>", "A", "Ganzer Abschnitt ab Treffer", short: "| sec"),
    sh("show <befehl> | begin <text>", "A", "Ausgabe ab erstem Treffer", short: "| beg"),
    sh("terminal history size <nr>", "A", "Größe des Befehlsspeichers", short: "ter hist size"),
    sh("show history", "A", "Letzte Befehle", short: "sh hist"),
    sh("show running-config", "A", "Laufende Config (RAM)", short: "sh run"),
    sh("show startup-config", "A", "Gespeicherte Config (NVRAM)", short: "sh start"),
    sh("show version", "A", "IOS, Hardware, Uptime", short: "sh ver"),
    sh("show flash", "A", "Dateien im Flash", short: "sh fla"),
    sh("show ip interface brief", "A", "Interfaces mit IP und Status", short: "sh ip int br"),
  ))
]
