[**HOME**](Home) » [**Filters**](Filters) » Video output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# vout  
  
Description: Video output  
  
This filter displays a single visual pid in a window.  
The window is created unless a window handle (HWND, xWindow, etc) is indicated in the config file ( [Temp]OSWnd=ptr).  
The output uses GPAC's video output module indicated in drv option or in the config file (see GPAC core help).  
The GPAC's video output module can be further configured (see GPAC core help).  
The filter can use openGL or 2D blitter of the graphics card, depending on the OS support.  
The filter can be used do dump frames as written on the grapics card.  
In this case, the window is not visible and only the listed frames are drawn to the GPU.  
The pixel format of the dumped frame is always RGB in OpenGL and matches the video backbuffer format in 2D mode.  
  
  

# Options    
  
__drv__ (string, no default):            video driver name  
__vsync__ (boolean, default: _true_):    enable video screen sync  
__drop__ (boolean, default: _false_):    enable droping late frames  
__disp__ (enum, default: _gl_):          display mode  
	* gl: OpenGL  
	* pbo: OpenGL with PBO  
	* blit: 2D hardware blit  
	* soft: software blit  
  
__start__ (number, default: _0.0_):      set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__dur__ (fraction, default: _0_):        only play the specified duration  
__speed__ (number, default: _1.0_):      set playback speed when vsync is on. If speed is negative and start is 0, start is set to -1  
__hold__ (number, default: _1.0_):       number of seconds to hold display for single-frame streams. A negative value force a hold on last frame for single or multi-frames streams  
__linear__ (boolean, default: _false_):  use linear filtering instead of nearest pixel for GL mode  
__back__ (unsigned int, default: _0x808080_): back color for transparent images  
__wsize__ (vec2d int, default: _-1x-1_): default init window size. 0x0 holds the window size of the first frame. Negative values indicate video media size  
__wpos__ (vec2d int, default: _-1x-1_):  default position (0,0 top-left)  
__delay__ (fraction, default: _0_, updatable): set delay, positive value displays after audio clock  
__hide__ (boolean, default: _false_):    hide output window  
__fullscreen__ (boolean, default: _false_): use fullcreen  
__buffer__ (unsigned int, default: _100_): set buffer in ms  
__dumpframes__ (uint list, no default):  ordered list of frames to dump, 1 being first frame - see filter help  
__out__ (string, default: _dump_):       radical of dump frame filenames. If no extension is provided, frames as exported as $OUT_%d.PFMT.  
  
