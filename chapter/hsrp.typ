#import "@preview/cram-snap:0.2.2": theader

= Hot Standby Router Protocol (HSRP)

#table(
  theader[Router konfigurieren],
  [`standby version 2`], [],
  [`standby <NUMBER> ip <IP>`], [],
  [`standby <NUMBER> priority <NUMBER>`], [],
  [`standby <NUMBER> preempt`], [],
  [`standby <NUMBER> name <NAME>`], [],
  [`standby <NUMBER> timers <HELLO> <HOLD>`], [],
  [`standby <NUMBER> authentication md5 key-string <PW>`], [],
  [`standby <NUMBER> track <TRACK-NUMBER> decrement <NUMBER>`], [],
)

#table(
  theader[Tracking konfigurieren],
  [`ip sla <NUMBER>`], [],
  [`  icmp-echo <IP> source-interface <INT>`], [],
  [`  frequency 5`], [],
  [`ip sla schedule <NUMBER> life forever start-time now`], [],
  [`track <TRACK-NUMBER> ip sla <NUMBER> reachability`], [],
  [`track <TRACK-NUMBER> interface <INT> line-protocol`], [],
)
