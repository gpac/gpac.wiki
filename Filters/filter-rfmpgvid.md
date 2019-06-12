[**HOME**](Home) » [**Filters**](Filters) » M1V/M2V/M4V reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfmpgvid  
  
Description: M1V/M2V/M4V reframer  
  
This filter parses MPEG-1/2 and MPEG-4 part 2 video files/data and outputs corresponding video PID and frames.  
_Note: The demux uses negative CTS offsets: CTS is corrrect, but some frames may have DTS > CTS._  
  

# Options    
  
__fps__ (fraction                            Default 25000/1000. ):    
	import frame rate  
__index_dur__ (number                        Default 1.0. ):    
	indexing window length  
__vfr__ (boolean                             Default false. ):    
	set variable frame rate import  
__importer__ (boolean                        Default false. ):    
	compatibility with old importer, displays import results  
  
