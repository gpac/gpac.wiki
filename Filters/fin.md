[**HOME**](Home) » [**Filters**](Filters) » File input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# File input  
  
Registry name used to load filter: __fin__  
  
This filter dispatch raw blocks from input file into a filter chain.  
Block size can be adjusted using [block_size](#block_size).  
Content format can be forced through [mime](#mime) and file extension can be changed through [ext](#ext).  
Unless disabled at session level (see [-no-probe](core_options/#no-probe) ), mime and file extensions are usually ignored and format probing is done on the first data block.  
  

# Options    
  
<a id="src">__src__</a> (string, no default): location of source content  
<a id="block_size">__block_size__</a> (unsigned int, default: _5000_): block size used to read file  
<a id="range">__range__</a> (64-bit fraction, default: _0-0_): byte range  
<a id="ext">__ext__</a> (string, no default): override file extension  
<a id="mime">__mime__</a> (string, no default): set file mime type  
  
