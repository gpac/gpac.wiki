
<br>
> [!WARNING]
> **GPAC's wiki has moved to [wiki.gpac.io](https://wiki.gpac.io/)**.
> 
> This github wiki will no longer be updated.
> 
> You can contribute to GPAC's documentation [here](https://github.com/gpac/wiki).
<br>


<!-- automatically generated - do not edit, patch gpac/applications/gpac/gpac.c -->

# ADTS writer  
  
Register name used to load filter: __ufadts__  
This filter may be automatically loaded during graph resolution.  
  
This filter converts AAC streams into ADTS encapsulated data.  
  

# Options    
  
<a id="mpeg2">__mpeg2__</a> (enum, default: _auto_): signal as MPEG2 AAC  
* auto: selects based on AAC profile  
* no: always signals as MPEG-4 AAC  
* yes: always signals as MPEG-2 AAC  
  
  
