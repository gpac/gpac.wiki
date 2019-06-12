[**HOME**](Home) » [**Filters**](Filters) » RTP/RTSP/SDP input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rtpin  
  
Description: RTP/RTSP/SDP input  
  
This filter handles SDP file reading, rtp direct url and RTSP session and produces media PIDs and frames.  
  

# Options    
  
__src__ (string):                           location of source content (SDP, RTP or RTSP URL). No default.  
__firstport__ (unsigned int):               default first port number to use. 0 lets the filter decide. Default 0.  
__ifce__ (string):                          default interface IP to use for multicast. If NULL, the default system interface will be used. No default.  
__ttl__ (unsigned int):                     multicast TTL. Default 127. minmax: 0-127  
__reorder_len__ (unsigned int):             reorder length in packets. Default 1000.  
__reorder_delay__ (unsigned int):           max delay in RTP reorderer, packets will be dispatched after that. Default 50.  
__block_size__ (unsigned int):              buffer size fur RTP/UDP or RTSP when interleaved. Default 0x200000.  
__disable_rtcp__ (boolean):                 disable RTCP reporting. Default false.  
__nat_keepalive__ (unsigned int):           delay in ms of NAT keepalive, disabled by default (except for SatIP, set to 30s by default). Default 0.  
__force_mcast__ (string):                   force multicast on indicated IP in RTSP setup. No default.  
__use_client_ports__ (boolean):             force using client ports  (hack for some RTSP servers overriding client ports). Default false.  
__bandwidth__ (unsigned int):               set bandwidth param for RTSP requests. Default 0.  
__default_port__ (unsigned int):            set default RTSP port. Default 554. minmax: 0-65535  
__satip_port__ (unsigned int):              set default port for SATIP. Default 1400. minmax: 0-65535  
__interleave__ (boolean):                   set RTP over RTSP. Default false.  
__udp_timeout__ (unsigned int):             default timeout before considering UDP is down. Default 10000.  
__rtsp_timeout__ (unsigned int):            default timeout before considering RTSP is down. Default 3000.  
__rtcp_timeout__ (unsigned int):            default timeout for RTCP trafic in ms. After this timeout, playback will start unsync. If 0 always wait for RTCP. Default 5000.  
__autortsp__ (boolean):                     automatically reconfig RTSP interleaving if UDP timeout. Default true.  
__first_packet_drop__ (unsigned int):       set number of first RTP packet to drop - 0 if no drop. Default 0.  
__frequency_drop__ (unsigned int):          drop 1 out of N packet - 0 disable droping. Default 0.  
__user_agent__ (string):                    user agent string, by default solved from GPAC preferences. Default $GPAC_UA.  
__languages__ (string):                     user languages, by default solved from GPAC preferences. Default $GPAC_LANG.  
__stats__ (unsigned int):                   update statistics to the user every given MS, 0 disables reporting. Default 500.  
__max_sleep__ (int):                        set max sleep in milliseconds. A negative value -N means to always sleep for N ms, a positive value N means to sleep at most N ms but will sleep less if frame duration is shorter. Default 1000.  
__rtcpsync__ (boolean):                     use RTCP to adjust synchronization. Default true.  
  
