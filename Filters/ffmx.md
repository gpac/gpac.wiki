[**HOME**](Home) » [**Filters**](Filters) » FFMPEG muxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# FFMPEG muxer  
  
Register name used to load filter: __ffmx__  
  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more detailed info on muxer options  
  

# Options    
  
<a id="dst">__dst__</a> (string, no default): location of source content  
<a id="start">__start__</a> (number, default: _0.0_): set playback start offset. Negative value means percent of media dur with -1 <=> dur  
<a id="speed">__speed__</a> (number, default: _1.0_): set playback speed when vsync is on. If speed is negative and start is 0, start is set to -1  
<a id="interleave">__interleave__</a> (boolean, default: _true_): write frame in interleave mode  
<a id="nodisc">__nodisc__</a> (boolean, default: _false_): ignore stream configuration changes while muxing, may result in broken streams  
<a id="mime">__mime__</a> (string, no default): set mime type for graph resolution  
<a id="ffiles">__ffiles__</a> (boolean, default: _false_): force complete files to be created for each segment in DASH modes  
<a id="*">__*__</a> (string, no default, meta): any possible args defined for AVCodecContext and sub-classes. See `gpac -hx ffdec` and `gpac -hx ffdec:*`  
  
