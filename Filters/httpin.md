[**HOME**](Home) » [**Filters**](Filters) » HTTP input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# HTTP input  
  
Registry name used to load filter: __httpin__  
  
This filter dispatch raw blocks from input file into a filter chain.  
Block size can be adjusted using [block_size](#block_size), and disk caching policies can be adjusted.  
Content format can be forced through [mime](#mime)  and file extension can be changed through [ext](#ext).  
Unless disabled at session level (see [-no-probe](core_options/#no-probe) ), mime and file extensions are usually ignored and format probing is done on the first data block.  
  

# Options    
  
<a id="src">__src__</a> (string, no default): location of source content  
<a id="block_size">__block_size__</a> (unsigned int, default: _1000000_): block size used to read file  
<a id="cache">__cache__</a> (enum, default: _disk_): set cache mode  
* disk: cache to disk,  discard once session is no longer used  
* disk: cache to disk and keep  
* mem: stores to memory, discard once session is no longer used  
* none: no cache  
  
<a id="range">__range__</a> (64-bit fraction, default: _0-0_): set byte range, as fraction  
<a id="ext">__ext__</a> (string, no default): override file extension  
<a id="mime">__mime__</a> (string, no default): set file mime type  
  
