[**HOME**](Home) » [**Filters**](Filters) » GSF Muxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# gsfm  
  
Description: GSF Muxer  
  

# GPAC Super/Simple/Serialized/Stream/State Format multiplexer  
  
This filter serializes the stream states (config/reconfig/info update/remove/eos) and packets of input PIDs. This allows either saving to file a session, or forwarding the state/data of streams to another instance of GPAC using either pipes or sockets. Upstream events are not serialized.  
  
The default behaviour does not insert sequence numbers. When running over general protocols not ensuring packet order, this should be inserted.  
The serializer sends tune-in packets (global and per pid) at the requested carousel rate - if 0, no carousel. These packets are marked as redundant so that they can be discarded by output filters if needed  
  
The stream format can be encrypted in AES 128 CBC mode. For all packets, the packet header (header, size, frame size/block offset and optionnal seq num) are in the clear and the followings byte until the last byte of the last multiple of block size (16) fitting in the payload are encrypted.  
For data packets, each fragment is encrypted individually to avoid error propagation in case of losses.  
For other packets, the entire packet is encrypted before fragmentation (fragments cannot be processed individually).  
For header/tunein packets, the first 25 bytes after the header are in the clear (signature,version,IV and pattern).  
The IV is constant to avoid packet overhead, randomly generated if not set and sent in the initial stream header. Pattern mode can be used (cf CENC cbcs) to encrypt K block and leave N blocks in the clear  
  
The header/tunein packet may get quite big when all pid properties are kept. In order to help reduce its size, the minp option can be used: this will remove all built-in properties marked as dropable (cf property help) as well as all non built-in properties.  
The skp option may also be used to specify which property to drop:  
Example
```
skp="4CC1,Name2
```  
This will remove properties of type 4CC1 and properties (built-in or not) of name Name2  
  
  
  

# Options    
  
__sigsn__ (boolean                           Default false. ):    
	signal packet sequence number after header field and before size field. Sequence number is per PID, encoded on 16 bits. Header packet does not have a SN  
__sigdur__ (boolean                          Default true. ):    
	signal duration  
__sigbo__ (boolean                           Default false. ):    
	signal byte offset  
__sigdts__ (boolean                          Default true. ):    
	signal decoding timestamp  
__dbg__ (unsigned int                        Default no.  Enum: no|nodata|nopck.):    
	set debug mode  
- no: disable debug  
- nodata: force packet size to 0  
- nopck: skip packet  
  
__key__ (data                                No default. ):    
	encrypt packets using given key - see filter helps  
__IV__ (data                                 No default. ):    
	set IV for encryption - a constant IV is used to keep packet overhead small (cbcs-like)  
__pattern__ (fraction                        Default 1/0. ):    
	set nb crypt / nb_skip block pattern. default is all encrypted  
__mpck__ (unsigned int                       Default 0. ):    
	set max packet size. 0 means no fragmentation (each AU is sent in one packet)  
__magic__ (string                            No default. ):    
	magic string to append in setup packet  
__skp__ (string                              No default. ):    
	comma separated list of pid property names to skip - see filter help  
__minp__ (boolean                            Default false. ):    
	include only the minimum set of properties required for stream processing - see filter help  
__crate__ (number                            Default 0. ):    
	carousel period for tune-in info in seconds - see filter help  
  
