[**HOME**](Home) » [**Filters**](Filters) » M1V/M2V/M4V reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfmpgvid  
  
Description: M1V/M2V/M4V reframer  
  
This filter parses MPEG-1/2 and MPEG-4 part 2 video files/data and outputs corresponding video PID and frames.  
_Note: The demux uses negative CTS offsets: CTS is corrrect, but some frames may have DTS > CTS._  
  

# Options    
  
__fps__ (fraction, default: _25000/1000_): import frame rate  
__index_dur__ (number, default: _1.0_):  indexing window length  
__vfr__ (boolean, default: _false_):     set variable frame rate import  
__importer__ (boolean, default: _false_): compatibility with old importer, displays import results  
  
