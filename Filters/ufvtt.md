
<br>
> [!WARNING]
> **GPAC's wiki has moved to [wiki.gpac.io](https://wiki.gpac.io/)**.
> 
> This github wiki will no longer be updated.
> 
> You can contribute to GPAC's documentation [here](https://github.com/gpac/wiki).
<br>


<!-- automatically generated - do not edit, patch gpac/applications/gpac/gpac.c -->

# WebVTT unframer  
  
Register name used to load filter: __ufvtt__  
This filter may be automatically loaded during graph resolution.  
  
This filter converts a single ISOBMFF WebVTT stream to its unframed format.  
  

# Options    
  
<a id="exporter">__exporter__</a> (bool, default: _false_): compatibility with old exporter, displays export results  
<a id="merge_cues">__merge_cues__</a> (bool, default: _true_): merge VTT cues (undo ISOBMFF cue split)  
  
