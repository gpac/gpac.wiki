[**HOME**](Home) » [**Filters**](Filters) » FFMPEG encoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# FFMPEG encoder  
  
Register name used to load filter: __ffenc__  
  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more detailed info on encoder options  
_Note: if no codec is explicited through [ffc](#ffc) option and no pixel format is given, codecs will be enumerated to find a matching pixel format._  
  
  

# Options    
  
<a id="c">__c__</a> (string, no default): codec identifier. Can be any supported GPAC ID or ffmpeg ID or filter subclass name  
<a id="pfmt">__pfmt__</a> (pixel format, default: _none_): pixel format for input video. When not set, input format is used  
<a id="fintra">__fintra__</a> (fraction, default: _0_): force intra / IDR frames at the given period in sec, eg `fintra=60000/1001` will force an intra every 2 seconds on 29.97 fps video; ignored for audio  
<a id="all_intra">__all_intra__</a> (boolean, default: _false_, updatable): only produce intra frames  
<a id="ls">__ls__</a> (boolean, default: _false_): output log  
<a id="ffc">__ffc__</a> (string, no default): ffmpeg codec name. This allows enforcing a given codec if multiple codecs support the codec ID set (eg aac vs vo_aacenc)  
<a id="*">__*__</a> (string, no default, meta): any possible args defined for AVCodecContext and sub-classes. see `gpac -hx ffenc` and `gpac -hx ffenc:*`  
  
