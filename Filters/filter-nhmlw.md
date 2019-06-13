[**HOME**](Home) » [**Filters**](Filters) » NHML writer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# nhmlw  
  
Description: NHML writer  
  
This filter converts a single stream to an NHML output file.  
  

# Options    
  
__exporter__ (boolean, default: _false_): compatibility with old exporter, displays export results  
__dims__ (boolean, default: _false_):    use DIMS mode  
__name__ (string, default: _dump.nhml_): set output name of files produced (needed media/info files refered to from XML  
__nhmlonly__ (boolean, default: _false_): only dump NHML info, not media  
__full__ (boolean, default: _false_):    full NHML dump  
__chksum__ (enum, default: _none_):      insert frame checksum  
	* none: no checksum  
	* crc: CRC32 checksum  
	* sha1: SHA1 checksum  
  
  
