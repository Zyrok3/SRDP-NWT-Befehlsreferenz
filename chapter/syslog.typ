#import "@preview/cram-snap:0.2.2": theader

= Syslog

#table(
  columns: 2,
  align: left,
  [*Level*], [*Beschreibung*],
  [0], [Emergency],
  [1], [Alert],
  [2], [Critical],
  [3], [Error],
  [4], [Warning],
  [5], [Notice],
  [6], [Informational],
  [7], [Debug],
)

#table(
  theader[Syslog Konfiguration],
  [`service timestamps log datetime msec`], [],
  [`logging on`], [],
  [`logging buffered [<GRÖSSE>] [<LVL>]`], [],
  [`logging trap <LVL>`], [],
  [`logging host <IP>`], [],
  [`logging host <IP> transport udp port <PORT>`], [],
  [`logging source-interface <INT>`], [],
  [`logging origin-id string <NAME>`], [],
  [`! oder: logging origin-id hostname`], [],
)

#table(
  theader[ACL-Logging],
  [`ip access-list extended <name>`], [],
  [`  deny ip any host <IP> log`], [],
)

#table(
  theader[Linux rsyslog Server (File: /etc/rsyslog.conf)],
  [```
    module(load="imudp")
    input(type="imudp" port="514")
    ```], [],
)
