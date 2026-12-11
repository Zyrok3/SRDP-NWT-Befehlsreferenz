#import "@preview/cram-snap:0.2.2": theader

= Spanning Tree Protocol (STP)

#table(
  theader[STP-Mode setzen],
  [`spanning-tree mode rapid-pvst`], [],
)

#table(
  theader[Root / Priority (Vielfaches von 4096)],
  [`spanning-tree vlan <ID> root primary|secondary`], [],
  [`spanning-tree vlan <ID> priority <NUMBER>`], [],
)

#table(
  theader[STP-Security (nur Endgeräte-Ports)],
  [`spanning-tree portfast`], [],
  [`spanning-tree bpduguard enable`], [],
  [`spanning-tree portfast bpduguard default`], [],
)
