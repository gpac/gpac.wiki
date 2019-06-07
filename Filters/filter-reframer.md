[**HOME**](Home) » [**Filters**](Filters) » Passthrough filter ensuring reframing, and optionnally decoding, of inputs
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# reframer  
  
Description: Passthrough filter ensuring reframing, and optionnally decoding, of inputs  
  
This filter forces input pids to be properly framed (1 packet = 1 Access Unit). It is mostly used for file to file operations.  
The filter can be used to filter out packets based on SAP types, for example to extract only the key frames (SAP 1,2,3) of a video  
The filter can be used to add real-time regulation of input packets. For example to simulate a live DASH:  
Example
```
"src=m.mp4 reframer:rt=on dst=live.mpd:dynamic"
```  
  
  
Options (expert):  
__exporter__ (boolean):                     compatibility with old exporter, displays export results. Default false.  
__rt__ (unsigned int):                      real-time regulation mode of input  
- off: disables real-time regulation  
- on: enables real-time regulation, one clock per pid  
- sync: enables real-time regulation one clock for all pids. Default off. Enum: off|on|sync  
__saps__ (uint list):                       drop non-SAP packets, off by default. The string contains the list (whitespace or comma-separated) of SAP types (0,1,2,3,4) to forward. Note that forwarding only sap 0 will break the decoding. No default. Enum: 0|1|2|3|4  
__refs__ (boolean):                         forward only frames used as reference frames, if indicated in the input stream. Default false.  
__speed__ (number):                         speed for real-time regulation mode - only positive value. Default 1.0.  
__raw__ (boolean):                          force input streams to be in raw format (i.e. forces decoding of input). Default false.  
  
