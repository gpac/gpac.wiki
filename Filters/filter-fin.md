[**HOME**](Home) » [**Filters**](Filters) » File input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# fin  
  
Description: File input  
  
This filter dispatch raw blocks from input file into a filter chain.  
Block size can be adjusted using `block_size` option.  
Content format can be forced through `mime` option and file extension can be changed through `ext` option.  
Unless disabled at session level (see `-h core`), mime and file extensions are usually ignored and format probing is done on the first data block.  
  

# Options    
  
__src__ (string                              No default. ):    
	location of source content  
__block_size__ (unsigned int                 Default 5000. ):    
	block size used to read file  
__range__ (64-bit fraction                   Default 0-0. ):    
	byte range  
__ext__ (string                              No default. ):    
	override file extension  
__mime__ (string                             No default. ):    
	set file mime type  
  
