[**HOME**](Home) » [**Filters**](Filters) » Media Reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Media Reframer  
  
Register name used to load filter: __reframer__  
This filter is not checked during graph resolution and needs explicit loading.  
  
Passthrough filter ensuring reframing, and optionally decoding, of inputs.  
This filter forces input pids to be properly framed (1 packet = 1 Access Unit). It is mostly used for file to file operations.  

# SAP Extraction  
  
The filter can remove packets based on their SAP types using [saps](#saps) option.  
This can be useful to extract only the key frame (SAP 1,2,3) of a video to create a trick mode version.  

# Frame Extraction  
  
This filter can keep only specific of the source using [frames](#frames) option.  
This can be useful to extract only specific key frame of a video to create a HEIF collection.  

# Frame Decoding  
  
This filter can force input media streams to be decoded using the [raw](#raw) option.  

# Real-time Regulation  
  
The filter can be perform real-time regulation of input packets, based on their timescale and timestamps.  
For example to simulate a live DASH:  
Example
```
gpac src=m.mp4 reframer:rt=on @ dst=live.mpd:dynamic
```  
  
  

# Options    
  
<a id="exporter">__exporter__</a> (bool, default: _false_): compatibility with old exporter, displays export results  
<a id="rt">__rt__</a> (enum, default: _off_): real-time regulation mode of input  
* off: disables real-time regulation  
* on: enables real-time regulation, one clock per pid  
* sync: enables real-time regulation one clock for all pids  
  
<a id="saps">__saps__</a> (uintl, minmax: 0|1|2|3|4): drop non-SAP packets, off by default. The list gives the SAP types (0,1,2,3,4) to forward. Note that forwarding only sap 0 will break the decoding  
  
<a id="refs">__refs__</a> (bool, default: _false_): forward only frames used as reference frames, if indicated in the input stream  
<a id="speed">__speed__</a> (dbl, default: _1.0_): speed for real-time regulation mode - only positive value  
<a id="raw">__raw__</a> (bool, default: _false_): force input streams to be in raw format (i.e. forces decoding of input)  
<a id="frames">__frames__</a> (uintl): drop all except listed frames (first being 1), off by default  
<a id="snapdur">__snapdur__</a> (uint, default: _0_): specify duration between two forward, 0 forward all frames otherwise frames in the middle of this interval are dropped  
  
