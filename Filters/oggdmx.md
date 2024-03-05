
<br>
> [!WARNING]
> **GPAC's wiki has moved to [wiki.gpac.io](https://wiki.gpac.io/)**.
> 
> This github wiki will no longer be updated.
> 
> You can contribute to GPAC's documentation [here](https://github.com/gpac/wiki).
<br>


<!-- automatically generated - do not edit, patch gpac/applications/gpac/gpac.c -->

# OGG demultiplexer  
  
Register name used to load filter: __oggdmx__  
This filter may be automatically loaded during graph resolution.  
  
This filter demultiplexes OGG files/data into a set of media PIDs and frames.  
  

# Options    
  
<a id="index">__index__</a> (dbl, default: _1.0_): indexing window length (not implemented), use 0 to disable stream probing for duration),   
<a id="expart">__expart__</a> (bool, default: _false_): expose pictures as a dedicated video PID  
  
