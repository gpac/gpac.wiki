[**HOME**](Home) » [**Filters**](Filters) » Core Options
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->
# GPAC Core Options
libgpac core options:  
<a id="noprog">__-noprog__</a> (boolean)  
Disable progress messages.  
<a id="quiet">__-quiet__</a> (boolean)  
Disable all messages, including errors.  
<a id="strict-error">__-strict-error__</a> __-se__ (boolean)  
Exit after the first error is reported.  
<a id="store-dir">__-store-dir__</a> (string)  
Set storage directory.  
<a id="mod-dirs">__-mod-dirs__</a> (string list)  
Set module directories.  
<a id="ifce">__-ifce__</a> (string)  
Set   default multicast interface through interface IP address.  
<a id="lang">__-lang__</a> (string)  
Set   preferred language.  
<a id="cfg">__-cfg__</a> __-opt__ (string)  
Set configuration file value. The string parameter can be formatted as:  
* `section:key=val`: set the key to a new value  
* `section:key=null`, `section:key`: remove the key  
* `section:*=null`: remove the section.  
  
<a id="no-save">__-no-save__</a> (boolean)  
Discard any changes made to the config file upon exit.  
<a id="mod-reload">__-mod-reload__</a> (boolean)  
Unload / reload module shared libs when no longer used.  
<a id="for-test">__-for-test__</a> (boolean)  
Disable all creation/modif dates and GPAC versions in files.  
<a id="cache">__-cache__</a> (string)  
Cache directory location.  
<a id="proxy-on">__-proxy-on__</a> (boolean)  
Enable HTTP proxy.  
<a id="proxy-name">__-proxy-name__</a> (string)  
Set HTTP proxy address.  
<a id="proxy-port">__-proxy-port__</a> (int, default: __80__)  
Set HTTP proxy port.  
<a id="maxrate">__-maxrate__</a> (int)  
Set max HTTP download rate in bits per sec. 0 means unlimited.  
<a id="no-cache">__-no-cache__</a> (boolean)  
Disable HTTP caching.  
<a id="offline-cache">__-offline-cache__</a> (boolean)  
Enable offline HTTP caching (no revalidation of existing resource in cache).  
<a id="clean-cache">__-clean-cache__</a> (string)  
Indicate if HTTP cache should be clean upon launch/exit.  
<a id="cache-size">__-cache-size__</a> (int, default: __100M__)  
Specify cache size in bytes.  
<a id="head-timeout">__-head-timeout__</a> (int, default: __5000__)  
Set HTTP head request timeout in milliseconds.  
<a id="req-timeout">__-req-timeout__</a> (int, default: __20000__)  
Set HTTP/RTSP request timeout in milliseconds.  
<a id="broken-cert">__-broken-cert__</a> (boolean)  
Enable accepting broken SSL certificates.  
<a id="user-agent">__-user-agent__</a> __-ua__ (string)  
Set user agent name for HTTP/RTSP.  
<a id="user-profileid">__-user-profileid__</a> __-upid__ (string)  
Set user profile ID (through __X-UserProfileID__ entity header).  
<a id="user-profile">__-user-profile__</a> __-up__ (string)  
Set user profile filename. Content of file is appended as body to HEAD/GET requests.  
<a id="query-string">__-query-string__</a> (string)  
Insert query string (without `?`) to URL on requests.  
<a id="dbg-edges">__-dbg-edges__</a> (boolean)  
Log edges status in filter graph before dijkstra resolution (for debug). Edges are logged as edge_source(status, weight, src_cap_idx, dst_cap_idx).  
<a id="no-block">__-no-block__</a> (boolean)  
Disable blocking mode of filters.  
<a id="no-reg">__-no-reg__</a> (boolean)  
Disable regulation (no sleep) in session.  
<a id="no-reassign">__-no-reassign__</a> (boolean)  
Disable source filter reassignment in pid graph resolution.  
<a id="sched">__-sched__</a> (Enum, default: __free__)  
Set scheduler mode. Possible modes are:  
* free: lock-free queues except for task list (default)  
* lock: mutexes for queues when several threads  
* freex: lock-free queues including for task lists (experimental)  
* flock: mutexes for queues even when no thread (debug mode)  
* direct: no threads and direct dispatch of tasks whenever possible (debug mode).  
  
<a id="max-chain">__-max-chain__</a> (int, default: __6__)  
Set maximum chain length when resolving filter links. Default value covers for _[ in -> ] demux -> reframe -> decode -> encode -> reframe -> mux [ -> out]_. Filter chains loaded for adaptation (eg pixel format change) are loaded after the link resolution. Setting the value to 0 disables dynamic link resolution. You will have to specify the entire chain manually.  
<a id="max-sleep">__-max-sleep__</a> (int, default: __50__)  
Set maximum sleep time slot in milliseconds when regulation is enabled.  
<a id="threads">__-threads__</a> (int)  
Set N extra thread for the session. -1 means use all available cores.  
<a id="no-probe">__-no-probe__</a> (boolean)  
Disable data probing on sources and relies on extension (faster load but more error-prone).  
<a id="blacklist">__-blacklist__</a> (string)  
Blacklist the filters listed in the given string (comma-seperated list).  
<a id="no-graph-cache">__-no-graph-cache__</a> (boolean)  
Disable internal caching of filter graph connections. If disabled, the graph will be recomputed at each link resolution (less memory ungry but slower).  
<a id="switch-vres">__-switch-vres__</a> (boolean)  
Select smallest video resolution larger than scene size, otherwise use current video resolution.  
<a id="hwvmem">__-hwvmem__</a> (Enum, default: __auto__)  
Specify (2D rendering only) memory type of main video backbuffer. Depending on the scene type, this may drastically change the playback speed. Possible values are:  
* always: always on hardware  
* never: always on system memory  
* auto: selected by GPAC based on content type (graphics or video).  
  
<a id="pref-yuv4cc">__-pref-yuv4cc__</a> (string)  
Set prefered YUV 4CC for overlays (used by DirectX only).  
<a id="offscreen-yuv">__-offscreen-yuv__</a> (boolean)  
Indicate if offscreen yuv->rgb is enabled. can be set to false to force disabling.  
<a id="overlay-color-key">__-overlay-color-key__</a> (string)  
Color to use for overlay keying, hex format.  
<a id="gl-offscreen">__-gl-offscreen__</a> (Enum, default: __Window__)  
OpenGL mode for offscreen rendering (will soon be deprecated).  
* Window: a hidden window is used to perform offscreen rendering. Depending on your video driver and X11 configuration, this may not work  
* VisibleWindow: a visible window is used to perform offscreen rendering. This can be usefull while debugging  
* Pixmap: an X11 Pixmap is used to perform offscreen rendering. Depending on your video driver and X11 configuration, this may not work and can even crash the player  
* PBuffer: use opengl PBuffers for drawing, not always supported.  
  
<a id="gl-bits-comp">__-gl-bits-comp__</a> (int, default: __8__)  
Number of bits per color component in openGL.  
<a id="gl-bits-depth">__-gl-bits-depth__</a> (int, default: __16__)  
Number of bits for depth buffer in openGL.  
<a id="gl-doublebuf">__-gl-doublebuf__</a> (boolean, default: __yes__)  
Enable openGL double buffering.  
<a id="sdl-defer">__-sdl-defer__</a> (boolean)  
Use defer rendering for SDL.  
<a id="no-colorkey">__-no-colorkey__</a> (boolean)  
Disable color keying at the video output level.  
<a id="video-output">__-video-output__</a> (string)  
Indicate the name of the video output module to use.  
<a id="audio-output">__-audio-output__</a> (string)  
Indicate the name of the audio output module to use.  
<a id="alsa-devname">__-alsa-devname__</a> (string)  
Set ALSA dev name.  
<a id="force-alsarate">__-force-alsarate__</a> (int)  
Force ALSA and OSS output sample rate.  
<a id="ds-disable-notif">__-ds-disable-notif__</a> (boolean)  
Disable DirectSound audio buffer notifications when supported.  
<a id="font-reader">__-font-reader__</a> (string)  
Indicate name of font reader module.  
<a id="font-dirs">__-font-dirs__</a> (string)  
Indicate comma-separated list of directories to scan for fonts.  
<a id="rescan-fonts">__-rescan-fonts__</a> (boolean)  
Indicate the font directory must be rescanned.  
<a id="rmt">__-rmt__</a> (boolean)  
Enable profiling through [Remotery](https://github.com/Celtoys/Remotery). A copy of Remotery visualizer is in gpac/share/vis, usually installed in _/usr/share/gpac/vis_ or _Program Files/GPAC/vis_.  
<a id="rmt-port">__-rmt-port__</a> (int, default: __17815__)  
Set remotery port.  
<a id="rmt-reuse">__-rmt-reuse__</a> (boolean)  
Allow remotery to reuse port.  
<a id="rmt-localhost">__-rmt-localhost__</a> (boolean)  
Make remotery only accepts localhost connection.  
<a id="rmt-sleep">__-rmt-sleep__</a> (int, default: __10__)  
Set remotery sleep (ms) between server updates.  
<a id="rmt-nmsg">__-rmt-nmsg__</a> (int, default: __10__)  
Set remotery number of messages per update.  
<a id="rmt-qsize">__-rmt-qsize__</a> (int, default: __131072__)  
Set remotery message queue size in bytes.  
<a id="rmt-log">__-rmt-log__</a> (boolean)  
Redirect logs to remotery (experimental, usually not well handled by browser).  
<a id="rmt-ogl">__-rmt-ogl__</a> (boolean)  
Make remotery sample opengl calls.  
