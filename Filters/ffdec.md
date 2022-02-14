[**HOME**](Home) » [**Filters**](Filters) » FFMPEG decoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# FFMPEG decoder  
  
Register name used to load filter: __ffdec__  
This filter may be automatically loaded during graph resolution.  
  
This filter decodes audio and video streams using FFMPEG.  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more details.  
To list all supported decoders for your GPAC build, use `gpac -h ffdec:*`.  
  
Options can be passed from prompt using `--OPT=VAL`  
The default threading mode is to let libavcodec decide how many threads to use. To enforce single thread, use `--threads=1`  
  

# Options    
  
<a id="*">__*__</a> (str):     any possible options defined for AVCodecContext and sub-classes. See `gpac -hx ffdec` and `gpac -hx ffdec:*`  
  
