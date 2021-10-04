[**HOME**](Home) » [**Filters**](Filters) » Audio Video Mixer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Audio Video Mixer  
  
Register name used to load filter: __avmix__  
This is a JavaScript filter, not checked during graph resolution and needs explicit loading.  
Author: GPAC team  
  
AVMix is a simple audio video mixer controlled by an updatable JSON playlist format. The filter can be used to:  
- schedule video sequence(s) over time  
- mix videos together  
- layout of multiple videos  
- overlay images, text and graphics over source videos  
  
All input streams are decoded prior to entering the mixer.  
- audio streams are mixed in software  
- video streams are composed according to the `gpu` option  
- other stream types are not yet supported  
  
OpenGL hardware acceleration can be used, but the supported feature set is currently not the same with or without GPU.  
  
In software mode, the mixer will detect whether any of the currently active video sources can be used as a base canvas for the output to save processing time.  
The default behavior is to do this detection only at the first generated frame, use `dynpfmt` to modify this.  
  
The filter can be extended through JavaScript modules. Currently only scenes and transition effects use this feature.  
  
  

# Live vs offline  
  
  
When operating offline, the mixer will wait for video frames to be ready for 10 times `lwait`. After this timeout, the filter will abort if no input is available.  
This implies that there shall always be a media to compose, i.e. no "holes" in the timeline.  
_Note: The playlist is still refreshed in offline mode._  
  
  
When operating live, the mixer will initially wait for video frames to be ready for `lwait` seconds. After this initial timeout, the output frames will indicate:  
- 'No signal' if no input is available (no source frames) or no scene is defined  
- 'Signal lost' if no new input data has been received for `lwait` on a source  
  
  

# Playlist Format  
  
  
The playlist describes:  
* Media sequences: each sequence is a set of sources to be played continuously  
* Transitions: sources in a sequence can be combined using transitions  
* Scenes: a scene describes one graphical object to put on screen and if and how input video are mapped on objects  
* Timers: a timer can be used to animate scene parameters in various fashions  
  
The playlist content shall be either a single JSON object or an array of JSON objects, hereafter called root objects.  
Root objects types can be indicated through a `type` property:  
* seq: a `sequence` object  
* url: a `source` object (if used as root, a default `sequence` object will be created)  
* scene: a `scene` object  
* timer: a `timer` object  
* config: a `config` object  
  
The `type` property of root objects is usually not needed as the parser guesses the object types from its properties.  
  
A root object with a property `skip` set to anything but `0` or `false` is ignored.  
Any unrecognized property not starting with `_` will be reported as warning.  
  
A default scene will be injected if none is found when initially loading the playlist. If you need to start with an empty output, use a scene with no sequence associated.  
  
Media source timing does not depend on the media being used by a scene or not, it is only governed by the `sequence` parameters.  
This means that a `sequence` not used by any active scene will not be rendered (video nor audio).  
  
  

## JSON syntax  
  
Properties for `sequence` objects:  
 * id (null): sequence identifier  
 * loop (0): number of loops for the sequence (0 means no loop, -1 will loop forever)  
 * start (0): sequence start time:  
   - if positive number, offset in seconds from current clock  
   - if negative number, sequence is not active  
   - otherwise date or `now`.  
 * stop (0): sequence stop time:  
   - if positive number greater than `start`, offset in seconds from current clock  
   - if negative number or less than `start`, sequence will stop only when over  
   - otherwise, date or `now`.  
 * transition (null): a `transition` object to apply between sources of the sequence  
 * seq ([]): array of one or more `source` objects  
  
Properties for `source` objects:  
* id (null): source identifier, used when reloading the playlist  
* src ([]): list of `sourceURL` describing the URLs to play. Multiple sources will be played in parallel  
* start (0.0): media start time in source  
* stop (0.0): media stop time in source, <=0 means until the end. Ignored if less than equal to `start`  
* mix (true): if true, apply sequence transition or mix effect ratio as audio volume. Otherwise volume is not modified by transitions.  
* fade ('inout'): indicate how audio should be faded at stream start/end:  
  * in: audio fade-in when playing first frame  
  * out: audio fade-out when playing last frame  
  * inout: both fade-in and fade-out are enabled  
  * other: no audio fade  
* keep_alive (false): if using dedicated gpac process for one or more input, relaunch process(es) at source end if exit code is greater than 2 or if not responding after `rtimeout`  
* seek (false): if true and `keep_alive` is active, adjust `start` according to the time elapsed since source start when relaunching process(es)  
* prefetch (500): prefetch duration in ms (play before start time of source), 0 for no prefetch  
  
Properties for `sourceURL` objects:  
* id (null): source URL identifier, used when reloading the playlist  
* in (null): input URL or filter chain to load as string. Words starting with `-` are ignored. The first entry must specify a source URL, and additional filters and links can be specified using `@N[#LINKOPT]` and `@@N[#LINKOPT]` syntax, as in gpac  
* port (null): input port for source. Possible values are:  
  * pipe: launch a gpac process to play the source using GSF format over pipe  
  * tcp, tcpu: launch a gpac process to play the source using GSF format over TCP socket (`tcp`) or unix domain TCP socket (`tcpu`)  
  * not specified or empty string: loads source using the current process  
  * other: use value as input filter declaration and launch 'in' as dedicated process (e.g., in="ffmpeg ..." port="pipe://...")  
* opts (null): options for the gpac process instance when using dedicated gpac process, ignored otherwise  
* media ('all'): filter input media by type, `a` for audio, `v` for video, `t` for text (several characters allowed, e.g. `av` or `va`), `all` accept all input media  
* raw (true): indicate if input port is decoded AV (true) or compressed AV (false) when using dedicated gpac process, ignored otherwise  
  
_Note: when launching child process, the input filter is created first and the child process launched afterwards._  
  

__Warning: when launching child process directly (e.g. `in="ffmpeg ..."`), any relative URL used in `in` must be relative to the current working directory.__  
  
  
Properties for `scene` objects:  
* id (null): scene identifier  
* js ('shape'): scene type, either builtin (see below) or path to a JS module  
* sources ([]): list of identifiers of sequences used by this scene  
* x (0): horizontal coordinate of the scene top-left corner, in percent of the output width (0 means left edge, 100 means right edge)  
  - special value `y` indicates scene `scene.y`  
  - special value `-y` indicates `output_height - scene.y - scene.height`  
* y (0): vertical coordinate of the scene top-left corner, in percent of the output height (0 means top edge, 100 means bottom edge)  
  - special value `x` indicates scene `scene.x`  
  - special value `-x` indicates `output_width - scene.w - scene.width`  
* width (100): width of the scene, in percent of the output width.  
  - special value `height` indicates to use scene height  
* height (100): height of the scene, in percent of the output height  
  - special value `width` indicates to use scene width  
* zorder (0): display order of the scene  
* active (true): indicate if the scene is active or not. An inactive scene will not be refreshed nor rendered  
* rotation (0): rotation angle of the scene in degrees (the rotation is counter-clockwise, around the scene center)  
* hskew (0): horizontal skewing factor to apply to the scene  
* vskew (0): vertical skewing factor to apply to the scene  
* mix (null): a `transition` object to apply if more than one source is set, ignored otherwise  
* mix_ratio (-1): mix ratio for transition effect, <=0 means first source only, >=1 means second source only  
* volume (1.0): audio volume (0: silence, 1: input volume), this value is not clamped.  
* fade ('inout'): indicate how audio should be faded at scene activate/deactivate:  
  * in: audio fade-in when playing first frame after scene activation  
  * out: audio fade-out when playing last frame at scene activation  
  * inout: both fade-in and fade-out are enabled  
  * other: no audio fade  
  
Properties for `transition` objects:  
* id (null): transition identifier  
* type: transition type, either builtin (see below) or path to a JS module  
* dur: transition duration (transitions always end at source stop time). Ignored if transition is specified for a scene `mix`.  
* fun (null): JS code modifying the ratio effect called `ratio`, eg `fun="ratio = ratio*ratio;"`  
  
Properties for `timer` objects:  
* id (null): id of the timer  
* dur (0): duration of the timer in seconds  
* loop (false): loops timer when `stop` is not set  
* start (-1): start time, as offset in seconds from current video time (number) or as date (string) or `now`  
* stop (-1): stop time, as offset in seconds from current video time (number) or as date (string) or `now`, ignored if less than `start`  
* keys ([]): list of keys used for interpolation, ordered list between 0.0 and 1.0  
* anims ([]): list of `animation` objects  
  
Properties for `animation` objects:  
* values ([]): list of values to interpolate, there must be as many values as there are keys  
* color (false): indicate the values are color (as strings)  
* angle (false): indicate the interpolation factor is an angle in degree, to convert to radians (interpolation ratio multiplied by PI and divided by 180) before interpolation  
* mode ('linear') : interpolation mode:  
  * linear: linear interpolation between the values  
  * discrete: do not interpolate  
  * other: JS code modifying the interpolation ratio called `interp`, eg `"interp = interp*interp;"`  
* postfun (null): JS code modifying the interpolation result `res`, eg `"res = res*res;"`  
* end ('freeze'): behavior at end of animation:  
  * freeze: keep last animated values  
  * restore: restore targets to their initial values  
* targets ([]): list of strings indicating targets properties to modify. Syntax is:  
  * ID@option: modifies property `option` of object with given ID  
  * ID@option[IDX]: modifies value at index `IDX` of array property `option` of object with given ID  
  
Currently, only `scene` and `transition` objects can be modified through timers.  
  
_Note on colors_  
Colors are handled as strings, formatted as:  
- the DOM color name (see `gpac -h colors`)  
- HTML codes `$RRGGBB` or `#RRGGBB`  
- RGB hex vales `0xRRGGBB`  
- RGBA hex values `0xAARRGGBB`  
- the color `none` is `0x00000000`  
  

## Filter configuration  
The playlist may specify configuration options of the filter, using a root object of type 'config':  
- property names are the same as the filter options  
- property values are given in the native type, or as strings (fractions, vectors, enums)  
- each declared property overrides the filter option of the same name (whether default or set at filter creation)  
  
A configuration object in the playlist is only parsed when initially loading the playlist, and ignored when reloading it.  
  
The following additional properties are defined for testing:  
* reload_tests([]): list of playlists to reload  
* reload_timeout(1.0): timeout in seconds before playlist reload  
* reload_loop (0): number of times to repeat the reload tests (not including orignal playlist which is not reloaded)  
  
  

## Playlist modification  
  
The playlist file can be modified at any time.  
Objects are identified across playlist reloads through their `id` property.  
Root objects that are not present after reloading a playlist are removed from the mixer.  
  
A `sequence` object modified between two reloads is refreshed, except for its `start` field if sequence active.  
  
A `source` object shall have the same parent sequence between two reloads. Any modification on the object will only be taken into consideration when (re)loading the source.  
  
A `sourceURL` object is not tracked for modification, only evaluated when activating the parent `source` object.  
  
A `scene` object modified between two reloads is notified of each changed value.  
  
A `timer` object modified between two reloads is shut down and restarted. Consequently, `animation` objects are not tracked between reloads.  
  
A `transition` object may change between two reloads, but any modification on the object will only be taken into consideration when restarting the effect.  
  
  

## Playlist example  
  
The following is an example playlist using a sequence of two videos with a mix transition and an animated video area:  
  
Example
```
[  
 {"id": "seq1", "loop": -1, "start": 0,  "seq":  
  [  
   { "id": "V1", "src": [{"in": "s1.mp4"}], "start": 60, "stop": 80},  
   { "id": "V2", "src": [{"in": "s2.mp4"}], "stop": 100}  
  ],  
  "transition": { "dur": 1, "type": "mix"}  
 },  
 {"id": "scene1", "sources": ["seq1"]},  
 {"start": 0, "dur": 10, "keys": [0, 1], "anims":  
  [  
   {"values": [50, 0],  "targets": ["scene1@x", "scene1@y"]},  
   {"values": [0, 100],  "targets": ["scene1@width", "scene1@height"]}  
  ]  
 }  
]
```  
  
  

# Updates Format  
  
  
Updates can be sent to modify the playlist, rather than reloading the entire playlist.  
Updates are read from a separate file specified in `updates`, inactive by default.  
  

__Warning: The `updates` file is only read when modified _AFTER_ the initialization of the filter.__  
  
  
  
The `updates` file content shall be either a single JSON object or an array of JSON objects.  
The properties of these objects are:  
* skip: if true or 1, ignores the update, otherwise apply it  
* replace: string identifying the target replacement. Syntax is:  
  * ID@name: indicate property name of element with given ID to replace  
  * ID@name[idx]: indicate the index in the property name of element with given ID to replace  
* with: replacement value, must be of the same type as the target value.  
  
  
The following playlist elements of a playlist can be updated:  
* scene: all properties except `js` and `sources`  
* sequence: `start`, `stop`, `loop` and `transition` properties  
* timer: `start`, `stop`, `loop` and `dur` properties  
* transition: all properties  
  - for sequence transitions, most of these properties will only be updated at next reload  
  - for active scene transitions, whether these changes are applied right away depend on the transition module  
  
  
IDs cannot be updated.  
  
  
Example
```
[  
 {"replace": "scene1@x", "with": 20},  
 {"replace": "seq1@start", "with": "now"}  
 }  
]
```  
  
  

# Scene modules  
  

## Scene `clear`  
This scene clears the canvas area covered by the scene with a given color.   
  
The default clear color of the mixer is `black`.  
  
Options:  
* color ('none'): clear color  

## Scene `clip`  
This scene resets the canvas clipper or sets the canvas clipper to the scene area.  
  
The clipper is always axis-aligned (rotation and skew are ignored).  
  
Options:  
* reset (false): if set, reset clipper otherwise set it to scene position and size  

## Scene `shape`  
The default scene handler can be used to setup a shape, its outline and specify the fill and strike modes.  
Supported shapes include:  
- a variety of rectangles, ellipse and other polygons  
- custom paths specified from JS  
- text  
  
The color modes for shapes and outlines include:  
- texturing using data from input media streams (shape fill only)  
- texturing using local JPEG and PNG files (shape fill only)  
- solid color  
- linear and radial gradients  
  
The default scene is optimized to fallback to fast blit when no transformations are used on a straight rectangle shape.  
  
All options can be updated at run time.  
  
The module accepts 0, 1 or 2 sequences as input.  
  
Color replacement operations can be specified for base scenes using source videos by specifying the `replace` option. The replacement source is:  
- the image data if `img` is set, potentially altered using `keep_ar_rep`, `txmx_rep` and `cmx_rep` options  
- otherwise a linear gradient if `fill=linear` or a radial gradient if `fill=radial`  
  

## Text options   
  
Text can be loaded from file if `text[0]` is an existing local file.  
By default all lines are loaded. The number of loaded lines can be specified using `text[1]` as follows:  
* 0 or not present: all lines are loaded  
* N > 0: only keep the last N lines  
* N < 0: only keep the first N lines  
  
Text loaded from file will be refreshed whenever the file is modified.  
  
Predefined keywords can be used in input text, identified as `$KEYWORD$`. The following keywords (case insensitive) are defined:  
* time: replaced by UTC date  
* ltime: replaced by locale date  
* date: replaced by date (Y/M/D)  
* ldate: replaced by locale date (Y/M/D)  
* mtime: replaced by output media time   
* mtime_SRC: replaced by media time of input source `SRC`   
* cpu: replaced by current CPU usage of process  
* mem: replaced by current memory usage of process  
* version: replaced by GPAC version  
* fversion: replaced by GPAC full version  
  

## Custom paths  
  
Custom paths (shapes) can be created through JS code indicated in 'shape', either inline or through a file.  
The following GPAC JS modules are imported:  
 - `Sys` as `sys`  
 - All EVG as `evg`  
 - `os` form QuickJS  
  
See [https://doxygen.gpac.io]() for more information on EVG and Sys JS APIs.  
  
The code is exposed the scene as `this`. The variable `this.path` is created, representing an empty path.  
Example
```
"shape": "this.path.add_rectangle(0, 0, this.width, this.height); let el = new evg.Path().ellipse(0, 0, this.width, this.height/3); this.path.add_path(el);"
```  
  
The global variables and functions are available (c.f. `gpac -h avmix:global`):  
 * get_media_time(): return media time in seconds (float) of output  
 * get_media_time(SRC): get time of source with id `SRC`, return -4 if not found, -3 if not playing, -2 if in prefetch, -1 if timing not yet known, media time in seconds (float) otherwise  
 * current_utc_clock: current UTC time in ms  
 * video_time: output video time  
 * video_timescale: output video timescale  
 * video_width: output video width  
 * video_height: output video height  
  
If your path needs to be reevaluated on regular basis, set the value `this.reload` to the timeout to next reload, in milliseconds.  
  
Options:  
* rx (0): horizontal radius for rounded rect in percent of width, negative value will use `ry`  
* ry (0): vertical radius for rounded rect in percent of height, negative value will use `rx`  
* tl (true): top-left corner rounded  
* bl (true): bottom-left corner rounded  
* tr (true): top-right corner rounded  
* br (true): bottom-right corner rounded  
* rs (false): repeat texture horizontally  
* rt (false): repeat texture vertically  
* keep_ar (true): keep aspect ratio  
* pad_color ('black'): color to use for texture padding, use 'none' for transparent (always enforced if source is transparent). Warning: Not supported in GPU mode  
* txmx ([]): texture matrix  
* cmx ([]): color transform - all 20 coefficients must be set in order, i.e [Mrr, Mrg, Mrb, Mra, Tr, Mgr, Mgg ...]  
* line_width (0): line width in percent of width if positive, or absolute value if negative  
* line_color ('white'): line color, `linear` for linear gradient and `radial` for radial gradient  
* line_pos ('center'): line/shape positioning. Possible values are:  
  * center: line is centered around shape  
  * outside: line is outside the shape  
  * inside: line is inside the shape  
* line_dash ('plain'): line dashing mode. Possible values are:  
  * plain: no dash  
  * dash: predefined dash pattern is used  
  * dot:  predefined dot pattern is used  
  * dashdot:  predefined dash-dot pattern is used  
  * dashdashdot:  predefined dash-dash-dot pattern is used  
  * dashdotdot:  predefined dash-dot-dot pattern is used  
* dashes ([]): dash/dot pattern lengths for custom dashes (these will be multiplied by line size)  
* cap ('flat'): line end style. Possible values are:  
  * flat: flat end  
  * round: round end  
  * square: square end (extends limit compared to flat)  
  * triangle: triangle end  
* join ('miter'): line joint style. Possible values are:  
  * miter: miter join (straight lines)  
  * round: round join  
  * bevel: bevel join  
  * bevelmiter: bevel+miter join  
* miter_limit (2): miter limit for joint styles  
* dash_length (-1): length of path to outline, negative values mean full path  
* dash_offset (0): offset in path at which the outline starts  
* blit (true): use blit if possible, otherwise EVG texturing. If disabled, always use texturing  
* fill ('none'): fill color if used without sources, `linear` for linear gradient and `radial` for radial gradient  
* img: path to local image (JPG or PNG) to use as texture if without sources  
* alpha (1): global texture transparency  
* replace: if `img` or `fill` is set and shape is using source, replace source component by `img` component (`a`, `r`, `g` or `b`). If prefix `-` is set, replace by one minus the source component  
* shape ('rect'): shape type. Possible values are:  
  * rect: rounded rectangle  
  * square: square using smaller width/height value  
  * ellipse: ellipse  
  * circle: circle using smaller width/height value  
  * rhombus: axis-aligned rhombus  
  * text: force text mode even if text field is empty  
  * rects: same as rounded rectangle but use straight lines for corners  
  * other value: JS code for custom path creation, either string or local file name (dynamic reload possible)  
* grad_p ([]): gradient positions between 0 and 1  
* grad_c ([]): gradient colors for each position, as strings  
* grad_start ([]): start point for linear gradient or center point for radial gradient  
* grad_end ([]): end point for linear gradient or radius value for radial gradient  
* grad_focal ([]): focal point for radial gradient  
* grad_mode ('pad'): gradient mode. Possible values are:  
  * pad: color padding outside of gradient bounds  
  * spread: mirror gradient outside of bounds  
  * repeat: repeat gradient outside of bounds  
* text ([]): text lines (UTF-8 only). If not empty, force `shape=text`  
* font ([]): font name(s)  
* size (20): font size in percent of height (horizontal text), width (vertical text) or absolute value if negative  
* baseline ('alphabetic'): baseline position. Possible values are:  
  * alphabetic: alphabetic position of baseline  
  * top: baseline at top of EM Box  
  * hanging: reserved, _not implemented_  
  * middle: baseline at middle of EM Box  
  * ideograph: reserved, _not implemented_  
  * bottom: baseline at bottom of EM Box  
* align ('center'): horizontal text alignment. Possible values are:  
  * center: center of shape  
  * start: start of shape (left or right depending on text direction)  
  * end: end of shape (right or left depending on text direction)  
  * left: left of shape  
  * right: right of shape  
* spacing (0): line spacing in percent of height (horizontal text), width (vertical text) or absolute value if negative  
* bold (false): use bold version of font  
* italic (false): use italic version of font  
* underline (false): underline text  
* vertical (false): draw text vertically  
* flip (false): flip text vertically  
* extend (0): maximum text width in percent of width (for horizontal) or height (for vertical)  
* keep_ar_rep (true): same as `keep_ar`, applies to local image in replace mode  
* txmx_rep ([]): same as `txmx`, applies to local image in replace mode  
* cmx_rep ([]): same as `cmx`, applies to local image in replace mode  

# Transition modules  
  

## Transition `gltrans` - GPU only  
This transition module wraps gl-transitions, see https://gl-transitions.com/  
Options:  
* fx: effect name for built-in effects, or path to gl-transition GLSL file  

## Transition `swipe` - software/GPU  
This transition performs simple 2D affine transformations for source videos transitions, with configurable effect origin  
Options:  
* from ('left'): direction of video 2 entry. Possible values are:  
  * left: from left to right edges  
  * right: from right to left edges  
  * top: from top to bottom edges  
  * bottom: from bottom to top edges  
  * topleft: from top-left to bottom-right corners  
  * topright: from top-right to bottom-left corners  
  * bottomleft: from bottom-left to top-right corners  
  * bottomright: from bottom-right to top-left corners  
  
* mode ('slide'): how video 2 entry impacts video 1. Possible values are:  
  * slide: video 1 position is not modified  
  * push: video 2 pushes video 1 away  
  * squeeze: video 2 squeezes video 1 along opposite edge  
  * grow: video 2 size increases, video 1 not modified  
  * swap: video 2 size increases, video 1 size decreases  
  

## Transition `mix` - software/GPU  
This transition performs cross-fade of source videos  

## Transition `fade` - software/GPU  
This transition performs fade to color of source videos  
Options:  
* color ('black'): color to fade to  

## Transition `wipe` - software/GPU  
This transition performs cross-fade of source videos  
  
  

# Options    
  
<a id="pl">__pl__</a> (str, default: _avmix.json_): local playlist file to load  
<a id="live">__live__</a> (bool, default: _true_): live mode (see filter help)  
<a id="gpu">__gpu__</a> (enum, default: _off_): enable GPU usage  
  * off: no GPU  
  * mix: only render textured path to GPU, use software rasterizer for the outlines, solid fills and gradients  
  * all: try to use GPU for everything  
  
<a id="thread">__thread__</a> (sint, default: _-1_): use threads for software rasterizer (-1 for all available cores)  
<a id="lwait">__lwait__</a> (uint, default: _1000_): timeout in ms before considering no signal is present  
<a id="ltimeout">__ltimeout__</a> (uint, default: _4000_): timeout in ms before restarting child processes (see filter help)  
<a id="maxdur">__maxdur__</a> (dbl, default: _0_): run for given seconds and exit, will not abort if 0 (used for live mode tests)  
<a id="updates">__updates__</a> (str): local JSON files for playlist updates  
<a id="vsize">__vsize__</a> (v2d, default: _1920x1080_): output video size  
<a id="fps">__fps__</a> (frac, default: _25_): output video frame rate  
<a id="pfmt">__pfmt__</a> (pfmt, default: _yuv_): output pixel format. Use `rgba` in GPU mode to force alpha channel  
<a id="dynpfmt">__dynpfmt__</a> (enum, default: _init_): allow dynamic change of output pixel format in software mode  
  * off: pixel format is forced to desired value  
  * init: pixel format is forced to format of fullscreen input in first generated frame  
  * all: pixel format changes each time a full-screen input pid at same resolution is used  
  
<a id="sr">__sr__</a> (uint, default: _44100_): output audio sample rate  
<a id="ch">__ch__</a> (uint, default: _2_): number of output audio channels  
<a id="afmt">__afmt__</a> (afmt, default: _s16_): output audio format (only s16, s32, flt and dbl are supported)  
<a id="alen">__alen__</a> (uint, default: _1024_): default number of samples per frame  
  
