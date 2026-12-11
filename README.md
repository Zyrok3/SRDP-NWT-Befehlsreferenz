# SRDP-NWT-Befehlsreferenz

[![Version](https://img.shields.io/github/v/release/Zyrok3/SRDP-NWT-Befehlsreferenz?label=Version)](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases/latest)

Befehlsreferenz für die praktische Leistungsfeststellung (PLF) und die schriftliche Reife- und Diplomprüfung (SRDP) in Netzwerktechnik (NWT) an der HTL Rennweg.

## 📄 PDF herunterladen

**[Neueste Version herunterladen](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases/latest)**: Dort unter „Assets“ die Datei `SRDP_NWT_Befehlsreferenz_v….pdf` anklicken.

Die aktuelle Versionsnummer steht oben im Abzeichen, im Dateinamen und im PDF selbst unter dem Titel (mit Datum). So sieht man auch auf einem Ausdruck, ob er aktuell ist.

## Versionen

Bei jeder Änderung auf `main` baut GitHub das PDF automatisch neu und zählt die Version um eins hoch (v2.0, v2.1, v2.2, …). Niemand muss dafür etwas extra tun. Alle bisherigen Versionen findet man unter [Releases](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases). Den Ablauf steuert `.github/workflows/build.yml`.

Version 1 war die Befehlsreferenz der 5CN (siehe unten).

## Mitarbeiten

Das Dokument ist in [Typst](https://typst.app) geschrieben.

- `main.typ`: Layout und Reihenfolge der Kapitel
- `chapter/`: ein Kapitel pro Thema (OSPF, EIGRP, BGP, ACL, VPN, …)

Ablauf: Repo klonen, vor dem Arbeiten `git pull`, Änderungen machen, dann `git commit` und `git push`.

### PDF lokal ansehen

**In VS Code (am einfachsten):** Extension *Tinymist Typst* installieren, `main.typ` öffnen und die Vorschau starten.

**Im Terminal:**

```
winget install --id Typst.Typst
typst compile main.typ SRDP_Befehlsreferenz.pdf
```

Mit `typst watch` statt `typst compile` wird das PDF bei jedem Speichern neu gebaut. Mit [just](https://github.com/casey/just) gehen auch `just build` und `just watch`. Lokal gebaute PDFs zeigen „Version lokal“ und werden nicht ins Repo hochgeladen (siehe `.gitignore`).

## Änderungen gegenüber der 5CN-Fassung

Die aktuelle Fassung ist auf die PLF zugeschnitten. Kapitel, die dafür nicht gebraucht werden, sind entfernt, können aber für die SRDP jederzeit aus dem Git-Verlauf (Version v2.0) zurückgeholt werden: Linux/Netplan, NETCONF/RESTCONF, XML-Parser, SNMP, VRF und MPLS Overlay VPN.

**Neu:**

- EIGRP (inkl. Authentifizierung und `no ip split-horizon` / `no ip next-hop-self` über DMVPN)
- BGP: Best-Path-Reihenfolge mit Richtung (IN/OUT), IPv6, Confederations, Multipath, Dampening, Communities, Soft-Reconfiguration
- DMVPN Phase 1/2/3, IPsec-Profil, OSPF-Netzwerktypen
- FlexVPN Site-to-Site (sVTI) und Hub & Spoke
- Zone-Based-Firewall-Regeln (self-Zone, pass in beide Richtungen, intra-zone)
- MPLS/LDP-Grundkonfiguration
- AAA, VLAN/Trunk, Router-on-a-Stick, errdisable recovery, NAT-Ausnahme für VPN
- Show- und Debug-Befehle für BGP, DMVPN, IKEv2, ZBF, EIGRP, RIP und MPLS
- Protokoll-Tabelle um EIGRP, HSRPv2, NAT-T, LDP und traceroute ergänzt
- Aus der PLF-Angabe (Mai 2026) und dem Bewertungsskript: statische Routen inkl. Floating Static Route, `logging synchronous` und `exec-timeout 0 0`, HSRP-Name und -Timer, GRE-Tunnel, IPsec-Werte und SA-Idle-Timeout, DHCP mit manueller Lease, ungenutzte Ports abschalten, `service password-encryption`, `logging origin-id`, Root Guard
- CCNA: Layer-3-Switch (SVI), native VLAN und DTP (`nonegotiate`), MST, DHCP Snooping, `passive-interface default`, OSPF-Area-Authentifizierung, dynamisches NAT mit Pool
- Layout: Tabellen brechen nicht mehr über Spalten um, keine Trennlinien mehr

**Korrigiert:**

| Vorher | Richtig |
|---|---|
| `neighbor <IP> route-reflector` | `neighbor <IP> route-reflector-client` |
| `ebgp-multihop <AS>` | `ebgp-multihop <TTL>` (Hop-Anzahl) |
| OSPF `priority <NUMBER>` unter `router ospf` | nur `ip ospf priority` am Interface |
| `spanning-tree bpduguard` | `spanning-tree bpduguard enable` |
| `vtp primary` | `vtp primary vlan` |
| `ip access-list <NUMBER>` | `ip access-list standard` bzw. `extended` |
| Standard-ACL mit `<PROTOCOL>` | Standard-ACL kennt kein Protokoll |
| `ip dhcp excluded-address <IP>` | `<VON-IP> [<BIS-IP>]` |
| IP SLA ohne `ip sla schedule` | ohne schedule läuft die SLA nie, der Track bleibt down |
| `crypto isakmp key` eingerückt | globaler Befehl, kein Sub-Mode |
| DMVPN-Spoke `ip nhrp map multicast dynamic` | gehört nur auf den Hub |
| `neighbor <PEER-GROUP> version 4` | entfernt (veraltet, Default) |
| `show ip dhcp bindings` | `show ip dhcp binding` |
| RIP-Auth nur mit key-chain | zusätzlich `ip rip authentication mode md5`, sonst Klartext |
| BGP-IPv4-AF `network <NETWORK>` | `network <NETWORK> mask <SUBMASK>` |
| BGP-IPv6 `remote-as` in der Address-Family | `remote-as` im Router-Modus, in der AF nur `activate` |
| rsyslog `Module`/`Input` | `module`/`input` (klein) |

## Entstehung

Version 1 dieser Befehlsreferenz stammt von der 5CN (Jahrgang 2024/25), ursprünglich im Repo [HTL3R-DA-24-25/RDP-NWT](https://github.com/HTL3R-DA-24-25/RDP-NWT) (privat). Überarbeitet für die PLF von der 5AX (2026/27). Danke an die 5CN:

Albin Gashi, Bernd Reither, Viktor Kreuzer, Mehmet Balikci, Julian Burger, Gabriel Vogler, David Koch, Filip Ilic und Magdalena Feldhofer.
