[**HOME**](Home) » [**Filters**](Filters) » NHML writer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# nhmlw  
  
Description: NHML writer  
  
This filter converts a single stream to an NHML output file.  
  

# Options    
  
__exporter__ (boolean                       , default false): compatibility with old exporter, displays export results  
__dims__ (boolean                           , default false): use DIMS mode  
__name__ (string                            , default dump.nhml): set output name of files produced (needed media/info files refered to from XML  
__nhmlonly__ (boolean                       , default false): only dump NHML info, not media  
__full__ (boolean                           , default false): full NHML dump  
__chksum__ (unsigned int                    , default none, Enum: none|crc|sha1): insert frame checksum  
- none: no checksum  
- crc: CRC32 checksum  
- sha1: SHA1 checksum  
  
__filep__ (pointer                          , no default): dump directly to the given FILE pointer (used by MP4Box)  
  
