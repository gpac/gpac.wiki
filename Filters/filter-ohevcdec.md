[**HOME**](Home) » [**Filters**](Filters) » OpenHEVC decoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# ohevcdec  
  
Description: OpenHEVC decoder  
  
This filter decodes HEVC and LHVC (HEVC scalable extensions) from one or more PIDs through the OpenHEVC library  
  

# Options    
  
__threading__ (unsigned int):               set threading mode  
- frameslice: parallel decoding of both frames and slices  
- frame: parallel decoding of frames  
- slice: parallel decoding of slices. Default frame. Enum: frameslice|frame|slice  
__nb_threads__ (unsigned int):              set number of threads. If 0, uses number of cores minus one. Default 0.  
__no_copy__ (boolean):                      directly dispatch internal decoded frame without copy. Default false.  
__pack_hfr__ (boolean):                     pack 4 consecutive frames in a single output. Default false.  
__seek_reset__ (boolean):                   reset decoder when seeking. Default false.  
__force_stereo__ (boolean):                 force stereo output for multiview (top-bottom only). Default false.  
__reset_switch__ (boolean):                 reset decoder at config change. Default false.  
  
