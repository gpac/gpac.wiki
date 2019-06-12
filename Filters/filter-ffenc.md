[**HOME**](Home) » [**Filters**](Filters) » FFMPEG encoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# ffenc  
  
Description: FFMPEG encoder  
  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more detailed info on encoder options  
Note that if no codec is explicited through ffc option and no pixel format is given, codecs will be enumerated to find a matching pixel format.  
  
  

# Options    
  
__c__ (string                                No default. ):    
	codec identifier. Can be any supported GPAC ID or ffmpeg ID or filter subclass name  
__pfmt__ (pixel format                       Default none. ):    
	pixel format for input video. When not set, input format is used  
__all_intra__ (boolean                       Default false.  Updatable):    
	only produce intra frames  
__ls__ (boolean                              Default false. ):    
	output log  
__ffc__ (string                              No default. ):    
	ffmpeg codec name. This allows enforcing a given codec if multiple codecs support the codec ID set (eg aac vs vo_aacenc)  
__*__ (string                                No default.  Meta):    
	any possible args defined for AVCodecContext and sub-classes. see `gpac -hx ffenc` and `gpac -hx ffenc:*`  
  
