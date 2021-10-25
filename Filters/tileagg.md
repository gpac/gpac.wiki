[**HOME**](Home) » [**Filters**](Filters) » HEVC tile aggregator
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# HEVC tile aggregator  
  
Register name used to load filter: __tileagg__  
This filter may be automatically loaded during graph resolution.  
  
This filter reaggregates a set of split tiled HEVC streams (`hvt1` or `hvt2` in isobmff) into a single HEVC stream.  
  

# Options    
  
<a id="tiledrop">__tiledrop__</a> (uintl, default: __, updatable): specify indexes of tiles to drop  
<a id="ttimeout">__ttimeout__</a> (uint, default: _10000_, updatable): number of milliseconds to wait until considering a tile packet lost, 0 waits forever  
  
