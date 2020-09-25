[**HOME**](Home) » [**Filters**](Filters) » AV Counter Generator
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# AV Counter Generator  
  
Register name used to load filter: __avgen__  
This is a JavaScript filter, not checked during graph resolution and needs explicit loading.  
Author: GPAC Team  
  
This filter generates AV streams representing a counter. Streams can be enabled or disabled using [type](#type).  
  
First video frame is adjusted such that a full circle happens at each exact second according to the system UTC clock.  
By default, video UTC and date are computed at each frame generation from current clock and not from frame number.  
This will result in broken timing when playing at speeds other than 1.0.  
This can be changed using [lock](#lock).  
  
Audio beep is generated every second, with octave (2xfreq) of even beep used every 10 seconds.  
When video is generated, beep is synchronized to video at each exact second.  
  
Video packets always have a `SenderNTP` property injected.  
If video is not used, audio packets always have a `SenderNTP` property injected.  
  
  

# Options    
  
<a id="type">__type__</a> (enum, default: _av_): output selection  
* a: audio only  
* v: video only  
* av: audio and video  
  
<a id="freq">__freq__</a> (uint, default: _440_): frequency of beep  
<a id="freq2">__freq2__</a> (uint, default: _659_): frequency of odd beep  
<a id="sr">__sr__</a> (uint, default: _44100_): output samplerate  
<a id="flen">__flen__</a> (uint, default: _1024_): output frame length in samples  
<a id="ch">__ch__</a> (uint, default: _1_): number of channels  
<a id="alter">__alter__</a> (bool, default: _false_): beep alternatively on each channel  
<a id="blen">__blen__</a> (uint, default: _50_): length of beep in milliseconds  
<a id="fps">__fps__</a> (frac, default: _25_): video frame rate  
<a id="w">__w__</a> (uint, default: _1280_): video width  
<a id="h">__h__</a> (uint, default: _720_): video height  
<a id="lock">__lock__</a> (bool, default: _false_): lock timing to video generation  
<a id="dyn">__dyn__</a> (bool, default: _true_): move bottom banner  
<a id="ntp">__ntp__</a> (bool, default: _true_): send NTP along with packets  
  
