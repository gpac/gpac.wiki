[**HOME**](Home) » [**Filters**](Filters) » RTP Streamer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# RTP Streamer  
  
Register name used to load filter: __rtpout__  
  
The RTP streamer handles SDP/RTP output streaming.  

# SDP mode  
  
When the destination url is an SDP, the filter outputs an SDP on a file pid and streams RTP packets over UDP, starting from the indicated [port](#port).  

# Direct RTP mode  
  
When the destination url uses the protocol scheme `rtp://IP:PORT`, the filter does not output any SDP and streams a single input over RTP, using PORT indicated in the destination URL, or the first [port](#port) configured.  
In this mode, it is usually needed to specify the desired format using [ext](#ext) or [mime](#mime).  
Example
```
gpac -i src -o rtp://localhost:1234/:ext=ts
```  
This will indicate that the RTP streamer expects a MPEG-2 TS mux as an input.  

# RTP Packets  
  
The RTP packets produced have a maximum payload set by the [mtu](#mtu) option (IP packet will be MTU + 40 bytes of IP+UDP+RTP headers).  
The real-time scheduling algorithm works as follows:  
- first initialize the clock by:  
 - computing the smallest timestamp for all input pids  
 - mapping this media time to the system clock  
- determine the earliest packet to send next on each input pid, adding [delay](#delay) if any  
- finally compare the packet mapped timestamp _TS_ to the system clock _SC_. When _TS_ - _SC_ is less than [tt](#tt), the RTP packets for the source packet are sent  
  
  

# Options    
  
<a id="ip">__ip__</a> (string):          destination IP address (NULL is 127.0.0.1)  
<a id="port">__port__</a> (unsigned int, default: _7000_): port for first stream in session  
<a id="loop">__loop__</a> (boolean, default: _true_): loop all streams in session (not always possible depending on source type)  
<a id="mpeg4">__mpeg4__</a> (boolean, default: _false_): send all streams using MPEG-4 generic payload format if posible  
<a id="mtu">__mtu__</a> (unsigned int, default: _1460_): size of RTP MTU in bytes  
<a id="ttl">__ttl__</a> (unsigned int, default: _2_): time-to-live for muticast packets  
<a id="ifce">__ifce__</a> (string):      default network inteface to use  
<a id="payt">__payt__</a> (unsigned int, default: _96_, minmax: 96-127): payload type to use for dynamic configs.  
<a id="delay">__delay__</a> (int, default: _0_): send delay for packet (negative means send earlier)  
<a id="tt">__tt__</a> (unsigned int, default: _1000_): time tolerance in microseconds. Whenever schedule time minus realtime is below this value, the packet is sent right away  
<a id="runfor">__runfor__</a> (int, default: _-1_): run for the given time in ms. Negative value means run for ever (if loop) or source duration, 0 only outputs the sdp  
<a id="tso">__tso__</a> (int, default: _-1_): set timestamp offset in microsecs. Negative value means random initial timestamp  
<a id="xps">__xps__</a> (boolean, default: _false_): force parameter set injection at each SAP. If not set, only inject if different from SDP ones  
<a id="latm">__latm__</a> (boolean, default: _false_): use latm for AAC payload format  
<a id="dst">__dst__</a> (string):        URL for direct RTP mode - see filter help  
<a id="ext">__ext__</a> (string):        file extension for direct RTP mode - see filter help  
<a id="mime">__mime__</a> (string):      set mime type for direct RTP mode - see filter help  
  
