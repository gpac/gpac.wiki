[**HOME**](Home) » [**Filters**](Filters) » Audio and video rewinder
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# rewind  
  
Description: Audio and video rewinder  
  
The filter is in passthrough if speed is positive. Otherwise, it reverts decoded GOPs for video, or revert samples in decoded frame for audio.  
  
Options (expert):  
__rbuffer__ (unsigned int):                 size of video rewind buffer in frames. If more frames than this, flush is performed. Default 100.  
  
