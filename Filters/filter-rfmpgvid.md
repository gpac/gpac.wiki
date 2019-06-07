[**HOME**](Home) » [**Filters**](Filters) » MPEG-1 MPEG-2 MPEG-4(Part2) video reframer
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# rfmpgvid  
  
Description: MPEG-1 MPEG-2 MPEG-4(Part2) video reframer  
  
The demux uses negative CTS offsets: CTS is corrrect, but some frames may have DTS > CTS  
  
Options (expert):  
__fps__ (fraction):                         import frame rate. Default 25000/1000.  
__index_dur__ (number):                     indexing window length. Default 1.0.  
__vfr__ (boolean):                          set variable frame rate import. Default false.  
__importer__ (boolean):                     compatibility with old importer, displays import results. Default false.  
  
