[**HOME**](Home) » [**Filters**](Filters) » MPEG-DASH and HLS client
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# dashin  
  
Description: MPEG-DASH and HLS client  
  
This filter reads MPEG-DASH, HLS and MS Smooth (on demand only) manifests and produces media PIDs and frames.  
  

# Options    
  
__auto_switch__ (unsigned int):             switch quality every N segments, disabled if 0. Default 0.  
__store__ (unsigned int):                   enable file caching  
- mem: all files are stored in memory, no disk IO  
- file: files are stored to disk but discarded once played  
- cache: all files are stored to disk and kept. Default mem. Enum: mem|file|cache  
__algo__ (unsigned int):                    adaptation algorithm to use  
- none: no adaptation logic  
- grate: GAPC legacy algo based on available rate  
- gbuf: GAPC legacy algo based on buffer occupancy  
- bba0: BBA-0  
- bolaf: BOLA Finite  
- bolab: BOLA Basic  
- bolau: BOLA-U  
- bolao: BOLA-O. Default gbuf. Enum: none|grate|gbuf|bba0|bolaf|bolab|bolau|bolao  
__start_with__ (unsigned int):              initial selection criteria  
- min_q: start with lowest quality  
- max_q: start with highest quality  
- min_bw: start with lowest bitrate  
- max_bw: start with highest bitrate; for tiles are used, all low priority tiles will have the lower (below max) bandwidth selected  
- max_bw_tiles: start with highest bitrate; for tiles all low priority tiles will have their lowest bandwidth selected. Default max_bw. Enum: min_q|max_q|min_bw|max_bw|max_bw_tiles  
__max_res__ (boolean):                      use max media resolution to configure display. Default true.  
__immediate__ (boolean):                    when interactive switching is requested and immediate is set, the buffer segments are trashed. Default false.  
__abort__ (boolean):                        allow abort during a segment download. Default false.  
__use_bmin__ (boolean):                     use the indicated min buffer time of the MPD if true, otherwise uses default player settings. Default false.  
__shift_utc__ (int):                        shift DASH UTC clock. Default 0.  
__atsc_shift__ (int):                       shift ATSC requests time by given ms. Default 0.  
__server_utc__ (boolean):                   use ServerUTC: or Date: http headers instead of local UTC. Default yes.  
__screen_res__ (boolean):                   use screen resolution in selection phase. Default yes.  
__timeshift__ (unsigned int):               set initial timshift in ms (if >0) or in %% of timeshift buffer (if <0). Default 0.  
__tile_mode__ (unsigned int):               tile adaptation mode  
- none: bitrate is shared equaly accross all tiles  
- rows: bitrate decreases for each row of tiles starting from the top, same rate for each tile on the row  
- rrows: bitrate decreases for each row of tiles starting from the bottom, same rate for each tile on the row  
- mrows: bitrate decreased for top and bottom rows only, same rate for each tile on the row  
- cols: bitrate decreases for each columns of tiles starting from the left, same rate for each tile on the columns  
- rcols: bitrate decreases for each columns of tiles starting from the right, same rate for each tile on the columns  
- mcols: bitrate decreased for left and right columns only, same rate for each tile on the columns  
- center: bitrate decreased for all tiles on the edge of the picture  
- edges: bitrate decreased for all tiles on the center of the picture. Default none. Enum: none|rows|rrows|mrows|cols|rcols|mcols|center|edges  
__tiles_rate__ (unsigned int):              indicate the amount of bandwidth to use at each quality level. The rate is recursively applied at each level, e.g. if 50%, Level1 gets 50%, level2 gets 25%, ... If 100, automatic rate allocation will be done by maximizing the quality in order of priority. If 0, bitstream will not be smoothed across tiles/qualities, and concurrency may happen between different media.. Default 100.  
__delay40X__ (unsigned int):                delay in millisconds to wait between two 40X on the same segment. Default 500.  
__exp_threshold__ (unsigned int):           delay in millisconds to wait after the segment AvailabilityEndDate before considering the segment lost. Default 100.  
__switch_count__ (unsigned int):            indicate how many segments the client shall wait before switching up bandwidth. If 0, switch will happen as soon as the bandwidth is enough, but this is more prone to network variations. Default 1.  
__aggressive__ (boolean):                   if enabled, switching algo targets the closest bandwidth fitting the available download rate. If no, switching algo targets the lowest bitrate representation that is above the currently played (eg does not try to switch to max bandwidth). Default no.  
__debug_as__ (unsigned int):                play only the adaptation set indicated by its index in the MPD; if negative, all sets are used. Default -1.  
__speedadapt__ (boolean):                   enable adaptation based on playback speed. Default no.  
__noxlink__ (boolean):                      disable xlink if period has both xlink and adaptation sets. Default no.  
__query__ (string):                         set query string (without initial '?') to append to xlink of periods. No default.  
  
