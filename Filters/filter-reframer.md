[**HOME**](Home) » [**Filters**](Filters) » Media Reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# reframer  
  
Description: Media Reframer  
  
Passthrough filter ensuring reframing, and optionnally decoding, of inputs  
This filter forces input pids to be properly framed (1 packet = 1 Access Unit). It is mostly used for file to file operations.  
The filter can be used to filter out packets based on SAP types, for example to extract only the key frames (SAP 1,2,3) of a video  
The filter can be used to add real-time regulation of input packets. For example to simulate a live DASH:  
Example
```
"src=m.mp4 reframer:rt=on dst=live.mpd:dynamic"
```  
  
  

# Options    
  
__exporter__ (boolean                        Default false. ):    
	compatibility with old exporter, displays export results  
__rt__ (unsigned int                         Default off.  Enum: off|on|sync.):    
	real-time regulation mode of input  
- off: disables real-time regulation  
- on: enables real-time regulation, one clock per pid  
- sync: enables real-time regulation one clock for all pids  
  
__saps__ (uint list                          No default.  Enum: 0|1|2|3|4.):    
	drop non-SAP packets, off by default. The string contains the list (whitespace or comma-separated) of SAP types (0,1,2,3,4) to forward. Note that forwarding only sap 0 will break the decoding  
  
__refs__ (boolean                            Default false. ):    
	forward only frames used as reference frames, if indicated in the input stream  
__speed__ (number                            Default 1.0. ):    
	speed for real-time regulation mode - only positive value  
__raw__ (boolean                             Default false. ):    
	force input streams to be in raw format (i.e. forces decoding of input)  
  
