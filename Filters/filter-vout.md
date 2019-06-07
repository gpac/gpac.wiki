[**HOME**](Home) » [**Filters**](Filters) » Video output
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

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
  
  
Options (expert):  
__drv__ (string):                           video driver name. No default.  
__vsync__ (boolean):                        enable video screen sync. Default true.  
__drop__ (boolean):                         enable droping late frames. Default false.  
__disp__ (unsigned int):                    display mode  
- gl: OpenGL  
- pbo: OpenGL with PBO  
- blit: 2D hardware blit  
- soft: software blit. Default gl. Enum: gl|pbo|blit|soft  
__start__ (number):                         set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur. Default 0.0.  
__dur__ (fraction):                         only play the specified duration. Default 0.  
__speed__ (number):                         set playback speed when vsync is on. If speed is negative and start is 0, start is set to -1. Default 1.0.  
__hold__ (number):                          number of seconds to hold display for single-frame streams. A negative value force a hold on last frame for single or multi-frames streams. Default 1.0.  
__linear__ (boolean):                       use linear filtering instead of nearest pixel for GL mode. Default false.  
__back__ (unsigned int):                    back color for transparent images. Default 0x808080.  
__wsize__ (vec2d int):                      default init window size. 0x0 holds the window size of the first frame. Negative values indicate video media size. Default -1x-1.  
__wpos__ (vec2d int):                       default position (0,0 top-left). Default -1x-1.  
__delay__ (fraction):                       set delay, positive value displays after audio clock. Default 0. Updatable  
__hide__ (boolean):                         hide output window. Default false.  
__fullscreen__ (boolean):                   use fullcreen. Default false.  
__buffer__ (unsigned int):                  set buffer in ms. Default 100.  
__dumpframes__ (uint list):                 ordered list of frames to dump, 1 being first frame - see filter help. No default.  
__out__ (string):                           radical of dump frame filenames. If no extension is provided, frames as exported as $OUT_%d.PFMT.. Default dump.  
  
