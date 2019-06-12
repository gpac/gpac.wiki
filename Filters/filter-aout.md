[**HOME**](Home) » [**Filters**](Filters) » Audio output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# aout  
  
Description: Audio output  
  
This filter outputs a single uncompressed audio PID to a soundcard.  
  

# Options    
  
__drv__ (string):                           audio driver name. No default.  
__bnum__ (unsigned int):                    number of audio buffers - 0 for auto. Default 2.  
__bdur__ (unsigned int):                    total duration of all buffers in ms - 0 for auto. The longer the audio buffer is, the longer the audio latency will be (pause/resume). The quality of fast forward audio playback will also be degradated when using large audio buffers. Default 100.  
__threaded__ (boolean):                     force dedicated thread creation if sound card driver is not threaded. Default true.  
__dur__ (fraction):                         only play the specified duration. Default 0.  
__clock__ (boolean):                        hint audio clock for this stream (reports system time and CTS), for other filters to use. Default true.  
__speed__ (number):                         set playback speed. If speed is negative and start is 0, start is set to -1. Default 1.0.  
__start__ (number):                         set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur. Default 0.0.  
__vol__ (unsigned int):                     set default audio volume, as a percentage between 0 and 100. Default 100. minmax: 0-100 Updatable  
__pan__ (unsigned int):                     set stereo pan, as a percentage between 0 and 100, 50 being centered. Default 50. minmax: 0-100 Updatable  
__buffer__ (unsigned int):                  set buffer in ms. Default 100.  
  
