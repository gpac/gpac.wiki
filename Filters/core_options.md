[**HOME**](Home) » [**Filters**](Filters) » Core Options
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->
# GPAC Core Options
libgpac core options:  
[32m-noprog[0m (boolean):                       disable progress messages
[32m-quiet[0m (boolean):                        disable all messages, including errors
[32m-strict-error[0m [32m-se[0m (boolean):             exit after the first error is reported
[32m-store-dir[0m (string):                     set storage directory
[32m-mod-dirs[0m (string list):                 set module directories
[32m-ifce[0m (string):                          set default multicast interface through interface IP address
[32m-lang[0m (string):                          set preferred language
[32m-cfg[0m [32m-opt[0m (string):                      set configuration file value. The string parameter can be formatted as:
	* [33m`section:key=val`[0m: set the key to a new value
	* [33m`section:key=null`, `section:key`[0m: remove the key
	* [33m`section:*=null`[0m: remove the section
[32m-no-save[0m (boolean):                      discard any changes made to the config file upon exit
[32m-mod-reload[0m (boolean):                   unload / reload module shared libs when no longer used
[32m-for-test[0m (boolean):                     disable all creation/modif dates and GPAC versions in files
[32m-cache[0m (string):                         cache directory location
[32m-proxy-on[0m (boolean):                     enable HTTP proxy
[32m-proxy-name[0m (string):                    set HTTP proxy address
[32m-proxy-port[0m (int, default: [1m80[0m):          set HTTP proxy port
[32m-maxrate[0m (int):                          set max HTTP download rate in bits per sec. 0 means unlimited
[32m-no-cache[0m (boolean):                     disable HTTP caching
[32m-offline-cache[0m (boolean):                enable offline HTTP caching (no revalidation of existing resource in cache)
[32m-clean-cache[0m (string):                   indicate if HTTP cache should be clean upon launch/exit
[32m-cache-size[0m (int, default: [1m100M[0m):        specify cache size in bytes
[32m-head-timeout[0m (int, default: [1m5000[0m):      set HTTP head request timeout in milliseconds
[32m-req-timeout[0m (int, default: [1m20000[0m):      set HTTP/RTSP request timeout in milliseconds
[32m-broken-cert[0m (boolean):                  enable accepting broken SSL certificates
[32m-user-agent[0m [32m-ua[0m (string):                set user agent name for HTTP/RTSP
[32m-user-profileid[0m [32m-upid[0m (string):          set user profile ID (through [1mX-UserProfileID[0m entity header)
[32m-user-profile[0m [32m-up[0m (string):              set user profile filename. Content of file is appended as body to HEAD/GET requests
[32m-query-string[0m (string):                  insert query string (without [33m[3m?[0m) to URL on requests
[32m-dbg-edges[0m (boolean):                    log edges status in filter graph before dijkstra resolution (for debug). Edges are logged as edge_source(status, weight, src_cap_idx, dst_cap_idx)
[32m-no-block[0m (boolean):                     disable blocking mode of filters
[32m-no-reg[0m (boolean):                       disable regulation (no sleep) in session
[32m-no-reassign[0m (boolean):                  disable source filter reassignment in pid graph resolution
[32m-sched[0m (Enum, default: [1mfree[0m):            set scheduler mode
	* [33mfree[0m: lock-free queues except for task list (default)
	* [33mlock[0m: mutexes for queues when several threads
	* [33mfreex[0m: lock-free queues including for task lists (experimental)
	* [33mflock[0m: mutexes for queues even when no thread (debug mode)
	* [33mdirect[0m: no threads and direct dispatch of tasks whenever possible (debug mode)
[32m-max-chain[0m (int, default: [1m6[0m):            set maximum chain length when resolving filter links. Default value covers for [3m[ in -> ] demux -> reframe -> decode -> encode -> reframe -> mux [ -> out][0m. Filter chains loaded for adaptation (eg pixel format change) are loaded after the link resolution. Setting the value to 0 disables dynamic link resolution. You will have to specify the entire chain manually
[32m-max-sleep[0m (int, default: [1m50[0m):           set maximum sleep time slot in milliseconds when regulation is enabled
[32m-threads[0m (int):                          set N extra thread for the session. -1 means use all available cores
[32m-no-probe[0m (boolean):                     disable data probing on sources and relies on extension (faster load but more error-prone)
[32m-blacklist[0m (string):                     blacklist the filters listed in the given string (comma-seperated list)
[32m-no-graph-cache[0m (boolean):               disable internal caching of filter graph connections. If disabled, the graph will be recomputed at each link resolution (less memory ungry but slower)
[32m-switch-vres[0m (boolean):                  select smallest video resolution larger than scene size, otherwise use current video resolution
[32m-hwvmem[0m (Enum, default: [1mauto[0m):           specify (2D rendering only) memory type of main video backbuffer. Depending on the scene type, this may drastically change the playback speed.
	* [33malways[0m: always on hardware
	* [33mnever[0m: always on system memory
	* [33mauto[0m: selected by GPAC based on content type (graphics or video)
[32m-pref-yuv4cc[0m (string):                   set prefered YUV 4CC for overlays (used by DirectX only)
[32m-offscreen-yuv[0m (boolean):                indicate if offscreen yuv->rgb is enabled. can be set to false to force disabling
[32m-overlay-color-key[0m (string):             color to use for overlay keying, hex format
[32m-gl-offscreen[0m (Enum, default: [1mWindow[0m):   openGL mode for offscreen rendering (will soon be deprecated).
	* [33mWindow[0m: a hidden window is used to perform offscreen rendering. Depending on your video driver and X11 configuration, this may not work
	* [33mVisibleWindow[0m: a visible window is used to perform offscreen rendering. This can be usefull while debugging
	* [33mPixmap[0m: an X11 Pixmap is used to perform offscreen rendering. Depending on your video driver and X11 configuration, this may not work and can even crash the player
	* [33mPBuffer[0m: use opengl PBuffers for drawing, not always supported
[32m-gl-bits-comp[0m (int, default: [1m8[0m):         number of bits per color component in openGL
[32m-gl-bits-depth[0m (int, default: [1m16[0m):       number of bits for depth buffer in openGL
[32m-gl-doublebuf[0m (boolean, default: [1myes[0m):   enable openGL double buffering
[32m-sdl-defer[0m (boolean):                    use defer rendering for SDL
[32m-no-colorkey[0m (boolean):                  disable color keying at the video output level
[32m-video-output[0m (string):                  indicate the name of the video output module to use
[32m-audio-output[0m (string):                  indicate the name of the audio output module to use
[32m-alsa-devname[0m (string):                  set ALSA dev name
[32m-force-alsarate[0m (int):                   force ALSA and OSS output sample rate
[32m-ds-disable-notif[0m (boolean):             disable DirectSound audio buffer notifications when supported
[32m-font-reader[0m (string):                   indicate name of font reader module
[32m-font-dirs[0m (string):                     indicate comma-separated list of directories to scan for fonts
[32m-rescan-fonts[0m (boolean):                 indicate the font directory must be rescanned
[32m-rmt[0m (boolean):                          enable profiling through [Remotery](https://github.com/Celtoys/Remotery). A copy of Remotery visualizer is in gpac/share/vis, usually installed in [3m/usr/share/gpac/vis[0m or [3mProgram Files/GPAC/vis[0m
[32m-rmt-port[0m (int, default: [1m17815[0m):         set remotery port
[32m-rmt-reuse[0m (boolean):                    allow remotery to reuse port
[32m-rmt-localhost[0m (boolean):                make remotery only accepts localhost connection
[32m-rmt-sleep[0m (int, default: [1m10[0m):           set remotery sleep (ms) between server updates
[32m-rmt-nmsg[0m (int, default: [1m10[0m):            set remotery number of messages per update
[32m-rmt-qsize[0m (int, default: [1m131072[0m):       set remotery message queue size in bytes
[32m-rmt-log[0m (boolean):                      redirect logs to remotery (experimental, usually not well handled by browser)
[32m-rmt-ogl[0m (boolean):                      make remotery sample opengl calls
