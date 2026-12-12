#import "@preview/cram-snap:0.2.2": *

#set page(
  paper: "a4",
  flipped: true,
  margin: (x: 0.5cm, top: 0.5cm, bottom: 0.9cm),
  footer-descent: 35%,
  // Fußzeile: Blattnummer + Kapitel, die auf diesem Blatt beginnen
  footer: context {
    let seite = here().page()
    let kapitel = query(heading.where(level: 1))
      .filter(h => h.location().page() == seite)
      .map(h => h.body)
    set text(size: 6.5pt, fill: luma(110))
    line(length: 100%, stroke: 0.4pt + luma(190))
    v(-2pt)
    grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      if kapitel.len() > 0 { kapitel.join([ · ]) },
      [*Blatt #counter(page).display() / #counter(page).final().first()*],
    )
  },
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
#include "chapter/nat.typ"
#include "chapter/hsrp.typ"

// ---------- Routing ----------
#include "chapter/static.typ"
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

#colbreak()
#image("chapter/nwt-happy.png", width: 100%)
#align(center, text("Wir wünschen viel Erfolg bei der PLF und SRDP :)", size: 9.5pt))

#v(8pt)
#table(
  theader[Erstellt von],
  [5CN 2024/25: Albin Gashi, Bernd Reither, Viktor Kreuzer, Mehmet Balikci, Julian Burger, Gabriel Vogler, David Koch, Filip Ilic, Magdalena Feldhofer], [],
  [Überarbeitet für die PLF: 5AX 2026/27], [],
)
