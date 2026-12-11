# SRDP-NWT-Befehlsreferenz

[![Version](https://img.shields.io/github/v/release/Zyrok3/SRDP-NWT-Befehlsreferenz?label=Version)](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases/latest)

Befehlsreferenz für die schriftliche Reife- und Diplomprüfung (SRDP) in Netzwerktechnik (NWT) an der HTL Rennweg.

## 📄 PDF herunterladen

**[Neueste Version herunterladen](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases/latest)**: Dort unter „Assets“ die Datei `SRDP_NWT_Befehlsreferenz_v….pdf` anklicken.

Die aktuelle Versionsnummer steht oben im Abzeichen, im Dateinamen und im PDF selbst unter dem Titel (mit Datum). So sieht man auch auf einem Ausdruck, ob er aktuell ist.

## Versionen

Bei jeder Änderung auf `main` baut GitHub das PDF automatisch neu und zählt die Version um eins hoch (v2.0, v2.1, v2.2, …). Niemand muss dafür etwas extra tun. Alle bisherigen Versionen findet man unter [Releases](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases). Den Ablauf steuert `.github/workflows/build.yml`.

Version 1 war die Befehlsreferenz der 5CN (siehe unten).

## Mitarbeiten

Das Dokument ist in [Typst](https://typst.app) geschrieben.

- `main.typ`: Layout und Reihenfolge der Kapitel
- `chapter/`: ein Kapitel pro Thema (OSPF, BGP, ACL, VPN, …)

Ablauf: Repo klonen, vor dem Arbeiten `git pull`, Änderungen machen, dann `git commit` und `git push`.

### PDF lokal ansehen

**In VS Code (am einfachsten):** Extension *Tinymist Typst* installieren, `main.typ` öffnen und die Vorschau starten.

**Im Terminal:**

```
winget install --id Typst.Typst
typst compile main.typ SRDP_Befehlsreferenz.pdf
```

Mit `typst watch` statt `typst compile` wird das PDF bei jedem Speichern neu gebaut. Mit [just](https://github.com/casey/just) gehen auch `just build` und `just watch`. Lokal gebaute PDFs zeigen „Version lokal“ und werden nicht ins Repo hochgeladen (siehe `.gitignore`).

## To-Dos

- [x] Grundkonfiguration
- [x] STP
- [x] DTP
- [x] VTP
- [x] Etherchannel
- [x] Port-Security
- [x] DHCP
- [x] NAT/PAT
- [x] HSRP
- [x] RIP
- [x] OSPF
- [x] BGP
- [x] Advanced BGP
- [x] ACL
- [x] IPsec
- [x] DMVPN
- [x] FlexVPN
- [x] Zone-Based-Firewall
- [x] VRF
- [x] NET/RESTCONF
- [x] Syslog
- [ ] SNMP
- [x] Linux-Basics
- [ ] Show-Befehle (?)

## Entstehung

Diese Befehlsreferenz basiert auf der Arbeit der 5CN (Jahrgang 2024/25), ursprünglich im Repo [HTL3R-DA-24-25/RDP-NWT](https://github.com/HTL3R-DA-24-25/RDP-NWT) (privat). Danke an:

Albin Gashi, Bernd Reither, Viktor Kreuzer, Mehmet Balikci, Julian Burger, Gabriel Vogler, David Koch, Filip Ilic und Magdalena Feldhofer.
