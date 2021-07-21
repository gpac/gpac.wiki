[**HOME**](Home) » [**Filters**](Filters) » FFMPEG video rescaler
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# FFMPEG video rescaler  
  
Register name used to load filter: __ffsws__  
This filter may be automatically loaded during graph resolution.  
  
For bicubic, to tune the shape of the basis function, [p1](#p1) tunes f(1) and [p2](#p2) f´(1)  
For gauss [p1](#p1) tunes the exponent and thus cutoff frequency  
For lanczos [p1](#p1) tunes the width of the window function  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more details  
  

# Options    
  
<a id="osize">__osize__</a> (v2di): osize of output video. When not set, input osize is used  
<a id="ofmt">__ofmt__</a> (pfmt, default: _none_, minmax: none,yuv420,yvu420,yuv420_10,yuv422,yuv422_10,yuv444,yuv444_10,uyvy,vyuy,yuyv,yvyu,uyvl,vyul,yuyl,yvyl,nv12,nv21,nv1l,nv2l,yuva,yuvd,yuv444a,yuv444p,yuv444ap,yuv444p_10,grey,algr,gral,rgb4,rgb5,rgb6,rgba,argb,bgra,abgr,rgb,bgr,xrgb,rgbx,xbgr,bgrx,rgbd,rgbds,rgbs,rgbas): pixel format for output video. When not set, input format is used  
<a id="scale">__scale__</a> (enum, default: _bicubic_): scaling mode - see filter info (fastbilinear|bilinear|bicubic|X|point|area|bicublin|gauss|sinc|lanzcos|spline)  
  
<a id="p1">__p1__</a> (dbl, default: _+I_): scaling algo param1 - see filter info  
<a id="p2">__p2__</a> (dbl, default: _+I_): scaling algo param2 - see filter info  
<a id="ofr">__ofr__</a> (bool, default: _false_): force output full range  
<a id="brightness">__brightness__</a> (bool, default: _0_): 16.16 fixed point brightness correction, 0 means use default  
<a id="contrast">__contrast__</a> (uint, default: _0_): 16.16 fixed point brightness correction, 0 means use default  
<a id="saturation">__saturation__</a> (uint, default: _0_): 16.16 fixed point brightness correction, 0 means use default  
<a id="otable">__otable__</a> (sintl): the yuv2rgb coefficients describing the output yuv space, normally ff_yuv2rgb_coeffs[x], use default if not set  
<a id="itable">__itable__</a> (sintl): the yuv2rgb coefficients describing the input yuv space, normally ff_yuv2rgb_coeffs[x], use default if not set  
  
