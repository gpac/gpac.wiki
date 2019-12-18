[**HOME**](Home) » [**Filters**](Filters) » RTSP Server
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# RTSP Server  
  
Register name used to load filter: __rtspout__  
  
The RTSP server partially implements RTSP 1.0, with support for OPTIONS, DESCRIBE, SETUP, PLAY, PAUSE and TEARDOWN.  
Multiple PLAY ranges are not supported, PLAY range end is not supported, PAUSE range is not supported.  
Only aggregated control is supported for PLAY and PAUSE, PAUSE/PLAY on single stream is not supported.  
The server only runs on TCP, and handles request in sequence (will not probe for commands until previous response was sent).  
The server supports both RTP over UDP delivery and RTP interleaved over RTSP delivery.  
  
The filter can work as a simple output filter by specifying the [dst](#dst) option:  
Example
```
gpac -i source -o rtsp://myip/sessionname
```  
Example
```
gpac -i source dst=rtsp://myip/sessionname
```  
In this mode, only one session is possible. It is possible to [loop](#loop) the input source(s).  
  
The filter can work as a regular RTSP server by specifying the [mounts](#mounts) option to indicate paths of media file to be served:  
Example
```
gpac rtspout:mounts=mydir1,mydir2
```  
In server mode, it is possible to load any source supported by gpac by setting the option [dynurl](#dynurl).  
The expected syntax of the dynamic RTSP URLs is `rtsp://servername/?URL1[&URLN]` or `rtsp://servername/@URL1[@URLN]`   
Each URL can be absolute or local, in which case it is resolved against the mount point(s).  
Example
```
gpac -i rtsp://localhost/?pipe://mynamepipe&myfile.mp4 [dst filters]
```  
The server will resolve this URL in a new session containing streams from myfile.mp4 and streams from pipe mynamepipe.  
When setting [runfor](#runfor) in server mode, the server will exit at the end of the last session being closed.  
  
In both modes, clients can setup multicast if the [mcast](#mcast) option is `on` or `mirror`.  
When [mcast](#mcast) is set to `mirror` mode, any DESCRIBE command on a resource already delivered through a multicast session will use that multicast.  
Consequently, only DESCRIBE methods are processed for such sessions, other methods will return Unauthorized.  
  
The scheduling algorithm and RTP options are the same as the RTP output filter, see [gpac -h rtpout](rtpout)  
  
  

# Options    
  
<a id="dst">__dst__</a> (string):        location of destination file - see filter help   
<a id="port">__port__</a> (unsigned int, default: _554_): server port  
<a id="firstport">__firstport__</a> (unsigned int, default: _6000_): port for first stream in session  
<a id="mtu">__mtu__</a> (unsigned int, default: _1460_): size of RTP MTU in bytes  
<a id="ttl">__ttl__</a> (unsigned int, default: _0_): time-to-live for muticast packets. A value of 0 uses client requested TTL, or 1  
<a id="ifce">__ifce__</a> (string):      default network inteface to use  
<a id="payt">__payt__</a> (unsigned int, default: _96_, minmax: 96-127): payload type to use for dynamic configs.  
<a id="mpeg4">__mpeg4__</a> (boolean, default: _false_): send all streams using MPEG-4 generic payload format if posible  
<a id="delay">__delay__</a> (int, default: _0_): send delay for packet (negative means send earlier)  
<a id="tt">__tt__</a> (unsigned int, default: _1000_): time tolerance in microseconds. Whenever schedule time minus realtime is below this value, the packet is sent right away  
<a id="runfor">__runfor__</a> (int, default: _-1_): run the session for the given time in ms. Negative value means run for ever (if loop) or source duration, 0 only outputs the sdp  
<a id="tso">__tso__</a> (int, default: _-1_): set timestamp offset in microsecs. Negative value means random initial timestamp  
<a id="xps">__xps__</a> (boolean, default: _false_): force parameter set injection at each SAP. If not set, only inject if different from SDP ones  
<a id="latm">__latm__</a> (boolean, default: _false_): use latm for AAC payload format  
<a id="mounts">__mounts__</a> (string list): list of directories to expose in server mode  
<a id="block_size">__block_size__</a> (unsigned int, default: _10000_): block size used to read TCP socket  
<a id="maxc">__maxc__</a> (unsigned int, default: _100_): maximum number of connections  
<a id="user_agent">__user_agent__</a> (string, default: _$GUA_): user agent string, by default solved from GPAC preferences  
<a id="close">__close__</a> (boolean, default: _true_): close RTSP connection after each request, except when RTP over RTSP is used  
<a id="loop">__loop__</a> (boolean, default: _true_): loop all streams in session (not always possible depending on source type) - see filter help.  
<a id="dynurl">__dynurl__</a> (boolean, default: _false_): allow dynamic service assembly - see filter help.  
<a id="mcast">__mcast__</a> (enum, default: _off_): control multicast setup of a session.  
* off: clients are never allowed to create a multicast  
* on: clients can create multicast sessions  
* mirror: clients can create a multicast session. Any later request to the same URL will use that multicast session  
  
  
