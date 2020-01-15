[**HOME**](Home) » [**Filters**](Filters) » Video output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Video output  
  
Register name used to load filter: __vout__  
  
This filter displays a single visual pid in a window.  
The window is created unless a window handle (HWND, xWindow, etc) is indicated in the config file ( [Temp]OSWnd=ptr).  
The output uses GPAC video output module indicated in [drv](#drv) option or in the config file (see GPAC core help).  
The video output module can be further configured (see GPAC core help).  
The filter can use openGL or 2D blitter of the graphics card, depending on the OS support.  
The filter can be used do dump frames as written on the grapics card.  
In this case, the window is not visible and only the listed frames are drawn to the GPU.  
The pixel format of the dumped frame is always RGB in OpenGL and matches the video backbuffer format in 2D mode.  
  
  

# Options    
  
<a id="drv">__drv__</a> (string):        video driver name  
<a id="vsync">__vsync__</a> (boolean, default: _true_): enable video screen sync  
<a id="drop">__drop__</a> (boolean, default: _false_): enable droping late frames  
<a id="disp">__disp__</a> (enum, default: _gl_): display mode  
* gl: OpenGL  
* pbo: OpenGL with PBO  
* blit: 2D hardware blit  
* soft: software blit  
  
<a id="start">__start__</a> (number, default: _0.0_): set playback start offset. Negative value means percent of media dur with -1 <=> dur  
<a id="dur">__dur__</a> (64-bit fraction, default: _0_): only play the specified duration  
<a id="speed">__speed__</a> (number, default: _1.0_): set playback speed when vsync is on. If speed is negative and start is 0, start is set to -1  
<a id="hold">__hold__</a> (number, default: _1.0_): number of seconds to hold display for single-frame streams. A negative value force a hold on last frame for single or multi-frames streams  
<a id="linear">__linear__</a> (boolean, default: _false_): use linear filtering instead of nearest pixel for GL mode  
<a id="back">__back__</a> (unsigned int, default: _0x808080_): back color for transparent images  
<a id="wsize">__wsize__</a> (vec2d int, default: _-1x-1_): default init window size. 0x0 holds the window size of the first frame. Negative values indicate video media size  
<a id="wpos">__wpos__</a> (vec2d int, default: _-1x-1_): default position (0,0 top-left)  
<a id="delay">__delay__</a> (fraction, default: _0_, updatable): set delay, positive value displays after audio clock  
<a id="hide">__hide__</a> (boolean, default: _false_): hide output window  
<a id="fullscreen">__fullscreen__</a> (boolean, default: _false_): use fullcreen  
<a id="buffer">__buffer__</a> (unsigned int, default: _100_): set buffer in ms  
<a id="dumpframes">__dumpframes__</a> (uint list): ordered list of frames to dump, 1 being first frame - see filter help. Special value 0 means dump all frames.  
<a id="out">__out__</a> (string, default: _dump_): radical of dump frame filenames. If no extension is provided, frames are exported as $OUT_%d.PFMT.  
  
