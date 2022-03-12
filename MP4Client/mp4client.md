[**HOME**](Home) » MP4Client  
<!-- automatically generated - do not edit, patch gpac/applications/mp4client/main.c -->
Usage: MP4Client [options] [filename]  

# General  
  
The player accepts any URL supported by GPAC.  
Specific URLs shortcuts are available, see [GPAC Compositor (gpac -h compositor)](compositor)  
  
__Warning: MP4Client is being deprecated, use `gpac -play URL`, `gpac -gui URL` or `gpac -mp4c URL`.__  
  
Version: 2.1-DEV  
(c) 2000-2022 Telecom Paris distributed under LGPL v2.1+ - http://gpac.io  
  
Please cite our work in your research:  
	GPAC Filters: https://doi.org/10.1145/3339825.3394929  
	GPAC: https://doi.org/10.1145/1291233.1291452  
  
For more info on GPAC configuration, use `gpac ` [-h](gpac_general/#h) `bin`    
    

# Options    
  
    
<a id="mem-track">__-mem-track__</a>: enable memory tracker  
<a id="mem-track-stack">__-mem-track-stack__</a>: enable memory tracker with stack dumping  
<a id="rti">__-rti__</a> (string): log run-time info (FPS, CPU, Mem usage) to given file  
<a id="rtix">__-rtix__</a> (string): same as -rti but driven by GPAC logs  
<a id="size">__-size__</a> (string): specify visual size WxH. If not set, scene size or video size is used  
<a id="rti-refresh">__-rti-refresh__</a> (int): set refresh time in ms between two runt-time counters queries (default is 200)  
<a id="no-thread">__-no-thread__</a>: disable thread usage (except for depending on driver audio)  
<a id="no-audio">__-no-audio__</a>: disable audio  
<a id="pause">__-pause__</a>:  pause at first frame  
<a id="play-from">__-play-from__</a> (number): start playback from given time in seconds in media  
<a id="speed">__-speed__</a> (number): start playback wit given speed  
<a id="loop">__-loop__</a>:    loop playback  
<a id="fs">__-fs__</a>:        start in fullscreen mode  
<a id="exit">__-exit__</a>:    exit when presentation is over  
<a id="run-for">__-run-for__</a>: run for indicated time in seconds and exits  
<a id="service">__-service__</a> (int): auto-tune to given service ID in a multiplex  
<a id="no-save">__-no-save__</a>: do not save configuration file on exit  
<a id="no-addon">__-no-addon__</a>: disable automatic loading of media addons declared in source URL  
<a id="gui">__-gui__</a>:      start in GUI mode. The GUI is indicated in the [configuration](core_config) file _[General]StartupFile_  
<a id="p">__-p__</a> (string): use indicated profile for the global GPAC config. If not found, config file is created. If a file path is indicated, this will load profile from that file. Otherwise, this will create a directory of the specified name and store new config there. Reserved name `0` means a new profile, not stored to disk. Works using -p=NAME or -p NAME  
<a id="stats">__-stats__</a>:  dump filter session stats after playback  
<a id="graph">__-graph__</a>:  dump filter session graph after playback  
<a id="nk">__-nk__</a>:        disable keyboard interaction  
<a id="h">__-h__</a>,__-help__: show this help. Use `-hx` to show expert help  
<a id="hc">__-hc__</a>:        show libgpac core options  
<a id="hr">__-hr__</a>:        show runtime options when keyboard interaction is enabled  

# MP4Client runtime commands  
  
## Prompt Interaction  
The following keys are used for prompt interaction:  
__q:__ quit  
__X:__ kill  
__r:__ reload current presentation  
__o:__ connect to the specified URL  
__O:__ connect to the specified playlist  
__N:__ switch to the next URL in the playlist. Also works with `\n`  
__P:__ jump to a given number ahead in the playlist  
__D:__ disconnect the current presentation  
__G:__ select object or service ID  
__p:__ play/pause the presentation  
__s:__ step one frame ahead  
__z:__ seek into presentation by percentage  
__T:__ seek into presentation by time  
__t:__ print current timing  
__u:__ send a command (BIFS or LASeR) to the main scene  
__e:__ evaluate JavaScript code in the main scene  
__Z:__ dump current output frame to PNG  
__w:__ view world info  
__v:__ view list of active media objects in scene  
__i:__ view Object Descriptor info (by ID)  
__j:__ view Object Descriptor info (by number)  
__b:__ view media objects timing and buffering info  
__m:__ view media objects buffering and memory info  
__d:__ dump scene graph  
__k:__ turn stress mode on/off  
__n:__ change navigation mode  
__x:__ reset to last active viewpoint  
__3:__ switch OpenGL on or off for 2D scenes  
__4:__ force 4/3 Aspect Ratio  
__5:__ force 16/9 Aspect Ratio  
__6:__ force no Aspect Ratio (always fill screen)  
__7:__ force original Aspect Ratio (default)  
__H:__ set HTTP max download rate  
__E:__ force reload of compositor options  
__L:__ change to new log tool/level. CF MP4Client usage for possible values  
__R:__ toggle run-time info display in window title bar on/off  
__F:__ toggle displaying of FPS in stderr on/off  
__f:__ print filter session stats  
__g:__ print filter session graph  
__h:__ print this message  
__M:__ specify video cache memory for 2D objects __! experimental !__  
  
## Content interaction  
It is possible to interact with content (interactive or not) using mouse and keyboard.  
The following commands are available:  
TODO  
  
