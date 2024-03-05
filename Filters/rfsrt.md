
<br>
> [!WARNING]
> **GPAC's wiki has moved to [wiki.gpac.io](https://wiki.gpac.io/)**.
> 
> This github wiki will no longer be updated.
> 
> You can contribute to GPAC's documentation [here](https://github.com/gpac/wiki).
<br>


<!-- automatically generated - do not edit, patch gpac/applications/gpac/gpac.c -->

# SRT reframer  
  
Register name used to load filter: __rfsrt__  
This filter may be automatically loaded during graph resolution.  
  
This filter rewrites unframed SRT to TX3G / QT Timed Text (binary format)  
  
An unframed SRT packet consists in a single SRT cue as packet payload and packet timing contains the cue timing (start and duration).  
  

# Options    
  
<a id="fontname">__fontname__</a> (str): default font  
<a id="fontsize">__fontsize__</a> (uint, default: _18_): default font size  
  
