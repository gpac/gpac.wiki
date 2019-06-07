[**HOME**](Home) » [**Filters**](Filters) » RTP Streamer
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# rtpout  
  
Description: RTP Streamer  
  
The RTP streamer outputs an SDP on a file pid and streams RTP packets over UDP, starting from the indicated port.  
The RTP packets produced have a maximum payload set by the mtu option (IP packet will be mtu + 40 bytes of IP+UDP+RTP headers)  
.The real-time scheduling algorithm first initializes the clock by computing the smallest timestamp for all input pids and mapping this media time to the system clock  
It then determines the earliest packet to send next on each input pid, potentially adding delay if set in the filter options.  
It then compares the packet mapped timestamp TS to the system clock SC. When TS-SC is less than tt, the RTP packets for the source packet are sent  
.  
  
Options (expert):  
__ip__ (string):                            destination IP adress (NULL is 127.0.0.1). No default.  
__port__ (unsigned int):                    port for first stream in session. Default 7000.  
__loop__ (boolean):                         loop all streams in session (not always possible depending on source type). Default true.  
__mpeg4__ (boolean):                        send all streams using MPEG-4 generic payload format if posible. Default false.  
__mtu__ (unsigned int):                     size of RTP MTU in bytes. Default 1460.  
__ttl__ (unsigned int):                     time-to-live for muticast packets. Default 2.  
__ifce__ (string):                          default network inteface to use. No default.  
__payt__ (unsigned int):                    payload type to use for dynamic configs.. Default 96. minmax: 96-127  
__delay__ (int):                            send delay for packet (negative means send earlier). Default 0.  
__tt__ (unsigned int):                      time tolerance in microseconds. Whenever schedule time minus realtime is below this value, the packet is sent right away. Default 1000.  
__runfor__ (int):                           run for the given time in ms. Negative value means run for ever (if loop) or source duration, 0 only outputs the sdp. Default -1.  
__tso__ (int):                              set timestamp offset in microsecs. Negative value means random initial timestamp. Default -1.  
__xps__ (boolean):                          force parameter set injection at each SAP. If not set, only inject if different from SDP ones. Default false.  
__latm__ (boolean):                         use latm for AAC payload format. Default false.  
  
