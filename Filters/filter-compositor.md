[**HOME**](Home) » [**Filters**](Filters) » GPAC interactive media compositor
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# compositor  
  
Description: GPAC interactive media compositor  
  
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
  
  
Options (expert):  
__aa__ (unsigned int):                      set anti-aliasing mode for raster graphics - whether the setting is applied or not depends on the graphics module / graphic card.  
- none: no anti-aliasing  
- text: anti-aliasing for text only  
- all: complete anti-aliasing. Default all. Enum: none|text|all Updatable  
__hlfill__ (unsigned int):                  set highlight fill color (ARGB). Default 0x0. Updatable  
__hlline__ (unsigned int):                  set highlight stroke color (ARGB). Default 0xFF000000. Updatable  
__hllinew__ (float):                        set highlight stroke width. Default 1.0. Updatable  
__sz__ (boolean):                           enable scalable zoom. When scalable zoom is enabled, resizing the output window will also recompute all vectorial objects. Otherwise only the final buffer is stretched.. Default true. Updatable  
__bc__ (unsigned int):                      default background color to use when displaying transparent images or video with no scene composition instructions. Default 0. Updatable  
__yuvhw__ (boolean):                        enable YUV hardware for 2D blits. Default true. Updatable  
__blitp__ (boolean):                        partial hardware blits (if not set, will force more redraw). Default true. Updatable  
__softblt__ (boolean):                      enable software blit/stretch in 2D. If disabled, vector graphics rasterizer will always be used. Default true.  
__stress__ (boolean):                       enable stress mode of compositor (rebuild all vector graphics and texture states at each frame). Default false. Updatable  
__fast__ (boolean):                         enable speed optimization - whether the setting is applied or not depends on the graphics module / graphic card. Default false. Updatable  
__bvol__ (unsigned int):                    draw bounding volume of objects.  
- no: disable bounding box  
- box: draws a rectangle (2D) or box (3D mode)  
- aabb: draws axis-aligned bounding-box tree (3D only). Default no. Enum: no|box|aabb Updatable  
__textxt__ (unsigned int):                  specify whether text shall be drawn to a texture and then rendered or directly rendered. Using textured text can improve text rendering in 3D and also improve text-on-video like content  
- default: use texturing for OpenGL rendering, no texture for 2D rasterizer  
- never: never uses text textures  
- always: always render text to texture before drawing. Default default. Enum: default|never|always Updatable  
__out8b__ (boolean):                        convert 10-bit video to 8 bit texture before GPU upload.. Default false. Updatable  
__drop__ (boolean):                         drop late frame when drawing. By default frames are not droped until a heavy desync of 1 sec is observed. Default false. Updatable  
__sclock__ (boolean):                       force synchronizing all streams on a single clock. Default false. Updatable  
__sgaze__ (boolean):                        simulate gaze events through mouse. Default false. Updatable  
__ckey__ (unsigned int):                    color key to use in windowless mode (0xFFRRGGBB). GPAC currently doesn't support true alpha blitting to desktop due to limitations in most windowing toolkit, it therefore uses color keying mechanism. The alpha part of the key is used for global transparency of GPAC's output, if supported.. Default 0. Updatable  
__timeout__ (unsigned int):                 timeout in ms after which a source is considered dead. Default 10000. Updatable  
__fps__ (fraction):                         simulation frame rate when animation-only sources are played (ignored when video is present).. Default 30/1. Updatable  
__timescale__ (unsigned int):               timescale used for output packets when no input video pid. A value of 0 means fps numerator.. Default 0. Updatable  
__autofps__ (boolean):                      use video input fps for output. If no video or not set, uses fps option. Ignored in player mode. Default true.  
__vfr__ (boolean):                          only emit frames when changes are detected. Always true in player mode. Default false.  
__dur__ (number):                           duration of generation. Mostly used when no video input is present. Negative values mean number of frames, positive values duration in second, 0 stops as soon as all streams are done.. Default 0. Updatable  
__fsize__ (boolean):                        force the scene to resize to the biggest bitmap available if no size info is given in the BIFS configuration. Default false. Updatable  
__mode2d__ (unsigned int):                  specify whether immediate drawing should be used or not  
- immediate: the screen is completely redrawn at each frame (always on if passthrough mode is detected).  
- defer: object positioning is tracked from frame to frame and dirty rectangles info is collected in order to redraw the minimal amount of the screen buffer.  
- debug: only renders changed areas, reseting other areas  
Whether the setting is applied or not depends on the graphics module and player mode.. Default defer. Enum: defer|immediate|debug Updatable  
__amc__ (boolean):                          audio multichannel support; if disabled always downmix to stereo. usefull if the multichannel output doesn't work properly. Default true.  
__asr__ (unsigned int):                     force output sample rate - 0 for auto. Default 0.  
__ach__ (unsigned int):                     force output channels - 0 for auto. Default 0.  
__alayout__ (unsigned int):                 force output channel layout - 0 for auto. Default 0.  
__afmt__ (audio format):                    force output channel format - 0 for auto. Default s16. minmax: none,u8,s16,s24,s32,flt,dbl,u8p,s16p,s24p,s32p,fltp,dblp  
__asize__ (unsigned int):                   audio output packet size in samples. Default 1024.  
__abuf__ (unsigned int):                    audio output buffer duration in ms - the audio renderer fills the output pid up to this value. A too low value will lower latency but can have real-time playback issues. Default 100.  
__avol__ (unsigned int):                    audio volume in percent. Default 100. Updatable  
__apan__ (unsigned int):                    audio pan in percent, 50 is no pan. Default 50. Updatable  
__async__ (boolean):                        audio resynchronization; if disabled, audio data is never dropped but may get out of sync. Default true. Updatable  
__buf__ (unsigned int):                     playout buffer in ms. Overriden by BufferLenth property of input pid. Default 3000. Updatable  
__rbuf__ (unsigned int):                    rebuffer trigger in ms. Overriden by RebufferLenth property of input pid. Default 1000. Updatable  
__mbuf__ (unsigned int):                    max buffer in ms (must be greater than playout buffer). Overriden by BufferMaxOccupancy property of input pid. Default 3000. Updatable  
__nojs__ (boolean):                         disable javascript. Default false.  
__ogl__ (unsigned int):                     specify 2D rendering mode  
- auto: automatically decides betwwen on, off and hybrid based on content.  
- off: disables OpenGL - 3D won't be rendered.  
- on: uses OpenGL for all graphics - this will involve polygon tesselation and 2D graphics will not look as nice as 2D mode.  
- hybrid: the compositor performs software drawing of 2D graphics with no textures (better quality) and uses OpenGL for all 2D objects with textures and 3D objects.. Default auto. Enum: auto|off|hybrid|on Updatable  
__pbo__ (boolean):                          enable PixelBufferObjects to push YUV textures to GPU in OpenGL Mode. This may slightly increase the performances of the playback.. Default false. Updatable  
__nav__ (unsigned int):                     override the default navigation mode of MPEG-4/VRML (Walk) and X3D (Examine)  
- none: disables navigation  
- walk: 3D world walk  
- fly: 3D world fly (no ground detection)  
- pan: 2D/3D world zomm/pan  
- game: 3D world game (mouse gives walk direction)  
- slide: 2D/3D world slide  
- exam: 2D/3D object examine  
- orbit: 3D object orbit  
- vr: 3D world VR (yaw/pitch/roll). Default none. Enum: none|walk|fly|pan|game|slide|exam|orbit|vr Updatable  
__linegl__ (boolean):                       indicate that outlining shall be done through OpenGL pen width rather than vectorial outlining. Default false. Updatable  
__epow2__ (boolean):                        emulate power-of-2 textures for openGL (old hardware). Ignored if OpenGL rectangular texture extension is enabled  
- yes: video texture is not resized but emulated with padding. This usually speeds up video mapping on shapes but disables texture transformations  
- no: video is resized to a power of 2 texture when mapping to a shape. Default true. Updatable  
__paa__ (boolean):                          indicate whether polygon antialiasing should be used in full antialiasing mode. If not set, only lines and points antialiasing are used.. Default false. Updatable  
__bcull__ (unsigned int):                   indicate whether backface culling shall be disable or not  
- on: enables backface culling  
- off: disables backface culling  
- alpha: only enables backface culling for transparent meshes. Default on. Enum: off|on|alpha Updatable  
__wire__ (unsigned int):                    wireframe mode.  
- none: objects are drawn as solid  
- only: objects are drawn as wireframe only  
- solid: objects are drawn as solid and wireframe is then drawn. Default none. Enum: none|only|solid Updatable  
__norms__ (unsigned int):                   normal vector drawing for debug  
- none: no normals drawn  
- face: one normal per face drawn  
- vertex: one normal per vertex drawn. Default none. Enum: none|face|vertex Updatable  
__glus__ (boolean):                         use GLU scale, which may be slower but nicer than GPAC's software stretch routines.. Default true. Updatable  
__rext__ (boolean):                         use non power of two (rectangular) texture GL extension. Default true. Updatable  
__cull__ (boolean):                         use aabb culling: large objects are rendered in multiple calls when not fully in viewport. Default true. Updatable  
__yuvgl__ (boolean):                        enable YUV open GL pixel format support if hardware supports it. If not supported and shaders are available, YUV to RGB will be done on GPU. Default true. Updatable  
__depth_gl_scale__ (float):                 set depth scaler. Default 100. Updatable  
__depth_gl_type__ (unsigned int):           set geometry type used to draw depth video  
- none: no geometric conversion  
- point: compute point cloud from pixel+depth  
- strip: same as point but thins point set. Default vbo. Enum: none|point|strip Updatable  
__views__ (unsigned int):                   number of views to use in stereo mode. Default 0. Updatable  
__stereo__ (unsigned int):                  stereo output type. If your graphic card does not support OpenGL shaders, only 'top' and 'side' modes will be available.  
- side: images are displayed side by side from left to right.  
- top: images are displayed from top (laft view) to bottom (right view).  
- hmd: same as side except that view aspect ratio is not changed.  
- ana: standard color anaglyph (red for left view, green and blue for right view) is used (forces views=2).  
- cols: images are interleaved by columns, left view on even columns and left view on odd columns (forces views=2).  
- rows: images are interleaved by columns, left view on even rows and left view on odd rows (forces views=2).  
- spv5: images are interleaved by for SpatialView 19'' 5 views display, fullscreen mode (forces views=5).  
- alio8: images are interleaved by for Alioscopy 8 views displays, fullscreen mode (forces views=8).  
- custom: images are interleaved according to the shader file indicated in mvshader option. The shader is exposed each view as uniform sampler2D gfViewX, where X is the view number starting from the left. Default none. Enum: none|top|side|hmd|custom|cols|rows|ana|spv5|alio8 Updatable  
__mvshader__ (string):                      file path to the custom multiview interleaving shader. No default. Updatable  
__fpack__ (unsigned int):                   default frame packing of input video  
- none: no frame packing  
- top: top bottom frame packing  
- side: side by side packing. Default none. Enum: none|top|side Updatable  
__camlay__ (unsigned int):                   camera layout in multiview modes  
- straight: camera is moved along a straight line, no rotation  
- offaxis: off-axis projection is used  
- linear: camera is moved along a straight line with rotation  
- circular: camera is moved along a circle with rotation. Default offaxis. Enum: straight|offaxis|linear|circular Updatable  
__iod__ (float):                            inter-occular distance (eye separation) in cm (distance between the cameras). . Default 6.4. Updatable  
__rview__ (boolean):                        reverse view order. Default false. Updatable  
__tvtn__ (unsigned int):                    number of point sampling for tile visibility algo. Default 30. Updatable  
__tvtt__ (unsigned int):                    number of points above which the tile is considered visible. Default 0. Updatable  
__tvtd__ (boolean):                         disable the tile having full coverage of the SRD, only displaying partial tiles. Default false. Updatable  
__tvtf__ (boolean):                         force all tiles to be considered visible, regardless of viewpoint. Default false. Updatable  
__fov__ (float):                            default field of view for VR. Default 1.570796326794897. Updatable  
__vertshader__ (string):                    path to vertex shader file. No default.  
__fragshader__ (string):                    path to fragment shader file. No default.  
__autocal__ (boolean):                      auto callibration of znear/zfar in depth rendering mode. Default false. Updatable  
__dispdepth__ (int):                        display depth, negative value uses default screen height. Default -1. Updatable  
__dispdist__ (float):                       distance in cm between the camera and the zero-disparity plane. There is currently no automatic calibration of depth in GPAC. Default 50. Updatable  
__focdist__ (float):                        distance of focus point. Default 0. Updatable  
__wfont__ (float):                          wait for SVG fonts to be loaded before displaying frames. Default 0. Updatable  
__osize__ (vec2d int):                      force output size. If not set, size is derived from inputs. Default 0x0. Updatable  
__dpi__ (vec2d int):                        default dpi if not indicated by video output. Default 96x96. Updatable  
__dbgpvr__ (float):                         debug scene used by PVR addon. Default 0. Updatable  
__player__ (boolean):                       set compositor in player mode, see filter help. Default false.  
__opfmt__ (pixel format):                   pixel format to use for output. Ignored in player mode. Default none.  
__drv__ (unsigned int):                     indicate if graphics driver should be used. Ignored in player mode  
- no: never loads a graphics driver (software blitting used, no 3D possible)  
- yes: always loads a graphics driver. Output pixel format will be RGB  
- auto: decides based on the loaded content. Default auto. Enum: no|yes|auto  
  
