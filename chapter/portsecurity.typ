#import "@preview/cram-snap:0.2.2": theader

= Port-Security

#table(
  theader[Port-Security (nur auf Access-Ports)],
  [`switchport mode access`], [],
  [`switchport port-security`], [],
  [`switchport port-security maximum <NUMBER>`], [],
  [`switchport port-security mac-address sticky`], [],
  [`switchport port-security violation protect|restrict|shutdown`], [],
  [`switchport port-security aging time <NUMBER>`], [],
)

#table(
  theader[err-disabled automatisch zurücksetzen],
  [`errdisable recovery cause psecure-violation`], [],
  [`errdisable recovery interval <SEK>`], [],
)
