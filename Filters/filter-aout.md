[**HOME**](Home) » [**Filters**](Filters) » Audio output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# aout  
  
Description: Audio output  
  
This filter outputs a single uncompressed audio PID to a soundcard.  
  

# Options    
  
__drv__ (string                              No default. ):    
	audio driver name  
__bnum__ (unsigned int                       Default 2. ):    
	number of audio buffers - 0 for auto  
__bdur__ (unsigned int                       Default 100. ):    
	total duration of all buffers in ms - 0 for auto. The longer the audio buffer is, the longer the audio latency will be (pause/resume). The quality of fast forward audio playback will also be degradated when using large audio buffers  
__threaded__ (boolean                        Default true. ):    
	force dedicated thread creation if sound card driver is not threaded  
__dur__ (fraction                            Default 0. ):    
	only play the specified duration  
__clock__ (boolean                           Default true. ):    
	hint audio clock for this stream (reports system time and CTS), for other filters to use  
__speed__ (number                            Default 1.0. ):    
	set playback speed. If speed is negative and start is 0, start is set to -1  
__start__ (number                            Default 0.0. ):    
	set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__vol__ (unsigned int                        Default 100.  minmax: 0-100. Updatable):    
	set default audio volume, as a percentage between 0 and 100  
__pan__ (unsigned int                        Default 50.  minmax: 0-100. Updatable):    
	set stereo pan, as a percentage between 0 and 100, 50 being centered  
__buffer__ (unsigned int                     Default 100. ):    
	set buffer in ms  
  
