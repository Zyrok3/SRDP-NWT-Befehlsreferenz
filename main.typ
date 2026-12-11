#import "@preview/cram-snap:0.2.2": *

#set page(paper: "a4", flipped: true, margin: 0.5cm)
#set text(font: ("Arial", "Liberation Sans"), size: 7.85pt)
#show table.cell.where(y: 0): set text(weight: "bold", size: 0.7em)

// Version und Stand setzt GitHub beim automatischen Build (siehe .github/workflows/build.yml).
// Lokal gebaut steht dort "lokal" und das heutige Datum.
#let version = sys.inputs.at("version", default: "lokal")
#let stand = sys.inputs.at("stand", default: datetime.today().display("[day].[month].[year]"))

#set document(
  title: [Befehlsreferenz],
  description: [für die schriftliche Reife- und Diplomprüfung (SRDP) in Netzwerktechnik (NWT)],
  author: "5CN",
)

#show: cram-snap.with(
  title: [*Befehlsreferenz*],
  subtitle: [für die schriftliche Reife- und Diplomprüfung (SRDP) in Netzwerktechnik (NWT) · Version #version · Stand #stand],
  column-number: 4,
)
#set table(columns: (2fr, 0fr))
// dieser dreck macht alles kaputt
//#set table(row-gutter: -0.5em)

#include "chapter/grund-conf.typ"

#include "chapter/stp.typ"

#include "chapter/vtp.typ"

#include "chapter/etherchannel.typ"

#include "chapter/portsecurity.typ"

#include "chapter/dhcp.typ"

#include "chapter/nat.typ"

#include "chapter/hsrp.typ"

#include "chapter/rip.typ"
#colbreak(weak: true)
#include "chapter/ospf.typ"

#include "chapter/auth.typ"

#include "chapter/bgp.typ"
#colbreak(weak: true)
#include "chapter/advbgp.typ"
#colbreak(weak: true)
#include "chapter/acl.typ"

#include "chapter/vpn.typ"

#include "chapter/zbf.typ"

#include "chapter/vrf.typ"

#include "chapter/linux.typ"

#include "chapter/net-restconf.typ"
#colbreak(weak: true)

#include "chapter/xml.typ"
#colbreak(weak: true)

#include "chapter/snmp.typ"
#colbreak(weak: false)

#include "chapter/syslog.typ"

#include "chapter/show.typ"
#colbreak(weak: false)

#place(
  top,
  float: true,
  figure(image("/chapter/nwt-happy.png")),
)

#place(
  top,
  float: true,
  text("Wir wünschen viel Erfolg bei der SRDP :)", size: 9.5pt),
)

#place(
  bottom,
  float: true,
  table(
    theader[Erstellt von],
    [Albin Gashi], [],
    [Bernd Reither], [],
    [Viktor Kreuzer], [],
    [Mehmet Balikci], [],
    [Julian Burger], [],
    [Gabriel Vogler], [],
    [David Koch], [],
    [Filip Ilic], [],
    [Magdalena Feldhofer], []
  ),
)
