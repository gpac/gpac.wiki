[**HOME**](Home) » [**Filters**](Filters) » FFMPEG encoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# FFMPEG encoder  
  
Register name used to load filter: __ffenc__  
This filter may be automatically loaded during graph resolution.  
  
Encodes audio and video streams.  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more details  
_Note: if no codec is explicited through [ffc](#ffc) option and no pixel format is given, codecs will be enumerated to find a matching pixel format._  
  
The encoder will look for property `TargetRate` on input PID to set the desired bitrate per PID.  
  
The encoder will force a closed gop boundary at each packet with a `FileNumber` property set or a `CueStart` property set to true.  
  
  

# Options    
  
<a id="c">__c__</a> (str):     codec identifier. Can be any supported GPAC ID or ffmpeg ID or filter subclass name  
<a id="pfmt">__pfmt__</a> (pfmt, default: _none_): pixel format for input video. When not set, input format is used  
<a id="fintra">__fintra__</a> (frac, default: _0_): force intra / IDR frames at the given period in sec, eg `fintra=60000/1001` will force an intra every 2 seconds on 29.97 fps video; ignored for audio  
<a id="all_intra">__all_intra__</a> (bool, default: _false_, updatable): only produce intra frames  
<a id="ls">__ls__</a> (bool, default: _false_): log stats  
<a id="ffc">__ffc__</a> (str): ffmpeg codec name. This allows enforcing a given codec if multiple codecs support the codec ID set (eg aac vs vo_aacenc)  
<a id="*">__*__</a> (str):     any possible options defined for AVCodecContext and sub-classes. see `gpac -hx ffenc` and `gpac -hx ffenc:*`  
  
