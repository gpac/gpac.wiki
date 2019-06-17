[**HOME**](Home) » [**Filters**](Filters) » NHML writer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# NHML writer  
  
Registry name used to load filter: __nhmlw__  
  
This filter converts a single stream to an NHML output file.  
NHML documentation is available at https://github.com/gpac/gpac/wiki/NHML-Format  
  
  

# Options    
  
<a id="exporter">__exporter__</a> (boolean, default: _false_): compatibility with old exporter, displays export results  
<a id="dims">__dims__</a> (boolean, default: _false_): use DIMS mode  
<a id="name">__name__</a> (string, default: _dump.nhml_): set output name of files produced (needed media/info files refered to from XML  
<a id="nhmlonly">__nhmlonly__</a> (boolean, default: _false_): only dump NHML info, not media  
<a id="full">__full__</a> (boolean, default: _false_): full NHML dump  
<a id="chksum">__chksum__</a> (enum, default: _none_): insert frame checksum  
* none: no checksum  
* crc: CRC32 checksum  
* sha1: SHA1 checksum  
  
  
