[**HOME**](Home) » [**Filters**](Filters) » RTP/RTSP/SDP input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/gpac.c -->

# RTP/RTSP/SDP input +
 +
Register name used to load filter: __rtpin__ +
This filter may be automatically loaded during graph resolution. +
 +
This filter handles SDP/RTSP/RTP input reading. It supports: +
- SDP file reading +
- RTP direct url through `rtp://` protocol scheme +
- RTSP session processing through `rtsp://` and `satip://` protocol schemes +
  +
The filter produces either PIDs with media frames, or file PIDs with multiplexed data (e.g. MPEG-2 TS). +
 +

# Options   +
 +
<a id="src">__src__</a> (cstr): location of source content (SDP, RTP or RTSP URL) +
<a id="firstport">__firstport__</a> (uint, default: _0_): default first port number to use (0 lets the filter decide) +
<a id="ifce">__ifce__</a> (str): default interface IP to use for multicast. If NULL, the default system interface will be used +
<a id="ttl">__ttl__</a> (uint, default: _127_, minmax: 0-127): multicast TTL +
<a id="reorder_len">__reorder_len__</a> (uint, default: _1000_): reorder length in packets +
<a id="reorder_delay">__reorder_delay__</a> (uint, default: _50_): max delay in RTP re-orderer, packets will be dispatched after that +
<a id="block_size">__block_size__</a> (uint, default: _0x200000_): buffer size for RTP/UDP or RTSP when interleaved +
<a id="disable_rtcp">__disable_rtcp__</a> (bool, default: _false_): disable RTCP reporting +
<a id="nat_keepalive">__nat_keepalive__</a> (uint, default: _0_): delay in ms of NAT keepalive, disabled by default (except for SatIP, set to 30s by default) +
<a id="force_mcast">__force_mcast__</a> (str): force multicast on indicated IP in RTSP setup +
<a id="use_client_ports">__use_client_ports__</a> (bool, default: _false_): force using client ports (hack for some RTSP servers overriding client ports) +
<a id="bandwidth">__bandwidth__</a> (uint, default: _0_): set bandwidth param for RTSP requests +
<a id="default_port">__default_port__</a> (uint, default: _554_, minmax: 0-65535): set default RTSP port +
<a id="satip_port">__satip_port__</a> (uint, default: _1400_, minmax: 0-65535): set default port for SATIP +
<a id="interleave">__interleave__</a> (bool, default: _false_): set RTP over RTSP +
<a id="udp_timeout">__udp_timeout__</a> (uint, default: _10000_): default timeout before considering UDP is down +
<a id="rtsp_timeout">__rtsp_timeout__</a> (uint, default: _3000_): default timeout before considering RTSP is down +
<a id="rtcp_timeout">__rtcp_timeout__</a> (uint, default: _5000_): default timeout for RTCP traffic in ms. After this timeout, playback will start out of sync. If 0 always wait for RTCP +
<a id="autortsp">__autortsp__</a> (bool, default: _true_): automatically reconfig RTSP interleaving if UDP timeout +
<a id="first_packet_drop">__first_packet_drop__</a> (uint, default: _0_, updatable): set number of first RTP packet to drop (0 if no drop) +
<a id="frequency_drop">__frequency_drop__</a> (uint, default: _0_, updatable): drop 1 out of N packet (0 disable dropping) +
<a id="loss_rate">__loss_rate__</a> (sint, default: _-1_, updatable): loss rate to signal in RTCP, -1 means real loss rate, otherwise a per-thousand of packet lost +
<a id="user_agent">__user_agent__</a> (str, default: _$GUA_): user agent string, by default solved from GPAC preferences +
<a id="languages">__languages__</a> (str, default: _$GLANG_): user languages, by default solved from GPAC preferences +
<a id="stats">__stats__</a> (uint, default: _500_): update statistics to the user every given MS (0 disables reporting) +
<a id="max_sleep">__max_sleep__</a> (sint, default: _1000_): set max sleep in milliseconds: +
- a negative value `-N` means to always sleep for `N` ms +
- a positive value `N` means to sleep at most `N` ms but will sleep less if frame duration is shorter +
 +
<a id="rtcpsync">__rtcpsync__</a> (bool, default: _true_): use RTCP to adjust synchronization +
<a id="forceagg">__forceagg__</a> (bool, default: _false_): force RTSP control aggregation (patch for buggy servers) +
 +
