#import "@preview/cram-snap:0.2.2": *

#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 0.5cm, top: 0.5cm, bottom: 1cm),
  footer-descent: 25%,
  footer: context align(right, text(size: 8pt)[
    #text(weight: "bold")[Blatt #counter(page).display()]#text(fill: luma(130))[ von #counter(page).final().first()]
  ]),
)
#set text(font: ("Arial", "Liberation Sans"), size: 7.85pt, lang: "de")
#show table.cell.where(y: 0): set text(weight: "bold", size: 0.7em)

// Tabellen nie über Spalten oder Seiten umbrechen
#show table: it => block(breakable: false, it)
// Abstand vor neuen Kapiteln statt Trennlinien (Überschriften bleiben am Inhalt kleben)
#show heading.where(level: 1): set block(above: 1.6em, below: 0.8em)

// Version und Stand setzt GitHub beim automatischen Build (siehe .github/workflows/build.yml).
// Lokal gebaut steht dort "lokal" und das heutige Datum.
#let version = sys.inputs.at("version", default: "lokal")
#let stand = sys.inputs.at("stand", default: datetime.today().display("[day].[month].[year]"))

#set document(
  title: [Befehlsreferenz],
  description: [für die PLF und SRDP in Netzwerktechnik (NWT)],
  author: "5CN / 5AX",
)

#show: cram-snap.with(
  title: [*Befehlsreferenz*],
  subtitle: [für die PLF und SRDP in Netzwerktechnik (NWT) · Version #version · Stand #stand],
  column-number: 4,
)
#set table(columns: (2fr, 0fr))

// ---------- CCNA-Basis ----------
#include "chapter/grund-conf.typ"
#include "chapter/stp.typ"
#include "chapter/vtp.typ"
#include "chapter/etherchannel.typ"
#include "chapter/portsecurity.typ"
#include "chapter/dhcp.typ"
#include "chapter/hsrp.typ"

// ---------- Routing ----------
#include "chapter/rip.typ"
#include "chapter/ospf.typ"
#include "chapter/eigrp.typ"
#include "chapter/auth.typ"

// ---------- BGP ----------
#include "chapter/bgp.typ"
#include "chapter/advbgp.typ"

// ---------- Security / VPN ----------
#include "chapter/acl.typ"
#include "chapter/vpn.typ"
#include "chapter/zbf.typ"

// ---------- MPLS / Logging ----------
#include "chapter/mpls.typ"
#include "chapter/syslog.typ"
#include "chapter/show.typ"
#include "chapter/protokolle.typ"

// Basics: standardmäßig ausgeblendet. Einblenden mit: typst compile --input basics=true main.typ
#if sys.inputs.at("basics", default: "false") == "true" {
  colbreak()
  include "chapter/basics.typ"
}

#colbreak()
#image("chapter/nwt-happy.png", width: 100%)
#align(center, text("Wir wünschen viel Erfolg bei der PLF und SRDP :)", size: 9.5pt))

#v(8pt)
#table(
  theader[Erstellt von],
  [5CN 2024/25: Albin Gashi, Bernd Reither, Viktor Kreuzer, Mehmet Balikci, Julian Burger, Gabriel Vogler, David Koch, Filip Ilic, Magdalena Feldhofer], [],
  [Überarbeitet für die PLF: 5AX 2026/27], [],
)
