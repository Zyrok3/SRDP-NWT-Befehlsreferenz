#import "@preview/cram-snap:0.2.2": theader
#line(
  length: 100%,
  stroke: (paint: gray, thickness: 1pt, cap: "round", dash: "dashed"),
)

= Hot Standby Router Protocol (HSRP)

#table(
  theader[Router konfigurieren],
  [`standby version 2`], [],
  [`standby <NUMBER> ip <IP>`], [],
  [`standby <NUMBER> priority <NUMBER>`], [],
  [`standby <NUMBER> preempt`], [],
  [`standby <NUMBER> track <TRACK-NUMBER> decrement <NUMBER>`], [],
)

#table(
  theader[Tracking konfigurieren],
  [`ip sla <NUMBER>`], [],
  [`  icmp-echo <IP> source-interface <INT>`], [],
  [`track <TRACK-NUMBER> ip sla <NUMBER> reachability`], [],
)
