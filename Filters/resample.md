[**HOME**](Home) » [**Filters**](Filters) » Audio resampler
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Audio resampler  
  
Register name used to load filter: __resample__  
This filter may be automatically loaded during graph resolution.  
Filters of this class can connect to each-other.  
  
This filter resamples raw audio to a target sample rate, number of channels or audio format.  
  

# Options    
  
<a id="och">__och__</a> (uint, default: _0_): desired number of output audio channels - 0 for auto  
<a id="osr">__osr__</a> (uint, default: _0_): desired sample rate of output audio - 0 for auto  
<a id="ofmt">__ofmt__</a> (afmt, default: _none_): desired format of output audio - none for auto  
  
