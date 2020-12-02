[**HOME**](Home) » [**Filters**](Filters) » HEVC tile bitstream spliter
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# HEVC tile bitstream spliter  
  
Register name used to load filter: __tilesplit__  
This filter is not checked during graph resolution and needs explicit loading.  
  
This filter splits an HEVC tiled stream into tiled HEVC streams (`hvt1` or `hvt2` in isobmff).  
The filter will move to passthrough mode if the bitstream is not tiled.  
If the `Bitrate` property is set on the input PID, the output tile PIDs will have a bitrate set to `(Bitrate - 10k)/nb_opids`, 10 kbps being reserved for the base.  
  

__Warning: The filter does not check if tiles are independently-coded (MCTS) !__  
  
  

__Warning: Support for dynamic changes of tiling grid has not been tested !__  
  
  
  

# Options    
  
<a id="tiledrop">__tiledrop__</a> (uintl, default: __, updatable): specify 0-based indexes of tiles to drop  
  
