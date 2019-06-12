[**HOME**](Home) » [**Filters**](Filters) » Audio/Video rewinder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rewind  
  
Description: Audio/Video rewinder  
  
This filter reverses audio and video frames in negative playback spped.  
The filter is in passthrough if speed is positive. Otherwise, it reverts decoded GOPs for video, or revert samples in decoded frame for audio (not really nice for most codecs).  
  

# Options    
  
__rbuffer__ (unsigned int                    Default 100. ):    
	size of video rewind buffer in frames. If more frames than this, flush is performed  
  
