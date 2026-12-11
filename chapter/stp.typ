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
  [`spanning-tree guard root`], [],
  [`! root guard: Port Richtung Access-Switch, dort darf keine Root sein`], [],
)

#table(
  theader[Multiple Spanning Tree (MST)],
  [`spanning-tree mode mst`], [],
  [`spanning-tree mst configuration`], [],
  [`  name <NAME>`], [],
  [`  revision <NUMBER>`], [],
  [`  instance <ID> vlan <LISTE>`], [],
  [`spanning-tree mst <ID> root primary|secondary`], [],
  [`spanning-tree mst <ID> priority <NUMBER>`], [],
  [`! name, revision, instances auf allen Switches gleich`], [],
)
