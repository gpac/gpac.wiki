[**HOME**](Home) » [**Filters**](Filters) » VideoToolBox decoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# vtbdec  
  
Description: VideoToolBox decoder  
  
This filter decodes MPEG-2, H263, AVC|H264 and HEVC streams through VideoToolBox. It allows GPU frame dispatch or direct frame copy.  
  

# Options    
  
__reorder__ (unsigned int):                 number of frames to wait for temporal re-ordering. Default 6.  
__no_copy__ (boolean):                      dispatch VTB frames into filter chain (no copy). Default true.  
__ofmt__ (pixel format):                    set default pixel format for decoded video. If not matched default to nv12. Default nv12.  
__disable_hw__ (boolean):                   disable hardware decoding. Default false.  
  
