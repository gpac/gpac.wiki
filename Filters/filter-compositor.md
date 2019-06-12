[**HOME**](Home) » [**Filters**](Filters) » Compositor
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# compositor  
  
Description: Compositor  
  
The GPAC compositor allows mixing audio, video, text and graphics in a timed fashion.  
The filter is explicit only and is never loaded during link resolution.  
The compositor operates either in player or non-player mode.  
  
In player mode, the compositor acts as a pseudo-sink for the video side and creates its own output window.  
The video frames are dispatched to the output video pid in the form of frame pointers requiring later GPU read if used.  
The audio part acts as a regular filter.  
  
In non-player mode, the compositor acts as a regular filter generating frames based on the scene loaded.  
It will generate its outputs based on the input video frames.  
If no input video frames (e.g. pure BIFS / SVG / VRML), the filter will generate frames based on the fps option, at constant or variable frame rate.  
It will stop generating frames as soon as all input streams are done, unless extended/reduced by the dur option.  
In non-player mode, the special URL 'gpid://' is used to locate PIDs in the scene description, in order to design scenes independently from source media.  
When such a pid is associated to a Background2D node in BIFS, the compositor operates in passthrough mode.  
In this mode, only new input frames on the passthrough pid will generate new frames, and the scene clock matches the input packet time.  
The output size and pixel format will be set to the input size and pixel format, unless specified otherwise in the filter options.  
  
If only 2D graphics are used and display driver is not forced, 2D rasterizer will happen in the output pixel format (including YUV pixel formats).  
In this case, inplace processing (rasterizing over the input frame data) will be used whenever allowed by input data.  
  
If 3D graphics are used or display driver is forced, OpenGL will be used on offscreen surface and the output packet will be an OpenGL texture.  
  
  

# Options    
  
__aa__ (unsigned int                         Default all.  Enum: none|text|all. Updatable):    
	set anti-aliasing mode for raster graphics - whether the setting is applied or not depends on the graphics module / graphic card.  
- none: no anti-aliasing  
- text: anti-aliasing for text only  
- all: complete anti-aliasing  
  
__hlfill__ (unsigned int                     Default 0x0.  Updatable):    
	set highlight fill color (ARGB)  
__hlline__ (unsigned int                     Default 0xFF000000.  Updatable):    
	set highlight stroke color (ARGB)  
__hllinew__ (float                           Default 1.0.  Updatable):    
	set highlight stroke width  
__sz__ (boolean                              Default true.  Updatable):    
	enable scalable zoom. When scalable zoom is enabled, resizing the output window will also recompute all vectorial objects. Otherwise only the final buffer is stretched.  
__bc__ (unsigned int                         Default 0.  Updatable):    
	default background color to use when displaying transparent images or video with no scene composition instructions  
__yuvhw__ (boolean                           Default true.  Updatable):    
	enable YUV hardware for 2D blits  
__blitp__ (boolean                           Default true.  Updatable):    
	partial hardware blits (if not set, will force more redraw)  
__softblt__ (boolean                         Default true. ):    
	enable software blit/stretch in 2D. If disabled, vector graphics rasterizer will always be used  
__stress__ (boolean                          Default false.  Updatable):    
	enable stress mode of compositor (rebuild all vector graphics and texture states at each frame)  
__fast__ (boolean                            Default false.  Updatable):    
	enable speed optimization - whether the setting is applied or not depends on the graphics module / graphic card  
__bvol__ (unsigned int                       Default no.  Enum: no|box|aabb. Updatable):    
	draw bounding volume of objects.  
- no: disable bounding box  
- box: draws a rectangle (2D) or box (3D mode)  
- aabb: draws axis-aligned bounding-box tree (3D only)  
  
__textxt__ (unsigned int                     Default default.  Enum: default|never|always. Updatable):    
	specify whether text shall be drawn to a texture and then rendered or directly rendered. Using textured text can improve text rendering in 3D and also improve text-on-video like content  
- default: use texturing for OpenGL rendering, no texture for 2D rasterizer  
- never: never uses text textures  
- always: always render text to texture before drawing  
  
__out8b__ (boolean                           Default false.  Updatable):    
	convert 10-bit video to 8 bit texture before GPU upload.  
__drop__ (boolean                            Default false.  Updatable):    
	drop late frame when drawing. By default frames are not droped until a heavy desync of 1 sec is observed  
__sclock__ (boolean                          Default false.  Updatable):    
	force synchronizing all streams on a single clock  
__sgaze__ (boolean                           Default false.  Updatable):    
	simulate gaze events through mouse  
__ckey__ (unsigned int                       Default 0.  Updatable):    
	color key to use in windowless mode (0xFFRRGGBB). GPAC currently doesn't support true alpha blitting to desktop due to limitations in most windowing toolkit, it therefore uses color keying mechanism. The alpha part of the key is used for global transparency of GPAC's output, if supported.  
__timeout__ (unsigned int                    Default 10000.  Updatable):    
	timeout in ms after which a source is considered dead  
__fps__ (fraction                            Default 30/1.  Updatable):    
	simulation frame rate when animation-only sources are played (ignored when video is present).  
__timescale__ (unsigned int                  Default 0.  Updatable):    
	timescale used for output packets when no input video pid. A value of 0 means fps numerator.  
__autofps__ (boolean                         Default true. ):    
	use video input fps for output. If no video or not set, uses fps option. Ignored in player mode  
__vfr__ (boolean                             Default false. ):    
	only emit frames when changes are detected. Always true in player mode  
__dur__ (number                              Default 0.  Updatable):    
	duration of generation. Mostly used when no video input is present. Negative values mean number of frames, positive values duration in second, 0 stops as soon as all streams are done.  
__fsize__ (boolean                           Default false.  Updatable):    
	force the scene to resize to the biggest bitmap available if no size info is given in the BIFS configuration  
__mode2d__ (unsigned int                     Default defer.  Enum: defer|immediate|debug. Updatable):    
	specify whether immediate drawing should be used or not  
- immediate: the screen is completely redrawn at each frame (always on if passthrough mode is detected).  
- defer: object positioning is tracked from frame to frame and dirty rectangles info is collected in order to redraw the minimal amount of the screen buffer.  
- debug: only renders changed areas, reseting other areas  
Whether the setting is applied or not depends on the graphics module and player mode.  
  
__amc__ (boolean                             Default true. ):    
	audio multichannel support; if disabled always downmix to stereo. usefull if the multichannel output doesn't work properly  
__asr__ (unsigned int                        Default 0. ):    
	force output sample rate - 0 for auto  
__ach__ (unsigned int                        Default 0. ):    
	force output channels - 0 for auto  
__alayout__ (unsigned int                    Default 0. ):    
	force output channel layout - 0 for auto  
__afmt__ (audio format                       Default s16.  minmax: none,u8,s16,s24,s32,flt,dbl,u8p,s16p,s24p,s32p,fltp,dblp.):    
	force output channel format - 0 for auto  
__asize__ (unsigned int                      Default 1024. ):    
	audio output packet size in samples  
__abuf__ (unsigned int                       Default 100. ):    
	audio output buffer duration in ms - the audio renderer fills the output pid up to this value. A too low value will lower latency but can have real-time playback issues  
__avol__ (unsigned int                       Default 100.  Updatable):    
	audio volume in percent  
__apan__ (unsigned int                       Default 50.  Updatable):    
	audio pan in percent, 50 is no pan  
__async__ (boolean                           Default true.  Updatable):    
	audio resynchronization; if disabled, audio data is never dropped but may get out of sync  
__buf__ (unsigned int                        Default 3000.  Updatable):    
	playout buffer in ms. Overriden by BufferLenth property of input pid  
__rbuf__ (unsigned int                       Default 1000.  Updatable):    
	rebuffer trigger in ms. Overriden by RebufferLenth property of input pid  
__mbuf__ (unsigned int                       Default 3000.  Updatable):    
	max buffer in ms (must be greater than playout buffer). Overriden by BufferMaxOccupancy property of input pid  
__nojs__ (boolean                            Default false. ):    
	disable javascript  
__ogl__ (unsigned int                        Default auto.  Enum: auto|off|hybrid|on. Updatable):    
	specify 2D rendering mode  
- auto: automatically decides betwwen on, off and hybrid based on content.  
- off: disables OpenGL - 3D won't be rendered.  
- on: uses OpenGL for all graphics - this will involve polygon tesselation and 2D graphics will not look as nice as 2D mode.  
- hybrid: the compositor performs software drawing of 2D graphics with no textures (better quality) and uses OpenGL for all 2D objects with textures and 3D objects.  
  
__pbo__ (boolean                             Default false.  Updatable):    
	enable PixelBufferObjects to push YUV textures to GPU in OpenGL Mode. This may slightly increase the performances of the playback.  
__nav__ (unsigned int                        Default none.  Enum: none|walk|fly|pan|game|slide|exam|orbit|vr. Updatable):    
	override the default navigation mode of MPEG-4/VRML (Walk) and X3D (Examine)  
- none: disables navigation  
- walk: 3D world walk  
- fly: 3D world fly (no ground detection)  
- pan: 2D/3D world zomm/pan  
- game: 3D world game (mouse gives walk direction)  
- slide: 2D/3D world slide  
- exam: 2D/3D object examine  
- orbit: 3D object orbit  
- vr: 3D world VR (yaw/pitch/roll)  
  
__linegl__ (boolean                          Default false.  Updatable):    
	indicate that outlining shall be done through OpenGL pen width rather than vectorial outlining  
__epow2__ (boolean                           Default true.  Updatable):    
	emulate power-of-2 textures for openGL (old hardware). Ignored if OpenGL rectangular texture extension is enabled  
- yes: video texture is not resized but emulated with padding. This usually speeds up video mapping on shapes but disables texture transformations  
- no: video is resized to a power of 2 texture when mapping to a shape  
__paa__ (boolean                             Default false.  Updatable):    
	indicate whether polygon antialiasing should be used in full antialiasing mode. If not set, only lines and points antialiasing are used.  
__bcull__ (unsigned int                      Default on.  Enum: off|on|alpha. Updatable):    
	indicate whether backface culling shall be disable or not  
- on: enables backface culling  
- off: disables backface culling  
- alpha: only enables backface culling for transparent meshes  
  
__wire__ (unsigned int                       Default none.  Enum: none|only|solid. Updatable):    
	wireframe mode.  
- none: objects are drawn as solid  
- only: objects are drawn as wireframe only  
- solid: objects are drawn as solid and wireframe is then drawn  
  
__norms__ (unsigned int                      Default none.  Enum: none|face|vertex. Updatable):    
	normal vector drawing for debug  
- none: no normals drawn  
- face: one normal per face drawn  
- vertex: one normal per vertex drawn  
  
__glus__ (boolean                            Default true.  Updatable):    
	use GLU scale, which may be slower but nicer than GPAC's software stretch routines.  
__rext__ (boolean                            Default true.  Updatable):    
	use non power of two (rectangular) texture GL extension  
__cull__ (boolean                            Default true.  Updatable):    
	use aabb culling: large objects are rendered in multiple calls when not fully in viewport  
__yuvgl__ (boolean                           Default true.  Updatable):    
	enable YUV open GL pixel format support if hardware supports it. If not supported and shaders are available, YUV to RGB will be done on GPU  
__depth_gl_scale__ (float                    Default 100.  Updatable):    
	set depth scaler  
__depth_gl_type__ (unsigned int              Default vbo.  Enum: none|point|strip. Updatable):    
	set geometry type used to draw depth video  
- none: no geometric conversion  
- point: compute point cloud from pixel+depth  
- strip: same as point but thins point set  
  
__views__ (unsigned int                      Default 0.  Updatable):    
	number of views to use in stereo mode  
__stereo__ (unsigned int                     Default none.  Enum: none|top|side|hmd|custom|cols|rows|ana|spv5|alio8. Updatable):    
	stereo output type. If your graphic card does not support OpenGL shaders, only 'top' and 'side' modes will be available.  
- side: images are displayed side by side from left to right.  
- top: images are displayed from top (laft view) to bottom (right view).  
- hmd: same as side except that view aspect ratio is not changed.  
- ana: standard color anaglyph (red for left view, green and blue for right view) is used (forces views=2).  
- cols: images are interleaved by columns, left view on even columns and left view on odd columns (forces views=2).  
- rows: images are interleaved by columns, left view on even rows and left view on odd rows (forces views=2).  
- spv5: images are interleaved by for SpatialView 19'' 5 views display, fullscreen mode (forces views=5).  
- alio8: images are interleaved by for Alioscopy 8 views displays, fullscreen mode (forces views=8).  
- custom: images are interleaved according to the shader file indicated in mvshader option. The shader is exposed each view as uniform sampler2D gfViewX, where X is the view number starting from the left  
  
__mvshader__ (string                         No default.  Updatable):    
	file path to the custom multiview interleaving shader  
__fpack__ (unsigned int                      Default none.  Enum: none|top|side. Updatable):    
	default frame packing of input video  
- none: no frame packing  
- top: top bottom frame packing  
- side: side by side packing  
  
__camlay__ (unsigned int                     Default offaxis.  Enum: straight|offaxis|linear|circular. Updatable):    
	camera layout in multiview modes  
- straight: camera is moved along a straight line, no rotation  
- offaxis: off-axis projection is used  
- linear: camera is moved along a straight line with rotation  
- circular: camera is moved along a circle with rotation  
  
__iod__ (float                               Default 6.4.  Updatable):    
	inter-occular distance (eye separation) in cm (distance between the cameras).   
__rview__ (boolean                           Default false.  Updatable):    
	reverse view order  
__tvtn__ (unsigned int                       Default 30.  Updatable):    
	number of point sampling for tile visibility algo  
__tvtt__ (unsigned int                       Default 0.  Updatable):    
	number of points above which the tile is considered visible  
__tvtd__ (boolean                            Default false.  Updatable):    
	disable the tile having full coverage of the SRD, only displaying partial tiles  
__tvtf__ (boolean                            Default false.  Updatable):    
	force all tiles to be considered visible, regardless of viewpoint  
__fov__ (float                               Default 1.570796326794897.  Updatable):    
	default field of view for VR  
__vertshader__ (string                       No default. ):    
	path to vertex shader file  
__fragshader__ (string                       No default. ):    
	path to fragment shader file  
__autocal__ (boolean                         Default false.  Updatable):    
	auto callibration of znear/zfar in depth rendering mode  
__dispdepth__ (int                           Default -1.  Updatable):    
	display depth, negative value uses default screen height  
__dispdist__ (float                          Default 50.  Updatable):    
	distance in cm between the camera and the zero-disparity plane. There is currently no automatic calibration of depth in GPAC  
__focdist__ (float                           Default 0.  Updatable):    
	distance of focus point  
__wfont__ (float                             Default 0.  Updatable):    
	wait for SVG fonts to be loaded before displaying frames  
__osize__ (vec2d int                         Default 0x0.  Updatable):    
	force output size. If not set, size is derived from inputs  
__dpi__ (vec2d int                           Default 96x96.  Updatable):    
	default dpi if not indicated by video output  
__dbgpvr__ (float                            Default 0.  Updatable):    
	debug scene used by PVR addon  
__player__ (boolean                          Default false. ):    
	set compositor in player mode, see filter help  
__opfmt__ (pixel format                      Default none. ):    
	pixel format to use for output. Ignored in player mode  
__drv__ (unsigned int                        Default auto.  Enum: no|yes|auto.):    
	indicate if graphics driver should be used. Ignored in player mode  
- no: never loads a graphics driver (software blitting used, no 3D possible)  
- yes: always loads a graphics driver. Output pixel format will be RGB  
- auto: decides based on the loaded content  
  
  
