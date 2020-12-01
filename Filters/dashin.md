[**HOME**](Home) » [**Filters**](Filters) » MPEG-DASH and HLS client
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# MPEG-DASH and HLS client  
  
Register name used to load filter: __dashin__  
This filter may be automatically loaded during graph resolution.  
This filter requires the graph resolver to be activated.  
  
This filter reads MPEG-DASH, HLS and MS Smooth (on demand only for now) manifests and produces media PIDs and frames.  
  

# Options    
  
<a id="auto_switch">__auto_switch__</a> (uint, default: _0_): switch quality every N segments, disabled if 0  
<a id="segstore">__segstore__</a> (enum, default: _mem_): enable file caching  
* mem: all files are stored in memory, no disk IO  
* file: files are stored to disk but discarded once played  
* cache: all files are stored to disk and kept  
  
<a id="algo">__algo__</a> (str, default: _gbuf_, minmax: none|grate|gbuf|bba0|bolaf|bolab|bolau|bolao|JS): adaptation algorithm to use  
* none: no adaptation logic  
* grate: GPAC legacy algo based on available rate  
* gbuf: GPAC legacy algo based on buffer occupancy  
* bba0: BBA-0  
* bolaf: BOLA Finite  
* bolab: BOLA Basic  
* bolau: BOLA-U  
* bolao: BOLA-O  
* JS: use file JS (either with specified path or in $GSHARE/scripts/) for algo (.js extension may be omitted)  
  
<a id="start_with">__start_with__</a> (enum, default: _max_bw_): initial selection criteria  
* min_q: start with lowest quality  
* max_q: start with highest quality  
* min_bw: start with lowest bitrate  
* max_bw: start with highest bitrate; for tiles are used, all low priority tiles will have the lower (below max) bandwidth selected  
* max_bw_tiles: start with highest bitrate; for tiles all low priority tiles will have their lowest bandwidth selected  
  
<a id="max_res">__max_res__</a> (bool, default: _true_): use max media resolution to configure display  
<a id="immediate">__immediate__</a> (bool, default: _false_): when interactive switching is requested and immediate is set, the buffer segments are trashed  
<a id="abort">__abort__</a> (bool, default: _false_): allow abort during a segment download  
<a id="use_bmin">__use_bmin__</a> (bool, default: _false_): use the indicated min buffer time of the MPD if true, otherwise uses default player settings  
<a id="shift_utc">__shift_utc__</a> (sint, default: _0_): shift DASH UTC clock in ms  
<a id="route_shift">__route_shift__</a> (sint, default: _0_): shift ROUTE requests time by given ms  
<a id="server_utc">__server_utc__</a> (bool, default: _yes_): use ServerUTC: or Date: http headers instead of local UTC  
<a id="screen_res">__screen_res__</a> (bool, default: _yes_): use screen resolution in selection phase  
<a id="init_timeshift">__init_timeshift__</a> (sint, default: _0_): set initial timshift in ms (if >0) or in per-cent of timeshift buffer (if <0)  
<a id="tile_mode">__tile_mode__</a> (enum, default: _none_): tile adaptation mode  
* none: bitrate is shared equaly accross all tiles  
* rows: bitrate decreases for each row of tiles starting from the top, same rate for each tile on the row  
* rrows: bitrate decreases for each row of tiles starting from the bottom, same rate for each tile on the row  
* mrows: bitrate decreased for top and bottom rows only, same rate for each tile on the row  
* cols: bitrate decreases for each columns of tiles starting from the left, same rate for each tile on the columns  
* rcols: bitrate decreases for each columns of tiles starting from the right, same rate for each tile on the columns  
* mcols: bitrate decreased for left and right columns only, same rate for each tile on the columns  
* center: bitrate decreased for all tiles on the edge of the picture  
* edges: bitrate decreased for all tiles on the center of the picture  
  
<a id="tiles_rate">__tiles_rate__</a> (uint, default: _100_): indicate the amount of bandwidth to use at each quality level. The rate is recursively applied at each level, e.g. if 50%, Level1 gets 50%, level2 gets 25%, ... If 100, automatic rate allocation will be done by maximizing the quality in order of priority. If 0, bitstream will not be smoothed across tiles/qualities, and concurrency may happen between different media  
<a id="delay40X">__delay40X__</a> (uint, default: _500_): delay in millisconds to wait between two 40X on the same segment  
<a id="exp_threshold">__exp_threshold__</a> (uint, default: _100_): delay in millisconds to wait after the segment AvailabilityEndDate before considering the segment lost  
<a id="switch_count">__switch_count__</a> (uint, default: _1_): indicate how many segments the client shall wait before switching up bandwidth. If 0, switch will happen as soon as the bandwidth is enough, but this is more prone to network variations  
<a id="aggressive">__aggressive__</a> (bool, default: _no_): if enabled, switching algo targets the closest bandwidth fitting the available download rate. If no, switching algo targets the lowest bitrate representation that is above the currently played (eg does not try to switch to max bandwidth)  
<a id="debug_as">__debug_as__</a> (uint, default: _-1_): play only the adaptation set indicated by its index in the MPD; if negative, all sets are used  
<a id="speedadapt">__speedadapt__</a> (bool, default: _no_): enable adaptation based on playback speed  
<a id="noxlink">__noxlink__</a> (bool, default: _no_): disable xlink if period has both xlink and adaptation sets  
<a id="query">__query__</a> (str): set query string (without initial '?') to append to xlink of periods  
<a id="split_as">__split_as__</a> (bool, default: _no_): separate all qualities into different adaptation sets and stream all qualities  
<a id="noseek">__noseek__</a> (bool, default: _no_): disable seeking of initial segment(s) in dynamic mode (useful when UTC clocks do not match)  
<a id="bwcheck">__bwcheck__</a> (uint, default: _5_): minimum time in milliseconds between two bandwidth checks when allowing segment download abort  
<a id="lowlat">__lowlat__</a> (enum, default: _early_): segment scheduling policy in low latency mode  
* no: disable low latency  
* strict: strict respect of AST offset in low latency  
* early: allow fetching segments earlier than their AST in low latency when input demux is empty  
  
<a id="filemode">__filemode__</a> (bool, default: _no_): do not demux files and forward them as file pids (imply `segstore=mem`)  
<a id="fmodefwd">__fmodefwd__</a> (bool, default: _yes_): forward packet rather than copy them in [filemode](#filemode). Packet copy might improve performances in low latency mode  
<a id="skip_lqt">__skip_lqt__</a> (bool, default: _no_): disable decoding of tiles with highest degradation hints (not visible, not gazed at) for debug purposes  
<a id="llhls_merge">__llhls_merge__</a> (bool, default: _yes_): merge LL-HLS byte range parts into a single open byte range request  
  
