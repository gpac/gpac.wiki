[**HOME**](Home) » [**Filters**](Filters) » FFMPEG AV Capture
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# ffavin  
  
Description: FFMPEG AV Capture  
  
Typical classes ar 'dshow' on windows, 'avfoundation' on OSX, 'video4linux2' or 'x11grab' on linux  
  
Typical device name can be the webcam name:  
'FaceTime HD Camera' on OSX, device name on windows, '/dev/video0' on linux  
'screen-capture-recorder', see http://screencapturer.sf.net/ on windows  
'Capture screen 0' on OSX (0=first screen), or 'screenN' for short  
X display name (eg ':0.0') on linux  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more detailed info on capture devices options  
  
Options (expert):  
__src__ (string):                           url of device, video:// audio:// or av://. No default.  
__fmt__ (string):                           name of device class - see filter help. If not set, defaults to first device class. No default.  
__dev__ (string):                           name of device or index of device - see filter help. Default 0.  
__copy__ (unsigned int):                    set copy mode of raw frames  
- N: frames are only forwarded (shared memory, no copy)  
- A: audio frames are copied, video frames are forwarded  
- V: video frames are copied, audio frames are forwarded  
- AV: all frames are copied. Default A. Enum: N|A|V|AV  
__sclock__ (boolean):                       use system clock (us) instead of device timestamp (for buggy devices). Default false.  
__probes__ (unsigned int):                  probe a given number of video frames before emitting - this usually helps with bad timing of the first frames. Default 10. minmax: 0-100  
__*__ (string):                             any possible args defined for AVInputFormat and AVFormatContext. See `gpac -hx ffavin` and `gpac -hx ffavin:*`. No default. Meta  
  
