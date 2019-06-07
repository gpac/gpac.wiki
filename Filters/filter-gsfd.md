[**HOME**](Home) » [**Filters**](Filters) » GPAC Super/Simple/Serialized/Stream/State Format demultiplexer
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# gsfd  
  
Description: GPAC Super/Simple/Serialized/Stream/State Format demultiplexer  
  
This filter deserializes the stream states (config/reconfig/info update/remove/eos) and packets of input PIDs.  
This allows either reading a session saved to file, or receiving the state/data of streams from another instance of GPAC  
using either pipes or sockets  
  
The stream format can be encrypted in AES 128 CBC mode, in which case the demux filters must be given a 128 bit key.  
  
Options (expert):  
__key__ (data):                             key for decrypting packets. No default.  
__magic__ (string):                         magic string to check in setup packet. No default.  
__mq__ (unsigned int):                      set max packet queue length for loss detection. 0 will flush incomplete packet when a new one starts. Default 4.  
__pad__ (unsigned int):                     byte value used to pad lost packets. Default 0. minmax: 0-255  
  
