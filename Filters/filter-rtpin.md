[**HOME**](Home) » [**Filters**](Filters) » RTP/RTSP/SDP input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rtpin  
  
Description: RTP/RTSP/SDP input  
  
This filter handles SDP file reading, rtp direct url and RTSP session and produces media PIDs and frames.  
  

# Options    
  
__src__ (string                             , no default): location of source content (SDP, RTP or RTSP URL)  
__firstport__ (unsigned int                 , default 0): default first port number to use. 0 lets the filter decide  
__ifce__ (string                            , no default): default interface IP to use for multicast. If NULL, the default system interface will be used  
__ttl__ (unsigned int                       , default 127, minmax: 0-127): multicast TTL  
__reorder_len__ (unsigned int               , default 1000): reorder length in packets  
__reorder_delay__ (unsigned int             , default 50): max delay in RTP reorderer, packets will be dispatched after that  
__block_size__ (unsigned int                , default 0x200000): buffer size fur RTP/UDP or RTSP when interleaved  
__disable_rtcp__ (boolean                   , default false): disable RTCP reporting  
__nat_keepalive__ (unsigned int             , default 0): delay in ms of NAT keepalive, disabled by default (except for SatIP, set to 30s by default)  
__force_mcast__ (string                     , no default): force multicast on indicated IP in RTSP setup  
__use_client_ports__ (boolean               , default false): force using client ports  (hack for some RTSP servers overriding client ports)  
__bandwidth__ (unsigned int                 , default 0): set bandwidth param for RTSP requests  
__default_port__ (unsigned int              , default 554, minmax: 0-65535): set default RTSP port  
__satip_port__ (unsigned int                , default 1400, minmax: 0-65535): set default port for SATIP  
__interleave__ (boolean                     , default false): set RTP over RTSP  
__udp_timeout__ (unsigned int               , default 10000): default timeout before considering UDP is down  
__rtsp_timeout__ (unsigned int              , default 3000): default timeout before considering RTSP is down  
__rtcp_timeout__ (unsigned int              , default 5000): default timeout for RTCP trafic in ms. After this timeout, playback will start unsync. If 0 always wait for RTCP  
__autortsp__ (boolean                       , default true): automatically reconfig RTSP interleaving if UDP timeout  
__first_packet_drop__ (unsigned int         , default 0): set number of first RTP packet to drop - 0 if no drop  
__frequency_drop__ (unsigned int            , default 0): drop 1 out of N packet - 0 disable droping  
__user_agent__ (string                      , default $GPAC_UA): user agent string, by default solved from GPAC preferences  
__languages__ (string                       , default $GPAC_LANG): user languages, by default solved from GPAC preferences  
__stats__ (unsigned int                     , default 500): update statistics to the user every given MS, 0 disables reporting  
__max_sleep__ (int                          , default 1000): set max sleep in milliseconds. A negative value -N means to always sleep for N ms, a positive value N means to sleep at most N ms but will sleep less if frame duration is shorter  
__rtcpsync__ (boolean                       , default true): use RTCP to adjust synchronization  
  
