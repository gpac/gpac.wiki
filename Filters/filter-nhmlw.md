[**HOME**](Home) » [**Filters**](Filters) » NHML writer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# nhmlw  
  
Description: NHML writer  
  
This filter converts a single stream to an NHML output file.  
  

# Options    
  
__exporter__ (boolean):                     compatibility with old exporter, displays export results. Default false.  
__dims__ (boolean):                         use DIMS mode. Default false.  
__name__ (string):                          set output name of files produced (needed media/info files refered to from XML. Default dump.nhml.  
__nhmlonly__ (boolean):                     only dump NHML info, not media. Default false.  
__full__ (boolean):                         full NHML dump. Default false.  
__chksum__ (unsigned int):                  insert frame checksum  
- none: no checksum  
- crc: CRC32 checksum  
- sha1: SHA1 checksum. Default none. Enum: none|crc|sha1  
__filep__ (pointer):                        dump directly to the given FILE pointer (used by MP4Box). No default.  
  
