[**HOME**](Home) » [**Filters**](Filters) » M1V/M2V/M4V reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfmpgvid  
  
Description: M1V/M2V/M4V reframer  
  
This filter parses MPEG-1/2 and MPEG-4 part 2 video files/data and outputs corresponding video PID and frames.  
_Note: The demux uses negative CTS offsets: CTS is corrrect, but some frames may have DTS > CTS._  
  

# Options    
  
__fps__ (fraction):                         import frame rate. Default 25000/1000.  
__index_dur__ (number):                     indexing window length. Default 1.0.  
__vfr__ (boolean):                          set variable frame rate import. Default false.  
__importer__ (boolean):                     compatibility with old importer, displays import results. Default false.  
  
