[**HOME**](Home) » [**Filters**](Filters) » RTSP Server
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# rtspout  
  
Description: RTSP Server  
  
The RTSP server partially implements RTSP 1.0, with support for OPTIONS, DESCRIBE, SETUP, PLAY, PAUSE and TEARDOWN.  
Multiple PLAY ranges are not supported, PLAY range end is not supported, PAUSE range is not supported.  
Only aggregated control is supported for PLAY and PAUSE, PAUSE/PLAY on single stream is not supported.  
The server only runs on TCP, and handles request in sequence (won't probe for commands until previous response was sent).  
The server supports both RTP over UDP delivery and RTP interleaved over RTSP delivery.  
  
The filter can work as a simple output filter by specifying the 'dst' option:  
EX: gpac -i source -o rtsp://myip/sessionname  
EX: gpac -i source dst=rtsp://myip/sessionname  
In this mode, only one session is possible. It is possible to loop the input source(s) by specifying the loop option.  
  
The filter can work as a regular RTSP server by specifying the mounts option to indicate paths of media file to be served:  
EX: gpac rtspout:mounts=mydir1,mydir2  
In server mode, it is possible to load any source supported by gpac by setting the option 'dynurl'.  
The expected syntax of the dynamic RTSP URLs is 'rtsp://servername/?URL1[&URLN]' or 'rtsp://servername/@URL1[@URLN]'   
Each URL can be absolute or local, in which case it is resolved against the mount point(s).  
Example
```
'gpac -i rtsp://localhost/?pipe://mynamepipe&myfile.mp4 [dst filters]'
```  
The server will resolve this URL in a new session containing streams from myfile.mp4 and streams from pipe mynamepipe.  
When setting the 'runfor' in server mode, the server will exit at the end of the last session being closed.  
  
In both modes, clients can setup multicast if the mcast option is 'on' or 'mirror'.  
In 'mirror' mode, any DESCRIBE command on a resource already delivered through a multicast session will use that multicast.  
Consequently, only DESCRIBE methods are processed for such sessions, other methods will return Unauthorized.  
  
The scheduling algorithm and RTP options are the same as the RTP output filter, see gpac -h rtpout  
  
  
Options (expert):  
__dst__ (string):                           location of destination file - see filter help . No default.  
__port__ (unsigned int):                    server port. Default 554.  
__firstport__ (unsigned int):               port for first stream in session. Default 6000.  
__mtu__ (unsigned int):                     size of RTP MTU in bytes. Default 1460.  
__ttl__ (unsigned int):                     time-to-live for muticast packets. A value of 0 uses client requested TTL, or 1. Default 0.  
__ifce__ (string):                          default network inteface to use. No default.  
__payt__ (unsigned int):                    payload type to use for dynamic configs.. Default 96. minmax: 96-127  
__mpeg4__ (boolean):                        send all streams using MPEG-4 generic payload format if posible. Default false.  
__delay__ (int):                            send delay for packet (negative means send earlier). Default 0.  
__tt__ (unsigned int):                      time tolerance in microseconds. Whenever schedule time minus realtime is below this value, the packet is sent right away. Default 1000.  
__runfor__ (int):                           run the session for the given time in ms. Negative value means run for ever (if loop) or source duration, 0 only outputs the sdp. Default -1.  
__tso__ (int):                              set timestamp offset in microsecs. Negative value means random initial timestamp. Default -1.  
__xps__ (boolean):                          force parameter set injection at each SAP. If not set, only inject if different from SDP ones. Default false.  
__latm__ (boolean):                         use latm for AAC payload format. Default false.  
__mounts__ (string list):                   list of directories to expose in server mode. No default.  
__block_size__ (unsigned int):              block size used to read TCP socket. Default 4096.  
__user_agent__ (string):                    user agent string, by default solved from GPAC preferences. Default $GPAC_UA.  
__close__ (boolean):                        close RTSP connection after each request, except when RTP over RTSP is used. Default true.  
__loop__ (boolean):                         loop all streams in session (not always possible depending on source type) - see filter help.. Default true.  
__dynurl__ (boolean):                       allow dynamic service assembly - see filter help.. Default false.  
__mcast__ (unsigned int):                   control multicast setup of a session.  
- off: clients are never allowed to create a multicast  
- on: clients can create multicast sessions  
- mirror: clients can create a multicast session. Any later request to the same URL will use that multicast session. Default off. Enum: off|on|mirror  
  
