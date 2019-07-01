[**HOME**](Home) » [**Filters**](Filters) » Media Reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Media Reframer  
  
Register name used to load filter: __reframer__  
  
Passthrough filter ensuring reframing, and optionnally decoding, of inputs  
This filter forces input pids to be properly framed (1 packet = 1 Access Unit). It is mostly used for file to file operations.  
The filter can be used to filter out packets based on SAP types, for example to extract only the key frame (SAP 1,2,3) of a video.  
The filter can be used to only keep specific [frames](#frames) of the source.  
The filter can be used to force input media to be decoded.  
The filter can be used to add real-time regulation of input packets. For example to simulate a live DASH:  
Example
```
"src=m.mp4 reframer:rt=on dst=live.mpd:dynamic"
```  
  
  

# Options    
  
<a id="exporter">__exporter__</a> (boolean, default: _false_): compatibility with old exporter, displays export results  
<a id="rt">__rt__</a> (enum, default: _off_): real-time regulation mode of input  
* off: disables real-time regulation  
* on: enables real-time regulation, one clock per pid  
* sync: enables real-time regulation one clock for all pids  
  
<a id="saps">__saps__</a> (uint list, no default, minmax: 0|1|2|3|4): drop non-SAP packets, off by default. The list gives the SAP types (0,1,2,3,4) to forward. Note that forwarding only sap 0 will break the decoding  
  
<a id="refs">__refs__</a> (boolean, default: _false_): forward only frames used as reference frames, if indicated in the input stream  
<a id="speed">__speed__</a> (number, default: _1.0_): speed for real-time regulation mode - only positive value  
<a id="raw">__raw__</a> (boolean, default: _false_): force input streams to be in raw format (i.e. forces decoding of input)  
<a id="frames">__frames__</a> (uint list, no default, minmax: 0|1|2|3|4): drop all except listed frames (first being 1), off by default  
  
  
