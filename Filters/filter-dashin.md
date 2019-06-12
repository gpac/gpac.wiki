[**HOME**](Home) » [**Filters**](Filters) » MPEG-DASH and HLS client
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# dashin  
  
Description: MPEG-DASH and HLS client  
  
This filter reads MPEG-DASH, HLS and MS Smooth (on demand only) manifests and produces media PIDs and frames.  
  

# Options    
  
__auto_switch__ (unsigned int                Default 0. ):    
	switch quality every N segments, disabled if 0  
__store__ (unsigned int                      Default mem.  Enum: mem|file|cache.):    
	enable file caching  
- mem: all files are stored in memory, no disk IO  
- file: files are stored to disk but discarded once played  
- cache: all files are stored to disk and kept  
  
__algo__ (unsigned int                       Default gbuf.  Enum: none|grate|gbuf|bba0|bolaf|bolab|bolau|bolao.):    
	adaptation algorithm to use  
- none: no adaptation logic  
- grate: GAPC legacy algo based on available rate  
- gbuf: GAPC legacy algo based on buffer occupancy  
- bba0: BBA-0  
- bolaf: BOLA Finite  
- bolab: BOLA Basic  
- bolau: BOLA-U  
- bolao: BOLA-O  
  
__start_with__ (unsigned int                 Default max_bw.  Enum: min_q|max_q|min_bw|max_bw|max_bw_tiles.):    
	initial selection criteria  
- min_q: start with lowest quality  
- max_q: start with highest quality  
- min_bw: start with lowest bitrate  
- max_bw: start with highest bitrate; for tiles are used, all low priority tiles will have the lower (below max) bandwidth selected  
- max_bw_tiles: start with highest bitrate; for tiles all low priority tiles will have their lowest bandwidth selected  
  
__max_res__ (boolean                         Default true. ):    
	use max media resolution to configure display  
__immediate__ (boolean                       Default false. ):    
	when interactive switching is requested and immediate is set, the buffer segments are trashed  
__abort__ (boolean                           Default false. ):    
	allow abort during a segment download  
__use_bmin__ (boolean                        Default false. ):    
	use the indicated min buffer time of the MPD if true, otherwise uses default player settings  
__shift_utc__ (int                           Default 0. ):    
	shift DASH UTC clock  
__atsc_shift__ (int                          Default 0. ):    
	shift ATSC requests time by given ms  
__server_utc__ (boolean                      Default yes. ):    
	use ServerUTC: or Date: http headers instead of local UTC  
__screen_res__ (boolean                      Default yes. ):    
	use screen resolution in selection phase  
__timeshift__ (unsigned int                  Default 0. ):    
	set initial timshift in ms (if >0) or in %% of timeshift buffer (if <0)  
__tile_mode__ (unsigned int                  Default none.  Enum: none|rows|rrows|mrows|cols|rcols|mcols|center|edges.):    
	tile adaptation mode  
- none: bitrate is shared equaly accross all tiles  
- rows: bitrate decreases for each row of tiles starting from the top, same rate for each tile on the row  
- rrows: bitrate decreases for each row of tiles starting from the bottom, same rate for each tile on the row  
- mrows: bitrate decreased for top and bottom rows only, same rate for each tile on the row  
- cols: bitrate decreases for each columns of tiles starting from the left, same rate for each tile on the columns  
- rcols: bitrate decreases for each columns of tiles starting from the right, same rate for each tile on the columns  
- mcols: bitrate decreased for left and right columns only, same rate for each tile on the columns  
- center: bitrate decreased for all tiles on the edge of the picture  
- edges: bitrate decreased for all tiles on the center of the picture  
  
__tiles_rate__ (unsigned int                 Default 100. ):    
	indicate the amount of bandwidth to use at each quality level. The rate is recursively applied at each level, e.g. if 50%, Level1 gets 50%, level2 gets 25%, ... If 100, automatic rate allocation will be done by maximizing the quality in order of priority. If 0, bitstream will not be smoothed across tiles/qualities, and concurrency may happen between different media.  
__delay40X__ (unsigned int                   Default 500. ):    
	delay in millisconds to wait between two 40X on the same segment  
__exp_threshold__ (unsigned int              Default 100. ):    
	delay in millisconds to wait after the segment AvailabilityEndDate before considering the segment lost  
__switch_count__ (unsigned int               Default 1. ):    
	indicate how many segments the client shall wait before switching up bandwidth. If 0, switch will happen as soon as the bandwidth is enough, but this is more prone to network variations  
__aggressive__ (boolean                      Default no. ):    
	if enabled, switching algo targets the closest bandwidth fitting the available download rate. If no, switching algo targets the lowest bitrate representation that is above the currently played (eg does not try to switch to max bandwidth)  
__debug_as__ (unsigned int                   Default -1. ):    
	play only the adaptation set indicated by its index in the MPD; if negative, all sets are used  
__speedadapt__ (boolean                      Default no. ):    
	enable adaptation based on playback speed  
__noxlink__ (boolean                         Default no. ):    
	disable xlink if period has both xlink and adaptation sets  
__query__ (string                            No default. ):    
	set query string (without initial '?') to append to xlink of periods  
  
