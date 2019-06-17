[**HOME**](Home) » [**Filters**](Filters) » Logging System
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->
# GPAC Log System
libgpac logs options:  
[32m-noprog[0m (boolean):                       disable progress messages
[32m-quiet[0m (boolean):                        disable all messages, including errors
[32m-log-file[0m [32m-lf[0m (string):                  set output log file
[32m-log-clock[0m [32m-lc[0m (boolean):                log time in micro sec since start time of GPAC before each log line
[32m-log-utc[0m [32m-lu[0m (boolean):                  log UTC time in ms before each log line
[32m-logs[0m (string):                          set log tools and levels.  
  
You can independently log different tools involved in a session.
log_args is formatted as a ':'-separated list of [33m[3mtoolX[:toolZ]@levelX[0m
[33m[3mlevelX[0m can be one of:
	* [33mquiet[0m: skip logs
	* [33merror[0m: logs only error messages
	* [33mwarning[0m: logs error+warning messages
	* [33minfo[0m: logs error+warning+info messages
	* [33mdebug[0m: logs all messages
[33m[3mtoolX[0m can be one of:
	* [33mcore[0m: libgpac core
	* [33mcoding[0m: bitstream formats (audio, video, scene)
	* [33mcontainer[0m: container formats (ISO File, MPEG-2 TS, AVI, ...)
	* [33mnetwork[0m: network data exept RTP trafic
	* [33mrtp[0m: rtp trafic
	* [33mauthor[0m: authoring tools (hint, import, export)
	* [33msync[0m: terminal sync layer
	* [33mcodec[0m: terminal codec messages
	* [33mparser[0m: scene parsers (svg, xmt, bt) and other
	* [33mmedia[0m: terminal media object management
	* [33mscene[0m: scene graph and scene manager
	* [33mscript[0m: scripting engine messages
	* [33minteract[0m: interaction engine (events, scripts, etc)
	* [33msmil[0m: SMIL timing engine
	* [33mcompose[0m: composition engine (2D, 3D, etc)
	* [33mmmio[0m: Audio/Video HW I/O management
	* [33mrti[0m: various run-time stats
	* [33mcache[0m: HTTP cache subsystem
	* [33maudio[0m: Audio renderer and mixers
	* [33mmem[0m: GPAC memory tracker
	* [33mdash[0m: HTTP streaming logs
	* [33mmodule[0m: GPAC modules (av out, font engine, 2D rasterizer)
	* [33mfilter[0m: filters debugging
	* [33msched[0m: filter session scheduler debugging
	* [33mmutex[0m: log all mutex calls
	* [33mall[0m: all tools logged - other tools can be specified afterwards.  
The special keyword [33m[3mncl[0m can be set to disable color logs.  
The special keyword [33m[3mstrict[0m can be set to exit at first error.  
[33mExample:
-logs all@info:dash@debug:ncl[0m
This moves all log to info level, dash to debug level and disable color logs
