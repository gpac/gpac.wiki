[**HOME**](Home) » [**Filters**](Filters) » FFMPEG video rescaler SwS5.4.100
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# ffsws  
  
Description: FFMPEG video rescaler SwS5.4.100  
  
For bicubic, to tune the shape of the basis function, p1 tunes f(1) and p2 f´(1)  
For gauss p1 tunes the exponent and thus cutoff frequency  
For lanczos p1 tunes the width of the window function  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more detailed info on rescaler options  
  
Options (expert):  
__osize__ (vec2d int):                      osize of output video. When not set, input osize is used. No default.  
__ofmt__ (pixel format):                    pixel format for output video. When not set, input format is used. Default none. minmax: none,yuv420,yuv420_10,yuv422,yuv422_10,yuv444,yuv444_10,uyvy,vyuy,yuyv,yvyu,nv12,nv21,nv1l,nv2l,yuva,yuvd,grey,algr,gral,rgb4,rgb5,rgb6,rgba,argb,bgra,abgr,rgb,bgr,xrgb,rgbx,xbgr,bgrx,rgbd,rgbds,rgbs,rgbas  
__scale__ (unsigned int):                   scaling mode - see filter info. Default bicubic. Enum: fastbilinear|bilinear|bicubic|X|point|area|bicublin|gauss|sinc|lanzcos|spline  
__p1__ (number):                            scaling algo param1 - see filter info. Default +I.  
__p2__ (number):                            scaling algo param2 - see filter info. Default +I.  
  
