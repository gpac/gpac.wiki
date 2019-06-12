[**HOME**](Home) » [**Filters**](Filters) » Video crop
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# vcrop  
  
Description: Video crop  
  
This filter is used to crop raw video data.  
  

# Options    
  
__wnd__ (string):                           size of output to crop, indicated as TxLxWxH. If % is indicated after a number, the value is in percent of the source width (for L and W) or height (for T and H). An absolute offset (+x, -x) can be added after percent. No default.  
__copy__ (boolean):                         copy the source pixels. By default the filter will try to forward crop frames by adjusting offsets and strides of the source if possible (window contained in frame). Default false.  
__round__ (unsigned int):                   adjust dimension to be a multiple of 2.  
- up: up rounding  
- down: down rounding  
- allup: up rounding on formats that do not require it (RGB, YUV444)  
- alldown: down rounding on formats that do not require it (RGB, YUV444). Default up. Enum: up|down|allup|alldown  
  
