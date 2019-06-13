[**HOME**](Home) » [**Filters**](Filters) » Audio output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# aout  
  
Description: Audio output  
  
This filter outputs a single uncompressed audio PID to a soundcard.  
  

# Options    
  
__drv__ (string, no default):            audio driver name  
__bnum__ (unsigned int, default: _2_):   number of audio buffers - 0 for auto  
__bdur__ (unsigned int, default: _100_): total duration of all buffers in ms - 0 for auto. The longer the audio buffer is, the longer the audio latency will be (pause/resume). The quality of fast forward audio playback will also be degradated when using large audio buffers  
__threaded__ (boolean, default: _true_): force dedicated thread creation if sound card driver is not threaded  
__dur__ (fraction, default: _0_):        only play the specified duration  
__clock__ (boolean, default: _true_):    hint audio clock for this stream (reports system time and CTS), for other filters to use  
__speed__ (number, default: _1.0_):      set playback speed. If speed is negative and start is 0, start is set to -1  
__start__ (number, default: _0.0_):      set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__vol__ (unsigned int, default: _100_, minmax: 0-100, updatable): set default audio volume, as a percentage between 0 and 100  
__pan__ (unsigned int, default: _50_, minmax: 0-100, updatable): set stereo pan, as a percentage between 0 and 100, 50 being centered  
__buffer__ (unsigned int, default: _100_): set buffer in ms  
  
