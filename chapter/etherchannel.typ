#import "@preview/cram-snap:0.2.2": theader

= Etherchannel

#table(
  theader[Channel-Group konfigurieren],
  [`interface range <INT>-<NR>`], [],
  [`  channel-group <NUMBER> mode <MODE>`], [],
  [`! LACP: active/passive | PAgP: desirable/auto | on`], [],
  [`interface port-channel <NUMBER>`], [],
  [`  switchport mode trunk`], [],
)
