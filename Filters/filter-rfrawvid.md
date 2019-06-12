[**HOME**](Home) » [**Filters**](Filters) » RAW video reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfrawvid  
  
Description: RAW video reframer  
  
This filter parses raw YUV and RGB files/data and outputs corresponding raw video PID and frames.  
  

# Options    
  
__size__ (vec2d int                          Default 0x0. ):    
	source video resolution  
__spfmt__ (pixel format                      Default none.  minmax: none,yuv420,yuv420_10,yuv422,yuv422_10,yuv444,yuv444_10,uyvy,vyuy,yuyv,yvyu,nv12,nv21,nv1l,nv2l,yuva,yuvd,grey,algr,gral,rgb4,rgb5,rgb6,rgba,argb,bgra,abgr,rgb,bgr,xrgb,rgbx,xbgr,bgrx,rgbd,rgbds,rgbs,rgbas.):    
	source pixel format. When not set, derived from file extension  
__fps__ (fraction                            Default 25/1. ):    
	number of frames per second  
__copy__ (boolean                            Default false. ):    
	copy source bytes into output frame. If not set, source bytes are referenced only  
  
