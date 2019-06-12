[**HOME**](Home) » [**Filters**](Filters) » HTTP input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# httpin  
  
Description: HTTP input  
  
This filter dispatch raw blocks from input file into a filter chain.  
Block size can be adjusted using `block_size` option, and disk caching policies can be adjusted.  
Content format can be forced through `mime` option and file extension can be changed through `ext` option.  
Unless disabled at session level (see `-h core`), mime and file extensions are usually ignored and format probing is done on the first data block.  
  

# Options    
  
__src__ (string                             , no default): location of source content  
__block_size__ (unsigned int                , default 1000000): block size used to read file  
__cache__ (unsigned int                     , default disk, Enum: disk|keep|mem|none): set cache mode  
- disk: cache to disk,  discard once session is no longer used  
- disk: cache to disk and keep  
- mem: stores to memory, discard once session is no longer used  
- none: no cache  
  
__range__ (64-bit fraction                  , default 0-0): set byte range, as fraction  
__ext__ (string                             , no default): override file extension  
__mime__ (string                            , no default): set file mime type  
  
