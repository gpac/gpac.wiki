[**HOME**](Home) » [**Filters**](Filters) » UDP/TCP output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# sockout  
  
Description: UDP/TCP output  
  
This filter handles generic output sockets (mono-directionnal) in blocking mode only.  
The filter can work in server mode, waiting for source connections, or or in client mode, directly connecting.  
In server mode, the filter can be instructed to keep running at the end of the stream  
In server mode, the default behaviour is to keep input packets when no more clients are connected; this can be adjusted though the kp option, however there is no realtime regulation of how fast packets are droped.  
If your sources are not real time, consider adding a real-time scheduler in the chain (cf reframer filter), or set the send rate option  
  
UDP sockets are used for destinations URLs formatted as udp://NAME  
TCP sockets are used for destinations URLs formatted as tcp://NAME  
UDP unix domain sockets are used for destinations URLs formatted as udpu://NAME  
TCP unix domain sockets are used for destinations URLs formatted as tcpu://NAME  
  
The socket output can be configured to drop or revert packet order for test purposes.  
For both mode, a window size in packets is specified as the drop/revert fraction denominator, and the index of the packet to drop/revert is given as the numerator  
If the numerator is 0, a packet is randomly chosen in that window  
Example
```
:pckd=4/10
```  
This drops every 4th packet of each 10 packet window  
Example
```
:pckr=0/100
```  
This reverts the send order of one random packet in each 100 packet window  
  
  
  

# Options    
  
__dst__ (string                              No default. ):    
	location of destination file  
__sockbuf__ (unsigned int                    Default 65536. ):    
	block size used to read file  
__port__ (unsigned int                       Default 1234. ):    
	default port if not specified  
__ifce__ (string                             No default. ):    
	default multicast interface  
__ext__ (string                              No default. ):    
	file extension of pipe data - see filter help  
__mime__ (string                             No default. ):    
	mime type of pipe data - see filter help  
__listen__ (boolean                          Default false. ):    
	indicate the output socket works in server mode  
__maxc__ (unsigned int                       Default +I. ):    
	max number of concurrent connections  
__ka__ (boolean                              Default false. ):    
	keep socket alive if no more connections  
__kp__ (boolean                              Default true. ):    
	keep packets in queue if no more clients  
__start__ (number                            Default 0.0. ):    
	set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__speed__ (number                            Default 1.0. ):    
	set playback speed. If speed is negative and start is 0, start is set to -1  
__rate__ (unsigned int                       Default 0. ):    
	set send rate in bps, disabled by default (as fast as possible)  
__pckr__ (fraction                           Default 0/0. ):    
	reverse packet every N - see filter help  
__pckd__ (fraction                           Default 0/0. ):    
	drop packet every N - see filter help  
  
