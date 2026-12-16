# SRDP-NWT-Befehlsreferenz

[![Version](https://img.shields.io/github/v/release/Zyrok3/SRDP-NWT-Befehlsreferenz?label=Version)](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases/latest)

Befehlsreferenz für die praktische Leistungsfeststellung (PLF) und die schriftliche Reife- und Diplomprüfung (SRDP) in Netzwerktechnik (NWT) an der HTL Rennweg.

## 📄 PDF herunterladen

**[Neueste Version herunterladen](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases/latest)**: Dort unter „Assets“ die Datei `SRDP_NWT_Befehlsreferenz_v….pdf` anklicken.

Die aktuelle Versionsnummer steht oben im Abzeichen, im Dateinamen und im PDF selbst unter dem Titel (mit Datum). So sieht man auch auf einem Ausdruck, ob er aktuell ist.

### Abgegebene Fassungen

| Version | Datum | Wofür |
|---|---|---|
| [v2.7](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases/tag/v2.7) | 16.12.2026 | an Prof. Schöndorfer geschickt, für die PLF am 18.12.2026 |

## Versionen

Bei jeder Änderung am Inhalt (`main.typ`, `chapter/`) auf `main` baut GitHub das PDF automatisch neu und zählt die Version um eins hoch (v2.0, v2.1, v2.2, …). Änderungen nur an der README oder am Workflow erzeugen keine neue Version. Niemand muss dafür etwas extra tun. Alle bisherigen Versionen findet man unter [Releases](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/releases). Den Ablauf steuert `.github/workflows/build.yml`.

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

## Weggelassene Kapitel

Die aktuelle Fassung ist auf die PLF zugeschnitten. Kapitel, die erst für die SRDP gebraucht werden (Linux/Netplan, NETCONF/RESTCONF, XML-Parser, SNMP, VRF, MPLS Overlay VPN), sind in [Version v2.0](https://github.com/Zyrok3/SRDP-NWT-Befehlsreferenz/tree/v2.0/chapter) noch enthalten und können von dort zurückgeholt werden.

## Entstehung

Version 1 dieser Befehlsreferenz stammt von der 5CN (Jahrgang 2024/25), ursprünglich im Repo [HTL3R-DA-24-25/RDP-NWT](https://github.com/HTL3R-DA-24-25/RDP-NWT) (privat). Überarbeitet für die PLF von der 5AX (2026/27). Danke an die 5CN:

Albin Gashi, Bernd Reither, Viktor Kreuzer, Mehmet Balikci, Julian Burger, Gabriel Vogler, David Koch, Filip Ilic und Magdalena Feldhofer.
