[**HOME**](Home) » [**Filters**](Filters) » NHML writer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# nhmlw  
  
Description: NHML writer  
  
This filter converts a single stream to an NHML output file.  
  

# Options    
  
__exporter__ (boolean                        Default false. ):    
	compatibility with old exporter, displays export results  
__dims__ (boolean                            Default false. ):    
	use DIMS mode  
__name__ (string                             Default dump.nhml. ):    
	set output name of files produced (needed media/info files refered to from XML  
__nhmlonly__ (boolean                        Default false. ):    
	only dump NHML info, not media  
__full__ (boolean                            Default false. ):    
	full NHML dump  
__chksum__ (unsigned int                     Default none.  Enum: none|crc|sha1.):    
	insert frame checksum  
- none: no checksum  
- crc: CRC32 checksum  
- sha1: SHA1 checksum  
  
__filep__ (pointer                           No default. ):    
	dump directly to the given FILE pointer (used by MP4Box)  
  
