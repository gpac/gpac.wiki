[**HOME**](Home) » [**Filters**](Filters) » FFMPEG encoder
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# ffenc  
  
Description: FFMPEG encoder  
  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more detailed info on encoder options  
Note that if no codec is explicited through ffc option and no pixel format is given, codecs will be enumerated to find a matching pixel format.  
  
  
Options (expert):  
__c__ (string):                             codec identifier. Can be any supported GPAC ID or ffmpeg ID or filter subclass name. No default.  
__pfmt__ (pixel format):                    pixel format for input video. When not set, input format is used. Default none.  
__all_intra__ (boolean):                    only produce intra frames. Default false. Updatable  
__ls__ (boolean):                           output log. Default false.  
__ffc__ (string):                           ffmpeg codec name. This allows enforcing a given codec if multiple codecs support the codec ID set (eg aac vs vo_aacenc). No default.  
__*__ (string):                             any possible args defined for AVCodecContext and sub-classes. see `gpac -hx ffenc` and `gpac -hx ffenc:*`. No default. Meta  
  
