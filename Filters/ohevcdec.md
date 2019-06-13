[**HOME**](Home) » [**Filters**](Filters) » OpenHEVC decoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# OpenHEVC decoder  
  
Registry name used to load filter: __ohevcdec__  
  
This filter decodes HEVC and LHVC (HEVC scalable extensions) from one or more PIDs through the OpenHEVC library  
  

# Options    
  
<a id="threading">__threading__</a> (enum, default: _frame_): set threading mode  
* frameslice: parallel decoding of both frames and slices  
* frame: parallel decoding of frames  
* slice: parallel decoding of slices  
  
<a id="nb_threads">__nb_threads__</a> (unsigned int, default: _0_): set number of threads. If 0, uses number of cores minus one  
<a id="no_copy">__no_copy__</a> (boolean, default: _false_): directly dispatch internal decoded frame without copy  
<a id="pack_hfr">__pack_hfr__</a> (boolean, default: _false_): pack 4 consecutive frames in a single output  
<a id="seek_reset">__seek_reset__</a> (boolean, default: _false_): reset decoder when seeking  
<a id="force_stereo">__force_stereo__</a> (boolean, default: _false_): force stereo output for multiview (top-bottom only)  
<a id="reset_switch">__reset_switch__</a> (boolean, default: _false_): reset decoder at config change  
  
