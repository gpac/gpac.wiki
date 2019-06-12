[**HOME**](Home) » [**Filters**](Filters) » VideoToolBox decoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# vtbdec  
  
Description: VideoToolBox decoder  
  
This filter decodes MPEG-2, H263, AVC|H264 and HEVC streams through VideoToolBox. It allows GPU frame dispatch or direct frame copy.  
  

# Options    
  
__reorder__ (unsigned int                    Default 6. ):    
	number of frames to wait for temporal re-ordering  
__no_copy__ (boolean                         Default true. ):    
	dispatch VTB frames into filter chain (no copy)  
__ofmt__ (pixel format                       Default nv12. ):    
	set default pixel format for decoded video. If not matched default to nv12  
__disable_hw__ (boolean                      Default false. ):    
	disable hardware decoding  
  
