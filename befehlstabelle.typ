// Befehlstabelle (hochkant, Tabellenstil, kurze Beschreibungen)
// Bauen:            typst compile befehlstabelle.typ Befehlstabelle.pdf
// Mit Basics:       typst compile --input basics=true befehlstabelle.typ Befehlstabelle.pdf
// Basics sind standardmäßig ausgeblendet und stehen (wenn eingeblendet) am Ende.

#let stand = sys.inputs.at("stand", default: datetime.today().display("[day].[month].[year]"))
#let minimal = sys.inputs.at("minimal", default: "false") == "true"
#let nur-befehle = sys.inputs.at("nur-befehle", default: "false") == "true"
#let mit-basics = sys.inputs.at("basics", default: "false") == "true"

#set document(title: [Befehlstabelle], author: "5AX")
#set page(
  paper: "a4",
  margin: (x: 0.8cm, top: 0.8cm, bottom: 1.2cm),
  footer-descent: 25%,
  footer: context align(right, text(size: 8pt)[
    #text(weight: "bold")[#counter(page).display()/#counter(page).final().first()]
  ]),
)
#set text(font: ("Arial", "Liberation Sans"), size: 6.9pt, lang: "de")
#show raw: set text(font: ("DejaVu Sans Mono", "Liberation Mono"), size: 6.3pt)
#show heading.where(level: 1): set block(above: 1.5em, below: 0.2em)
#show heading.where(level: 1): set text(size: 11pt)

// ---------- Bausteine ----------
// Zeile: (Befehl, Gerät, Modus (wird nicht angezeigt), Beschreibung, Kürzel)
// In der Nur-Befehle-Version (4 Seiten) entfallen diese Tabellen (am wenigsten wichtig)
#let nb-weg = ()
// Minimal-Version: diese Tabellen entfallen
#let min-weg = ("DHCP", "DHCP Snooping / ARP Inspection", "ACL", "ACE-Syntax (extended)", "Port-Aliase", "Protokolle in ACLs", "CBAC", "Dynamische ACL (Lock-and-Key)", "VTP", "STP", "STP-Security / MST", "HSRP", "Statische Routen", "RIP", "RIP-Authentication", "Key-Chain", "OSPF", "OSPF erweitert / Authentication", "EIGRP", "NAT / PAT", "Routing / HSRP / NAT / DHCP / ACL")
// Minimal-Version: Show-Befehle zu entfallenen Themen
#let min-show = ("show ip eigrp", "show ip rip", "show ip ospf", "show standby", "show ip nat", "show ip dhcp", "show access-lists", "show spanning-tree", "show vtp", "show ip route static")
#let weg(title) = (nur-befehle and nb-weg.contains(title)) or (minimal and min-weg.contains(title))
#let tbl(title, rows) = if weg(title) { [] } else { block(breakable: false, above: 1em, below: 0em, width: 100%, table(
  columns: if nur-befehle { (1fr,) } else { (3fr, 2.6fr) },
  inset: (x: 3pt, y: 2.7pt),
  stroke: none,
  align: left + horizon,
  fill: (_, y) => if y >= 2 and calc.even(y) { luma(240) } else { none },
  table.header(
    table.cell(colspan: if nur-befehle { 1 } else { 2 }, inset: (x: 3pt, y: 3pt), text(weight: "bold", size: 8pt, title)),
    table.hline(stroke: 1.2pt + black),
    ..(if nur-befehle { ([Befehl],) } else { ([Befehl], [Beschreibung]) }).map(c => text(weight: "bold", size: 0.9em, fill: luma(90), c)),
    table.hline(stroke: 0.4pt + luma(120)),
  ),
  ..rows.filter(r => not (minimal and min-show.any(k => r.at(0).contains(k)))).map(r => if nur-befehle { (raw(r.at(0)),) } else { (raw(r.at(0)), r.at(3)) }).flatten(),
)) }

// Show-/Debug-Befehle: immer Privileged
#let sh(cmd, dev, desc, short: "") = (cmd, dev, "PRIV", desc, short)

// Kurzform für Zeilen ohne Gerät/Modus kommt hier nur noch Befehl + Beschreibung
#let c(cmd, desc) = (cmd, "", "", desc, "")

// Einfache Tabelle mit eigenen Spalten
// only: Spalte, die in der Nur-Befehle-Version erhalten bleibt (sonst entfällt die Tabelle)
#let tbl2(title, heads, cols, rows, only: none) = if weg(title) or (nur-befehle and only == none) { [] } else {
  let cs = if nur-befehle { (1fr,) } else { cols }
  block(breakable: false, above: 1em, below: 0em, width: 100%, table(
    columns: cs,
    inset: (x: 3pt, y: 2.7pt),
    stroke: none,
    align: left + horizon,
    fill: (_, y) => if y >= 2 and calc.even(y) { luma(240) } else { none },
    table.header(
      table.cell(colspan: cs.len(), inset: (x: 3pt, y: 3pt), text(weight: "bold", size: 8pt, title)),
      table.hline(stroke: 1.2pt + black),
      ..(if nur-befehle { (heads.at(only),) } else { heads }).map(c => text(weight: "bold", size: 0.9em, fill: luma(90), c)),
      table.hline(stroke: 0.4pt + luma(120)),
    ),
    ..(if nur-befehle { rows.map(r => r.at(only)) } else { rows.flatten() }),
  ))
}

// ---------- Titel ----------
#show: it => if nur-befehle { columns(2, gutter: 0.6cm, it) } else { it }
#align(center)[#text(size: 15pt, weight: "bold")[Befehlsreferenz#if minimal [ minimal]]]

// =====================================================================
= Switching / Layer 2

#tbl("VTP", (
  ("vtp version <ver>", "S", "CONF", "VTP-Version, aktiviert VTP", "vtp ver"),
  ("vtp mode server|client|transparent", "S", "CONF", "VTP-Modus", "vtp mo"),
  ("vtp domain <name>", "S", "CONF", "Domäne anlegen/beitreten", "vtp do"),
  ("vtp password <pw>", "S", "CONF", "Domänen-Passwort", "vtp pw"),
  c("vtp primary vlan", "VTPv3: Gerät zum Primary machen (EXEC)"),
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
  ("errdisable recovery cause <grund>", "S", "CONF", "Auto-Recovery für beliebigen Grund (z. B. psecure-violation)", "err r c"),
  ("errdisable recovery cause bpduguard|all", "S", "CONF", "Port nach Fehler automatisch aktivieren", "err r c b|all"),
  ("errdisable recovery interval <sek>", "S", "CONF", "Wartezeit (30–86400 s, Std 300)", "err r i"),
))

#tbl("STP-Security / MST", (
  c("spanning-tree guard root", "Root Guard: Port Richtung Access-Switch"),
  c("spanning-tree mode mst", "MST aktivieren"),
  c("spanning-tree mst configuration", "MST-Konfiguration öffnen"),
  c("name <name>", "MST-Name (auf allen Switches gleich)"),
  c("revision <nr>", "MST-Revision"),
  c("instance <id> vlan <liste>", "VLANs einer Instanz zuordnen"),
  c("spanning-tree mst <id> root primary|secondary", "Root / Backup-Root der Instanz"),
  c("spanning-tree mst <id> priority <nr>", "Priorität der Instanz"),
))

#tbl("EtherChannel", (
  ("channel-protocol lacp|pagp", "S", "IF", "Aushandlungsprotokoll", "ch p"),
  ("channel-group <nr> mode active|passive", "S", "IF", "LACP (mind. ein active)", "ch g <nr> mo ac|pa"),
  ("channel-group <nr> mode desirable|auto", "S", "IF", "PAgP (mind. ein desirable)", "ch g <nr> mo de|au"),
  ("channel-group <nr> mode on", "S", "IF", "Statisch, ohne Protokoll", "ch g <nr> mo on"),
  ("interface port-channel <nr>", "S", "CONF", "Port-Channel konfigurieren", "int po <nr>"),
  c("switchport mode trunk", "Port-Channel als Trunk"),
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
  c("ip route <ip> 255.255.255.255 <next-hop>", "Host-Route (Tunnel-/BGP-Peer)"),
  c("ip route 0.0.0.0 0.0.0.0 <next-hop>", "Default-Route"),
  c("ip route <netz> <snm> Null0", "Summary in Tabelle (für BGP network)"),
  c("ip route <netz> <snm> <next-hop> <AD>", "Floating Static (AD > Hauptroute)"),
  c("ip route <netz> <snm> <next-hop> track <nr>", "Route hängt am Track (IP SLA)"),
))

#tbl("RIP", (
  ("router rip", "R", "CONF", "RIP starten", "ro r"),
  ("version 2", "R", "RTR", "RIPv2 (VLSM, Multicast)", "v 2"),
  ("no auto-summary", "R", "RTR", "Keine klassenbasierte Summary", "no a"),
  ("network <netz>", "R", "RTR", "Interfaces per Netz aktivieren", "net"),
  ("passive-interface <int>", "R", "RTR", "Keine Updates senden", "pa"),
  c("default-information originate", "RIP: Default-Route weitergeben"),
  c("redistribute <protokoll> metric <hops>", "RIP: Routen einspeisen"),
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

#tbl("OSPF erweitert / Authentication", (
  c("no passive-interface <int>", "Ausnahme bei passive-interface default"),
  c("redistribute connected|static|bgp <as> subnets", "Routen in OSPF einspeisen"),
  c("ip ospf <pid> area <area>", "OSPF direkt am Interface"),
  c("ip ospf network broadcast|point-to-point|point-to-multipoint", "OSPF-Netzwerktyp"),
  c("ip ospf authentication message-digest", "MD5-Authentifizierung am Interface"),
  c("ip ospf message-digest-key <id> md5 <pw>", "MD5-Schlüssel"),
  c("area <area> authentication message-digest", "Authentifizierung für die ganze Area"),
))

#tbl("RIP-Authentication", (
  c("ip rip authentication mode md5", "MD5 am Interface"),
  c("ip rip authentication key-chain <name>", "Key-Chain verwenden"),
))

#tbl("EIGRP", (
  c("router eigrp <as>", "EIGRP starten"),
  c("eigrp router-id <id>", "Router-ID"),
  c("network <netz> <wildcard>", "Interfaces aktivieren"),
  c("passive-interface <int>", "Keine Hellos senden"),
  c("no auto-summary", "Keine klassenbasierte Summary"),
  c("no ip split-horizon eigrp <as>", "DMVPN-Hub-Tunnel"),
  c("no ip next-hop-self eigrp <as>", "DMVPN Phase 2 (Spoke bleibt Next-Hop)"),
  c("ip authentication mode eigrp <as> md5", "MD5 am Interface"),
  c("ip authentication key-chain eigrp <as> <name>", "Key-Chain am Interface"),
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

#tbl("BGP erweitert", (
  c("bgp log-neighbor-changes", "Nachbaränderungen loggen"),
  c("neighbor <ip> route-reflector-client", "Nachbar ist Route-Reflector-Client"),
  c("neighbor <ip> default-originate", "Default-Route an Nachbar senden"),
  c("neighbor <ip> password <pw>", "MD5-Passwort der Session"),
  c("neighbor <gruppe> peer-group", "Peer-Group anlegen"),
  c("neighbor <ip> peer-group <gruppe>", "Nachbar in Peer-Group"),
  c("neighbor <gruppe> remote-as|update-source|next-hop-self|route-map …", "Optionen für die Gruppe"),
))

#tbl("BGP Aggregation / Route Reflector / IPv4-AF", (
  c("aggregate-address <netz> <snm> [summary-only]", "Aggregat (summary-only: keine Einzelnetze)"),
  c("neighbor <ip> next-hop-self all", "Auch für reflektierte iBGP-Routen (RR)"),
  c("bgp cluster-id <id>", "Redundante RRs: gleiche ID"),
  c("neighbor <ip> maximum-prefix <n> [<schwelle-%>] [warning-only]", "Prefix-Limit"),
  c("address-family ipv4", "IPv4-Address-Family"),
  c("network <netz> mask <snm> / neighbor <ip> activate", "In der AF: Netz / Nachbar"),
))

#tbl2("BGP Best-Path-Reihenfolge", ([Nr], [Attribut], [Gewinnt / Richtung]), (0.5fr, 2fr, 3fr), (
  ([1], [Weight], [höher, nur lokal / IN]),
  ([2], [Local-Pref], [höher, ganzes AS / IN]),
  ([3], [lokal erzeugt], [network/aggregate]),
  ([4], [AS-Path], [kürzer / OUT (prepend)]),
  ([5], [Origin], [i vor e vor ?]),
  ([6], [MED], [niedriger / OUT]),
  ([7], [eBGP vor iBGP], [–]),
  ([8], [IGP-Metrik zum NH], [niedriger]),
  ([9], [Router-ID], [niedriger]),
))

#tbl("BGP Attribute / Filter", (
  c("clear ip bgp * soft", "Route-Maps neu einlesen"),
  c("bgp default local-preference <wert>", "Local-Pref global"),
  c("set as-path prepend <as> <as>", "AS-Path verlängern (OUT)"),
  c("set weight <wert>", "Weight (Route-Map)"),
  c("neighbor <ip> weight <wert>", "Weight pro Nachbar"),
  c("bgp always-compare-med", "MED auch aus anderen AS (optional)"),
  c("neighbor <ip> prefix-list <name> in|out", "Prefix-Filter"),
  c("neighbor <ip> filter-list <as-path-list> in|out", "AS-Path-Filter"),
  c("ip prefix-list <name> seq <nr> deny <netz>/<len>", "Prefix-List deny"),
  c("ip as-path access-list <nr> permit|deny <regex>", "AS-Path-Liste (^$ eigene, _<as>_ im Pfad)"),
  c("match as-path <nr>", "AS-Path matchen (Route-Map)"),
  c("route-map <name> deny <seq> / match <bedingung>", "Blacklist (danach permit-Zeile)"),
  c("neighbor <ip> soft-reconfiguration inbound", "Empfangene Routen speichern"),
  c("clear ip bgp <ip> soft in|out", "Soft-Reset"),
  c("maximum-paths <nr> | maximum-paths ibgp <nr>", "Multipath eBGP / iBGP"),
  c("bgp bestpath as-path multipath-relax", "Multipath bei gleich langem AS-Path"),
  c("bgp dampening <half-life> <reuse> <suppress> <max-suppress>", "Dampening (Std 15 750 2000 60)"),
  c("auto-summary", "Klassenweise Summary (redistributete Netze)"),
  c("set origin igp|incomplete", "Origin setzen (Route-Map)"),
  c("redistribute connected|static|ospf <id> route-map <name>", "Redistribution mit Route-Map"),
))

#tbl("BGP-IPv6", (
  c("ipv6 unicast-routing", "IPv6-Routing ein"),
  c("bgp router-id <ipv4-id>", "Router-ID von Hand (ohne IPv4)"),
  c("neighbor <ipv6> remote-as <as>", "IPv6-Nachbar"),
  c("no bgp default ipv4-unicast", "Neighbor nicht automatisch in IPv4"),
  c("address-family ipv6", "IPv6-Address-Family"),
  c("network <prefix>/<len>", "Netz ankündigen"),
  c("neighbor <ipv6> activate", "Nachbar aktivieren"),
  c("ipv6 address <prefix>/<len>|<prefix>/64 eui-64", "IPv6-Adresse am Interface"),
  c("ipv6 prefix-list <name> seq <nr> permit <prefix>/<len> [ge <n>] [le <n>]", "IPv6-Prefix-List"),
  c("match ipv6 address prefix-list <name>", "In Route-Map matchen"),
))

#tbl("BGP Communities / Confederation", (
  c("ip bgp-community new-format", "Format AS:NN"),
  c("set community <as:nn> [additive]", "Community setzen (Route-Map)"),
  c("set community no-export|no-advertise|local-AS", "Reichweite begrenzen"),
  c("ip community-list <nr> permit <as:nn>", "Community-List"),
  c("match community <nr>", "Community matchen"),
  c("neighbor <ip> send-community", "Community mitsenden"),
  c("bgp confederation identifier <confed-as>", "Confederation-AS"),
  c("bgp confederation peers <sub-as>", "Andere Sub-AS in der Confederation"),
))

// =====================================================================
= IP-Dienste

#tbl("NAT / PAT", (
  ("ip nat inside|outside", "R", "IF", "Interface = innen / außen", "ip n i|o"),
  ("ip nat inside source static <privat-ip> <öffentl-ip>", "R", "CONF", "Statisches NAT", "ip n i s s"),
  ("ip nat pool <name> <start> <ende> netmask <snm>", "R", "CONF", "Adress-Pool", "ip nat pool"),
  ("ip nat inside source list <acl> pool <name> [overload]", "R", "CONF", "Dynamisches NAT (overload = PAT)", "ip n i s l"),
  ("ip nat inside source list <acl> interface <int> overload", "R", "CONF", "PAT über Interface-IP", "ip n i s l <acl> i <int> o"),
  c("ip access-list extended NAT", "PAT-ACL anlegen"),
  c("deny ip <lan> <wc> <remote-lan> <wc>", "VPN-Traffic nicht NATen"),
  c("permit ip <lan> <wc> any", "Rest NATen"),
))

#tbl("DHCP", (
  ("service dhcp", "R", "CONF", "DHCP-Dienst ein (immer)", "ser dhcp"),
  ("ip dhcp excluded-address <ip> [<ip>]", "R", "CONF", "Adressen aus Pool ausnehmen", "ip dh ex"),
  ("ip dhcp pool <name>", "R", "CONF", "Pool anlegen", "ip dh po"),
  ("network <ip> <snm>", "R", "DHCP", "Adressbereich", "net"),
  ("default-router <ip>", "R", "DHCP", "Gateway für Clients", "defa"),
  ("dns-server <ip>", "R", "DHCP", "DNS-Server für Clients", "dns"),
  c("ip helper-address <ip>", "DHCP-Relay am Client-Interface"),
  c("host <ip> <mask>", "Fixe Lease für Client (Pool)"),
  c("client-identifier <client-id>", "Client-ID (aus show ip dhcp binding)"),
  c("domain-name <name>", "Domäne für Clients"),
  c("ip address dhcp", "Router als DHCP-Client (IF)"),
  c("no ip dhcp snooping information option", "Option 82 aus (Snooping)"),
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

#tbl("IPsec-VTI (IKEv1)", (
  c("crypto ipsec profile <prof>", "IPsec-Profil"),
  c("set transform-set <name>", "Transform-Set im Profil"),
  c("tunnel mode ipsec ipv4", "IPsec-VTI-Modus"),
  c("tunnel protection ipsec profile <prof>", "Profil am Tunnel (keine Crypto-Map)"),
))

#tbl("DMVPN Hub", (
  c("interface Tunnel0", "Hub-Tunnel"),
  c("ip address <ip> <subnet>", "Tunnel-IP"),
  c("no ip redirects", "Phase 1/2: keine Redirects"),
  c("ip mtu 1400 | ip tcp adjust-mss 1360", "MTU / MSS anpassen"),
  c("ip nhrp authentication <secret>", "NHRP-Passwort"),
  c("ip nhrp map multicast dynamic", "Multicast an dynamische Spokes"),
  c("ip nhrp network-id 1", "NHRP-Netz-ID"),
  c("tunnel source <int>", "Tunnel-Quelle"),
  c("tunnel mode gre multipoint", "mGRE"),
))

#tbl("DMVPN Spoke", (
  c("ip nhrp map <hub-tunnel-ip> <hub-ip>", "Hub: Tunnel-IP → physische IP"),
  c("ip nhrp map multicast <hub-ip>", "Multicast zum Hub"),
  c("ip nhrp nhs <hub-tunnel-ip>", "Hub als NHS"),
  c("ip nhrp network-id 1 | ip nhrp authentication <secret>", "Wie am Hub"),
  c("tunnel source <int> / tunnel mode gre multipoint", "mGRE (Phase 2/3)"),
  c("tunnel destination <hub-ip>", "Phase 1 statt mGRE"),
))

#tbl("DMVPN Phase 2 / 3", (
  c("ip ospf network broadcast + ip ospf priority 255", "Phase 2 Hub"),
  c("ip ospf network broadcast + ip ospf priority 0", "Phase 2 Spoke"),
  c("ip nhrp redirect", "Phase 3 Hub"),
  c("ip nhrp shortcut", "Phase 3 Spoke"),
  c("ip ospf network point-to-multipoint", "Phase 3 alle"),
  c("no tunnel destination", "Wechsel P1 → P2 (erst entfernen)"),
  c("clear ip nhrp", "NHRP-Cache löschen"),
))

#tbl("DMVPN mit IPsec", (
  c("crypto ipsec transform-set <ts> <enc> <hash>", "Transform-Set"),
  c("mode transport", "Transport-Modus"),
  c("crypto ipsec profile <prof> / set transform-set <ts>", "IPsec-Profil"),
  c("tunnel protection ipsec profile <prof>", "Am Tunnel0 (Hub + Spokes)"),
))

#tbl("IKEv2 / FlexVPN Site-to-Site", (
  c("crypto ikev2 proposal <prop>", "Eigenes Proposal"),
  c("encryption aes-cbc-256 | integrity sha256 | group 14", "Proposal-Parameter"),
  c("crypto ikev2 policy <pol> / proposal <prop>", "Policy mit Proposal"),
  c("crypto ikev2 keyring <kr>", "Keyring"),
  c("peer <name> / address <peer-ip> / pre-shared-key <key>", "Peer und Schlüssel"),
  c("crypto ikev2 profile <prof>", "IKEv2-Profil"),
  c("match identity remote address <peer-ip> 255.255.255.255", "Peer-Identität"),
  c("identity local address <eigene-ip>", "Eigene Identität"),
  c("authentication remote|local pre-share", "Authentifizierung per PSK"),
  c("keyring local <kr>", "Keyring zuordnen"),
  c("crypto ipsec profile <prof> / set ikev2-profile <prof>", "IPsec-Profil mit IKEv2"),
  c("interface Tunnel <nr>", "Tunnel-Interface"),
  c("tunnel source <int> / tunnel destination <peer-ip>", "Tunnel-Endpunkte"),
  c("tunnel mode ipsec ipv4", "IPsec-VTI"),
  c("tunnel protection ipsec profile <prof>", "Profil anwenden"),
))

#tbl("FlexVPN Hub & Spoke", (
  c("crypto ikev2 keyring <kr>", "Hub: peer <gruppe>, address 0.0.0.0 0.0.0.0, PSK local/remote"),
  c("aaa new-model", "AAA ein"),
  c("aaa authorization network <liste> local", "Lokale Autorisierung"),
  c("crypto ikev2 authorization policy <pol>", "Autorisierungs-Policy"),
  c("route set interface | route set access-list <acl>", "Routen per IKEv2 verteilen"),
  c("ip access-list standard <acl> / permit any|<ip> <wildcard>", "Zu verteilende Netze"),
  c("crypto ikev2 profile <prof>", "Profil: match identity remote fqdn, identity local fqdn, PSK"),
  c("aaa authorization group psk list <liste> <pol>", "Autorisierung im Profil"),
  c("virtual-template 1", "Hub: Virtual-Template im Profil"),
  c("interface Loopback0 / ip address <ip> <mask>", "Hub: Vorlage-Interface"),
  c("interface Virtual-Template 1 type tunnel", "Hub: ip unnumbered, tunnel source, tunnel protection"),
  c("interface Tunnel 0", "Spoke: ip address, tunnel source/destination <hub-ip>, protection"),
))

#tbl("IKEv2 Config Exchange", (
  c("ip local pool <pool> <start-ip> <end-ip>", "Hub: Adresspool"),
  c("crypto ikev2 authorization policy <pol>", "Hub: Policy"),
  c("pool <pool>", "Adresse aus Pool vergeben"),
  c("route set remote ipv4 <netz> <snm>", "Netz an Spoke senden"),
  c("route accept any", "Spoke: Routen annehmen"),
  c("ip address negotiated", "Spoke: Tunnel-IP vom Hub"),
))

#tbl("Zone-Based Firewall", (
  c("class-map type inspect match-any|match-all <name>", "Class-Map (ODER / UND)"),
  c("match access-group name <acl>", "ACL matchen"),
  c("match protocol tcp|udp|icmp|http|https|ssh|dns", "Protokoll matchen"),
  c("match class-map <name>", "Andere Class-Map matchen"),
  c("policy-map type inspect <name>", "Policy-Map"),
  c("class type inspect <name>", "Class zuordnen"),
  c("inspect | pass | drop", "Aktion (inspect = stateful)"),
  c("class class-default / drop log", "Rest verwerfen"),
  c("zone security <name>", "Zone anlegen"),
  c("zone-pair security <name> source <zone> destination <zone>", "Zone-Pair (je Richtung, Router = self)"),
  c("service-policy type inspect <policy>", "Policy am Zone-Pair"),
  c("zone-member security <zone>", "Interface in Zone (zuletzt)"),
))

// =====================================================================
= Security / ACL

#tbl("ACL", (
  ("access-list <nr> permit|deny <ip> <wildcard>|any|host <ip>", "R", "CONF", "Nummerierte ACL (std 1–99, ext 100–199)", "acc <nr> p|d"),
  ("ip access-list standard|extended <name|nr>", "R", "CONF", "Benannte ACL", "ip acc stan|ext"),
  ("permit|deny [<seq>] <protokoll> <quelle> <ziel>", "R", "ACL", "Regel, Seq in 10er-Schritten", "permit|deny"),
  ("ip access-group <name|nr> in|out", "R", "IF", "ACL ans Interface", "ip acc-g"),
  ("access-class <name|nr> in|out", "R", "LINE", "ACL auf VTY (Zugriff aufs Gerät)", "access-class"),
  c("permit|deny host <ip> [log]", "Einzelnes Gerät, optional loggen"),
  c("no ip access-list extended <name>", "Vor Neu-Einfügen löschen"),
))

#tbl2("ACE-Syntax (extended)", ([Teil], [Format]), (1.2fr, 5fr), only: 1, (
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

#tbl2("Protokolle in ACLs", ([Protokoll], [Port / Protokoll], [Multicast]), (1.2fr, 2fr, 2.4fr), (
  ([OSPF], [ospf], [224.0.0.5 (alle Router), 224.0.0.6 (DR/BDR)]),
  ([EIGRP], [eigrp], [224.0.0.10]),
  ([RIP], [udp 520], [224.0.0.9]),
  ([LDP], [udp/tcp 646], [224.0.0.2]),
  ([HSRP], [udp 1985], [v1: 224.0.0.2, v2: 224.0.0.102]),
  ([Syslog], [udp 514], [–]),
  ([ISAKMP / NAT-T], [udp 500 / udp 4500], [–]),
  ([IPsec ESP / AH], [esp / ahp], [–]),
  ([IKEv2], [udp 500 / 4500], [–]),
  ([GRE], [gre], [–]),
  ([BGP], [tcp 179], [–]),
))

#tbl("CBAC", (
  ("ip inspect name <name> icmp|tcp|udp", "R", "CONF", "Stateful Inspection", "ip ins <name>"),
  ("ip inspect <name> in|out", "R", "IF", "Inspection am Interface", "ip ins <name> in"),
))

#tbl("Dynamische ACL (Lock-and-Key)", (
  c("username <name> password <pw>", "Benutzer anlegen"),
  c("username <name> autocommand access-enable host timeout <min>", "Nach Login Zugriff freischalten"),
  c("permit tcp any host <router-ip> eq telnet", "Telnet zum Router erlauben (ACL)"),
  c("dynamic <name> timeout <min> permit ip any any", "Dynamischer Eintrag (ACL)"),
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
  ("lifetime <sek>", "R", "ISA", "Phase-1-Lebensdauer", ""),
  ("authentication pre-share", "R", "ISA", "Authentifizierung per PSK", ""),
  ("set pfs group14", "R", "CM", "Perfect Forward Secrecy", ""),
  ("set security-association lifetime seconds <sek>", "R", "CM", "Phase-2-Lebensdauer", ""),
  ("set ikev2-profile <prof>", "R", "CM", "IKEv2-Profil (nur bei IKEv2-Crypto-Map)", ""),
  ("crypto ipsec security-association idle-time <sek>", "R", "CONF", "SA-Idle-Timeout (4 h = 14400)", ""),
))

// =====================================================================
= MPLS

#tbl("MPLS / LDP", (
  c("ip cef", "CEF ein (alle Core-Links)"),
  c("mpls label protocol ldp", "LDP als Protokoll"),
  c("mpls ldp router-id Loopback0 force", "LDP-Router-ID"),
  c("mpls ip", "MPLS am Interface"),
  c("mpls ldp autoconfig", "Alternativ unter router ospf"),
))

// =====================================================================
= Betrieb

#tbl("Syslog erweitert", (
  c("logging on", "Logging ein"),
  c("logging buffered [<größe>] [<lvl>]", "Log im RAM"),
  c("logging host <ip> transport udp port <port>", "Syslog-Server mit Port"),
  c("logging source-interface <int>", "Quell-Interface"),
  c("logging origin-id string <name>|hostname", "Absender-Kennung"),
  c("deny ip any host <ip> log", "ACL-Treffer loggen (ACL)"),
))

#tbl("Show: EIGRP / RIP / BGP / MPLS / VPN / ZBF", (
  sh("show ip eigrp neighbors|topology", "R", "EIGRP-Nachbarn / Topologie"),
  sh("show ip rip database", "R", "RIP-Datenbank"),
  sh("show ip bgp [summary|<netz>]", "R", "BGP-Tabelle / Nachbarn"),
  sh("show ip bgp neighbors <ip> advertised-routes|routes|received-routes", "R", "Routen je Nachbar (received nur mit soft-reconfiguration)"),
  sh("show ip bgp regexp <regex>|community", "R", "BGP nach AS-Path / Community"),
  sh("show bgp ipv6 unicast [summary]", "R", "BGP-IPv6"),
  sh("show route-map  |  show ip prefix-list", "R", "Route-Maps / Prefix-Lists"),
  sh("show mpls ldp neighbor  |  show mpls forwarding-table", "R", "LDP-Nachbarn / Label-Tabelle"),
  sh("show logging", "A", "Log-Puffer und Einstellungen"),
  sh("show crypto isakmp sa|ipsec sa|session", "R", "IKEv1/IPsec-Status"),
  sh("show crypto ikev2 sa [detailed]", "R", "IKEv2-SAs"),
  sh("show zone security  |  show zone-pair security", "R", "ZBF-Zonen / Zone-Pairs"),
  sh("show policy-map type inspect zone-pair sessions", "R", "Aktive ZBF-Sessions"),
  sh("show track", "R", "Track-Objekte"),
  sh("show dmvpn [detail]", "R", "DMVPN-Status"),
  sh("show ip nhrp", "R", "NHRP-Cache"),
  sh("show ip route next-hop-override", "R", "Routen mit Next-Hop-Override"),
  sh("show ip bgp dampening dampened-paths", "R", "Gedämpfte Routen"),
  sh("show ip route static", "R", "Statische Routen"),
  sh("show run | section <text>", "A", "Config-Abschnitt anzeigen"),
))

#tbl("Debug", (
  sh("debug ip dhcp server packet", "R", "DHCP-Server debuggen"),
  sh("debug crypto ikev2", "R", "IKEv2 debuggen"),
  sh("debug nhrp", "R", "NHRP debuggen"),
  sh("undebug all", "A", "Alle Debugs aus"),
))

// =====================================================================
= Show-Befehle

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

// =====================================================================
// Basics (Grundlagen): am Ende, nur mit --input basics=true
#if mit-basics [
  #if nur-befehle { colbreak() } else { pagebreak() }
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

  #tbl("Layer-3-Switch / Ports", (
    c("ip routing", "Routing auf dem Switch ein"),
    c("no switchport", "Port wird Routed Port"),
    c("interface range <int>-<nr>, <int>-<nr>", "Mehrere Ports auswählen"),
    c("shutdown", "Ungenutzte Ports deaktivieren"),
    c("no shutdown", "Interface aktivieren"),
  ))

  #tbl("AAA-Login / SSH-Absicherung", (
    c("aaa authentication login <liste> local", "Login-Liste mit lokalen Usern"),
    c("login authentication <liste>", "Liste an Line binden"),
    c("access-class <acl> in", "Nur diese Quellen auf die VTYs"),
    c("ip ssh time-out <sek>", "SSH-Login-Zeitlimit"),
    c("ip ssh authentication-retries <nr>", "Max. SSH-Loginversuche"),
    c("ip http server | ip http secure-server", "HTTP / HTTPS-Server"),
    c("login block-for <sek> attempts <n> within <sek>", "Login sperren"),
  ))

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

  #tbl("Allgemein / Interfaces / VLAN / STP", (
    sh("show interfaces [<int>]", "A", "Details zu Interfaces", short: "sh int"),
    sh("show interface status", "S", "Kurzübersicht aller Ports", short: "sh int sta"),
    sh("show spanning-tree [vlan <vlan>|summary]", "S", "STP-Status", short: "sh span"),
    sh("show vtp status", "S", "VTP-Status", short: "sh vtp sta"),
  ))

  #tbl("Nachbarn / SSH / Zeit / Sicherheit", (
    sh("show cdp|lldp neighbors [detail]", "A", "Direkte Nachbarn", short: "sh cdp nei det"),
    sh("show cdp|lldp [traffic|entry <gerät>]", "A", "Status, Statistik, Nachbar", short: "sh cdp"),
    sh("show ip ssh", "A", "SSH-Status und Version", short: "sh ip ssh"),
    sh("show crypto key mypubkey rsa", "A", "Öffentlicher RSA-Schlüssel", short: "sh cry key mypub rsa"),
    sh("show clock  |  show ntp status", "A", "Uhrzeit / NTP-Sync", short: "sh clo | sh ntp sta"),
    sh("show ip ports all", "A", "Offene Ports", short: "sh ip ports all"),
    sh("show control-plane host open-ports", "A", "Offene Ports der Control Plane", short: "sh ctrl-plane host open-ports"),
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
    sh("show interfaces trunk", "S", "Trunk-Ports, erlaubte VLANs", short: "sh int tr"),
    sh("show vlan brief", "S", "VLANs und Ports", short: "sh vlan br"),
    sh("show interface vlan <vlan>", "S", "SVI-Status", short: "sh int vlan"),
  ))
]
