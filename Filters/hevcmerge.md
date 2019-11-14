[**HOME**](Home) » [**Filters**](Filters) » HEVC Tile merger
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# HEVC Tile merger  
  
Register name used to load filter: __hevcmerge__  
  
This filter merges a set of HEVC PIDs into a single motion-constrained tiled HEVC PID.  
The filter creates a tiling grid with a single row and as many columns as needed.  
If [mrows](#mrows) is set and tiles properly align on the final grid, multiple rows will be declared in the PPS.  
Positioning of tiles can be automatic (implicit) or explicit.  
The filter will check the SPS and PPS configurations of input PID and warn if they are not aligned but will still process them unless [strict](#strict) is set.  
The filter assumes that all input PIDs are synchronized (frames share the same timestamp) and will reassemble frames with the same dts. If pids are of unequal duration, the filter will drop frames as soon as one pid is over.  

## Implicit Positioning  
In implicit positioning, results may vary based on the order of input pids declaration.  
In this mode the filter will automatically allocate new columns for tiles with height not a multiple of max CU height.  

## Explicit Positioning  
In explicit positioning, the `CropOrigin` property on input PIDs is used to setup the tile grid. In this case, tiles shall not overlap in the final output.  
If `CropOrigin` is used, it shall be set on all input sources.  
If positive coordinates are used, they specify absolute positionning in pixels of the tiles. The coordinates are automatically adjusted to the next multiple of max CU width and height.  
If negative coordinates are used, they specify relative positioning (eg `0x-1` indicates to place the tile below the tile 0x0).  
In this mode, it is the caller responsability to set coordinates so that all tiles in a column have the same width and only the last row/column uses non-multiple of max CU width/height values. The filter will complain and abort if this is not respected.  
- If an horizontal blank is detected in the layout, an empty column in the tiling grid will be inserted.  
- If a vertical blank is detected in the layout, it is ignored.  
  
  

# Options    
  
<a id="strict">__strict__</a> (boolean, default: _false_): strict comparison of SPS and PPS of input pids - see filter help  
<a id="mrows">__mrows__</a> (boolean, default: _false_): signal multiple rows in tile grid when possible  
  
