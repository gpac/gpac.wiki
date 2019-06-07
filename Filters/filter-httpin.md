[**HOME**](Home) » [**Filters**](Filters) » HTTP input
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# httpin  
  
Description: HTTP input  
Options (expert):  
__src__ (string):                           location of source content. No default.  
__block_size__ (unsigned int):              block size used to read file. Default 1000000.  
__cache__ (unsigned int):                   set cache mode  
- disk: cache to disk,  discard once session is no longer used  
- disk: cache to disk and keep  
- mem: stores to memory, discard once session is no longer used  
- none: no cache. Default disk. Enum: disk|keep|mem|none  
__range__ (64-bit fraction):                set byte range, as fraction. Default 0-0.  
__ext__ (string):                           override file extension. No default.  
__mime__ (string):                          set file mime type. No default.  
  
