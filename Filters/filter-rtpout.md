[**HOME**](Home) » [**Filters**](Filters) » RTP Streamer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rtpout  
  
Description: RTP Streamer  
  
The RTP streamer outputs an SDP on a file pid and streams RTP packets over UDP, starting from the indicated port.  
The RTP packets produced have a maximum payload set by the mtu option (IP packet will be mtu + 40 bytes of IP+UDP+RTP headers)  
.The real-time scheduling algorithm first initializes the clock by computing the smallest timestamp for all input pids and mapping this media time to the system clock  
It then determines the earliest packet to send next on each input pid, potentially adding delay if set in the filter options.  
It then compares the packet mapped timestamp TS to the system clock SC. When TS-SC is less than tt, the RTP packets for the source packet are sent  
.  
  

# Options    
  
__ip__ (string                               No default. ):    
	destination IP adress (NULL is 127.0.0.1)  
__port__ (unsigned int                       Default 7000. ):    
	port for first stream in session  
__loop__ (boolean                            Default true. ):    
	loop all streams in session (not always possible depending on source type)  
__mpeg4__ (boolean                           Default false. ):    
	send all streams using MPEG-4 generic payload format if posible  
__mtu__ (unsigned int                        Default 1460. ):    
	size of RTP MTU in bytes  
__ttl__ (unsigned int                        Default 2. ):    
	time-to-live for muticast packets  
__ifce__ (string                             No default. ):    
	default network inteface to use  
__payt__ (unsigned int                       Default 96.  minmax: 96-127.):    
	payload type to use for dynamic configs.  
__delay__ (int                               Default 0. ):    
	send delay for packet (negative means send earlier)  
__tt__ (unsigned int                         Default 1000. ):    
	time tolerance in microseconds. Whenever schedule time minus realtime is below this value, the packet is sent right away  
__runfor__ (int                              Default -1. ):    
	run for the given time in ms. Negative value means run for ever (if loop) or source duration, 0 only outputs the sdp  
__tso__ (int                                 Default -1. ):    
	set timestamp offset in microsecs. Negative value means random initial timestamp  
__xps__ (boolean                             Default false. ):    
	force parameter set injection at each SAP. If not set, only inject if different from SDP ones  
__latm__ (boolean                            Default false. ):    
	use latm for AAC payload format  
  
