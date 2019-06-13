[**HOME**](Home) » [**Filters**](Filters) » Core Options
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->
# GPAC Core Options
libgpac core options:  
__-noprog__ (boolean):                   disable progress messages  
__-quiet__ (boolean):                    disable all messages, including errors  
__-strict-error__ __-se__ (boolean):     exit after the first error is reported  
__-store-dir__ (string):                 set storage directory  
__-mod-dirs__ (string list):             set module directories  
__-ifce__ (string):                      set default multicast interface through interface IP address  
__-lang__ (string):                      set preferred language  
__-cfg__ __-opt__ (string):              set configuration file value. The string parameter can be formatted as:  
	* `section:key=val`: set the key to a new value  
	* `section:key=null`, `section:key`: remove the key  
	* `section:*=null`: remove the section  
  
__-no-save__ (boolean):                  discard any changes made to the config file upon exit  
__-mod-reload__ (boolean):               unload / reload module shared libs when no longer used  
__-for-test__ (boolean):                 disable all creation/modif dates and GPAC versions in files  
__-cache__ (string):                     cache directory location  
__-proxy-on__ (boolean):                 enable HTTP proxy  
__-proxy-name__ (string):                set HTTP proxy address  
__-proxy-port__ (int, default: __80__):  set HTTP proxy port  
__-maxrate__ (int):                      set max HTTP download rate in bits per sec. 0 means unlimited  
__-no-cache__ (boolean):                 disable HTTP caching  
__-offline-cache__ (boolean):            enable offline HTTP caching (no revalidation of existing resource in cache)  
__-clean-cache__ (string):               indicate if HTTP cache should be clean upon launch/exit  
__-cache-size__ (int, default: __100M__): specify cache size in bytes  
__-head-timeout__ (int, default: __5000__): set HTTP head request timeout in milliseconds  
__-req-timeout__ (int, default: __20000__): set HTTP/RTSP request timeout in milliseconds  
__-broken-cert__ (boolean):              enable accepting broken SSL certificates  
__-user-agent__ __-ua__ (string):        set user agent name for HTTP/RTSP  
__-user-profileid__ __-upid__ (string):  set user profile ID (through __X-UserProfileID__ entity header)  
__-user-profile__ __-up__ (string):      set user profile filename. Content of file is appended as body to HEAD/GET requests  
__-query-string__ (string):              insert query string (without ?) to URL on requests  
__-dbg-edges__ (boolean):                log edges status in filter graph before dijkstra resolution (for debug). Edges are logged as edge_source(status, weight, src_cap_idx, dst_cap_idx)  
__-no-block__ (boolean):                 disable blocking mode of filters  
__-no-reg__ (boolean):                   disable regulation (no sleep) in session  
__-no-reassign__ (boolean):              disable source filter reassignment in pid graph resolution  
__-sched__ (string, default: __free__, values: _free|lock|flock|freex|direct_): set scheduler mode. Possible modes are:  
	* free: lock-free queues except for task list (default)  
	* lock: mutexes for queues when several threads  
	* freex: lock-free queues including for task lists (experimental)  
	* flock: mutexes for queues even when no thread (debug mode)  
	* direct: no threads and direct dispatch of tasks whenever possible (debug mode)  
  
__-max-chain__ (int, default: __6__):    set maximum chain length when resolving filter links.Default value covers for ([in ->] demux -> reframe -> decode -> encode -> reframe -> mux [-> out]. Filter chains loaded for adaptation (eg pixel format change) are loaded after the link resolution. Setting the value to 0 disables dynamic link resolution. You will have to specify the entire chain manually  
__-max-sleep__ (int, default: __50__):   set maximum sleep time slot in milliseconds when regulation is enabled  
__-threads__ (int):                      set N extra thread for the session. -1 means use all available cores  
__-no-probe__ (boolean):                 disable data probing on sources and relies on extension (faster load but more error-prone)  
__-blacklist__ (string):                 blacklist the filters listed in the given string (comma-seperated list)  
__-no-graph-cache__ (boolean):           disable internal caching of filter graph connections. If disabled, the graph will be recomputed at each link resolution (less memory ungry but slower)  
__-switch-vres__ (boolean):              select smallest video resolution larger than scene size, otherwise use current video resolution  
__-hwvmem__ (int, default: __auto__, values: _auto|always|never_): specify (2D rendering only) memory type of main video backbuffer. Depending on the scene type, this may drastically change the playback speed. Possible values are:  
	* always: always on hardware  
	* never: always on system memory  
	* auto: selected by GPAC based on content type (graphics or video)  
  
__-pref-yuv4cc__ (string):               set prefered YUV 4CC for overlays (used by DirectX only)  
__-offscreen-yuv__ (boolean):            indicate if offscreen yuv->rgb is enabled. can be set to false to force disabling  
__-overlay-color-key__ (string):         color to use for overlay keying, hex format  
__-gl-offscreen__ (string, values: _Window|VisibleWindow|Pixmap|PBuffer_): openGL mode for offscreen rendering.  
	* Window: a hidden window is used to perform offscreen rendering. Depending on your video driver and X11 configuration, this may not work  
	* VisibleWindow: a visible window is used to perform offscreen rendering. This can be usefull while debugging  
	* Pixmap: an X11 Pixmap is used to perform offscreen rendering. Depending on your video driver and X11 configuration, this may not work and can even crash the player  
	* PBuffer: use opengl PBuffers for drawing, not always supported  
  
__-gl-bits-comp__ (int, default: __8__): number of bits per color component in openGL  
__-gl-bits-depth__ (int, default: __16__): number of bits for depth buffer in openGL  
__-gl-doublebuf__ (boolean, default: __yes__): enable openGL double buffering  
__-sdl-defer__ (boolean):                use defer rendering for SDL  
__-no-colorkey__ (boolean):              disable color keying at the video output level  
__-video-output__ (string):              indicate the name of the video output module to use  
__-audio-output__ (string):              indicate the name of the audio output module to use  
__-alsa-devname__ (string):              set ALSA dev name  
__-force-alsarate__ (int):               force ALSA and OSS output sample rate  
__-ds-disable-notif__ (boolean):         disable DirectSound audio buffer notifications when supported  
__-font-reader__ (string):               indicate name of font reader module  
__-font-dirs__ (string):                 indicate comma-separated list of directories to scan for fonts  
__-rescan-fonts__ (boolean):             indicate the font directory must be rescanned  
__-rmt__ (boolean):                      enable profiling through [Remotery](https://github.com/Celtoys/Remotery). A copy of Remotery visualizer is in gpac/share/vis, usually installed in /usr/share/gpac/vis or Program Files/GPAC/vis  
__-rmt-port__ (int, default: __17815__): set remotery port  
__-rmt-reuse__ (boolean):                allow remotery to reuse port  
__-rmt-localhost__ (boolean):            make remotery only accepts localhost connection  
__-rmt-sleep__ (int, default: __10__):   set remotery sleep (ms) between server updates  
__-rmt-nmsg__ (int, default: __10__):    set remotery number of messages per update  
__-rmt-qsize__ (int, default: __131072__): set remotery message queue size in bytes  
__-rmt-log__ (boolean):                  redirect logs to remotery (experimental, usually not well handled by browser)  
__-rmt-ogl__ (boolean):                  make remotery sample opengl calls  
