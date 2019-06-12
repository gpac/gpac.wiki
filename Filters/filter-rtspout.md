[**HOME**](Home) » [**Filters**](Filters) » RTSP Server
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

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
  
  

# Options    
  
__dst__ (string                              No default. ):    
	location of destination file - see filter help   
__port__ (unsigned int                       Default 554. ):    
	server port  
__firstport__ (unsigned int                  Default 6000. ):    
	port for first stream in session  
__mtu__ (unsigned int                        Default 1460. ):    
	size of RTP MTU in bytes  
__ttl__ (unsigned int                        Default 0. ):    
	time-to-live for muticast packets. A value of 0 uses client requested TTL, or 1  
__ifce__ (string                             No default. ):    
	default network inteface to use  
__payt__ (unsigned int                       Default 96.  minmax: 96-127.):    
	payload type to use for dynamic configs.  
__mpeg4__ (boolean                           Default false. ):    
	send all streams using MPEG-4 generic payload format if posible  
__delay__ (int                               Default 0. ):    
	send delay for packet (negative means send earlier)  
__tt__ (unsigned int                         Default 1000. ):    
	time tolerance in microseconds. Whenever schedule time minus realtime is below this value, the packet is sent right away  
__runfor__ (int                              Default -1. ):    
	run the session for the given time in ms. Negative value means run for ever (if loop) or source duration, 0 only outputs the sdp  
__tso__ (int                                 Default -1. ):    
	set timestamp offset in microsecs. Negative value means random initial timestamp  
__xps__ (boolean                             Default false. ):    
	force parameter set injection at each SAP. If not set, only inject if different from SDP ones  
__latm__ (boolean                            Default false. ):    
	use latm for AAC payload format  
__mounts__ (string list                      No default. ):    
	list of directories to expose in server mode  
__block_size__ (unsigned int                 Default 4096. ):    
	block size used to read TCP socket  
__user_agent__ (string                       Default $GPAC_UA. ):    
	user agent string, by default solved from GPAC preferences  
__close__ (boolean                           Default true. ):    
	close RTSP connection after each request, except when RTP over RTSP is used  
__loop__ (boolean                            Default true. ):    
	loop all streams in session (not always possible depending on source type) - see filter help.  
__dynurl__ (boolean                          Default false. ):    
	allow dynamic service assembly - see filter help.  
__mcast__ (unsigned int                      Default off.  Enum: off|on|mirror.):    
	control multicast setup of a session.  
- off: clients are never allowed to create a multicast  
- on: clients can create multicast sessions  
- mirror: clients can create a multicast session. Any later request to the same URL will use that multicast session  
  
  
