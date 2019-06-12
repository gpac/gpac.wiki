[**HOME**](Home) » [**Filters**](Filters) » GSF Demuxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# gsfd  
  
Description: GSF Demuxer  
  

# GPAC Super/Simple/Serialized/Stream/State Format demultiplexer  
  
This filter deserializes the stream states (config/reconfig/info update/remove/eos) and packets of input PIDs.  
This allows either reading a session saved to file, or receiving the state/data of streams from another instance of GPAC  
using either pipes or sockets  
  
The stream format can be encrypted in AES 128 CBC mode, in which case the demux filters must be given a 128 bit key.  
  

# Options    
  
__key__ (data                                No default. ):    
	key for decrypting packets  
__magic__ (string                            No default. ):    
	magic string to check in setup packet  
__mq__ (unsigned int                         Default 4. ):    
	set max packet queue length for loss detection. 0 will flush incomplete packet when a new one starts  
__pad__ (unsigned int                        Default 0.  minmax: 0-255.):    
	byte value used to pad lost packets  
  
