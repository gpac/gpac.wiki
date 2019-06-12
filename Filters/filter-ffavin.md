[**HOME**](Home) » [**Filters**](Filters) » FFMPEG AV Capture
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# ffavin  
  
Description: FFMPEG AV Capture  
  
Typical classes ar 'dshow' on windows, 'avfoundation' on OSX, 'video4linux2' or 'x11grab' on linux  
  
Typical device name can be the webcam name:  
'FaceTime HD Camera' on OSX, device name on windows, '/dev/video0' on linux  
'screen-capture-recorder', see http://screencapturer.sf.net/ on windows  
'Capture screen 0' on OSX (0=first screen), or 'screenN' for short  
X display name (eg ':0.0') on linux  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more detailed info on capture devices options  
  

# Options    
  
__src__ (string                              No default. ):    
	url of device, video:// audio:// or av://  
__fmt__ (string                              No default. ):    
	name of device class - see filter help. If not set, defaults to first device class  
__dev__ (string                              Default 0. ):    
	name of device or index of device - see filter help  
__copy__ (unsigned int                       Default A.  Enum: N|A|V|AV.):    
	set copy mode of raw frames  
- N: frames are only forwarded (shared memory, no copy)  
- A: audio frames are copied, video frames are forwarded  
- V: video frames are copied, audio frames are forwarded  
- AV: all frames are copied  
  
__sclock__ (boolean                          Default false. ):    
	use system clock (us) instead of device timestamp (for buggy devices)  
__probes__ (unsigned int                     Default 10.  minmax: 0-100.):    
	probe a given number of video frames before emitting - this usually helps with bad timing of the first frames  
__*__ (string                                No default.  Meta):    
	any possible args defined for AVInputFormat and AVFormatContext. See `gpac -hx ffavin` and `gpac -hx ffavin:*`  
  
