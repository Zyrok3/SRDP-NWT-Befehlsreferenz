#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Linux

== Networking

#table(
  theader[Auflisten der IP-Adressen],
  [`ip addr [show <interface>]`],
)

#table(
  theader[Auflisten des Routing-Tables],
  [`ip r`],
)

== Linux Netplan

Die Netplan Konfiguration befindet sich unter `/etc/netplan` in einem `.yaml` File.

#table(
  theader[Anwenden einer Netplan Konfiguration],
  [`netplan apply`],
)

#table(
  theader[Netplan Konfiguration mit den wichtigsten Parametern],
  [```yaml
      network:
      version: 2
      ethernets:
        <interfacename>:
          dhcp4: false
    # falls DHCP an ist -> hier aufhören
          addresses:
            - <Adresse>/<Subnet>
          nameservers:
            addresses:
              - <DNS Server>
          routes:
            - to: default # Gateway
              via: 192.168.1.1
    ```],
)
