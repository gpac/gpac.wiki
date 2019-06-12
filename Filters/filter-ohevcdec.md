[**HOME**](Home) » [**Filters**](Filters) » OpenHEVC decoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# ohevcdec  
  
Description: OpenHEVC decoder  
  
This filter decodes HEVC and LHVC (HEVC scalable extensions) from one or more PIDs through the OpenHEVC library  
  

# Options    
  
__threading__ (unsigned int                  Default frame.  Enum: frameslice|frame|slice.):    
	set threading mode  
- frameslice: parallel decoding of both frames and slices  
- frame: parallel decoding of frames  
- slice: parallel decoding of slices  
  
__nb_threads__ (unsigned int                 Default 0. ):    
	set number of threads. If 0, uses number of cores minus one  
__no_copy__ (boolean                         Default false. ):    
	directly dispatch internal decoded frame without copy  
__pack_hfr__ (boolean                        Default false. ):    
	pack 4 consecutive frames in a single output  
__seek_reset__ (boolean                      Default false. ):    
	reset decoder when seeking  
__force_stereo__ (boolean                    Default false. ):    
	force stereo output for multiview (top-bottom only)  
__reset_switch__ (boolean                    Default false. ):    
	reset decoder at config change  
  
