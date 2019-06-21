[**HOME**](Home) » [**Filters**](Filters) » AV1/IVF/VP9 reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# AV1/IVF/VP9 reframer  
  
Registry name used to load filter: __rfav1__  
  
This filter parses AV1 OBU, AV1 AnnexB or IVF with AV1 or VP9 files/data and outputs corresponding visual PID and frames.  
  

# Options    
  
<a id="fps">__fps__</a> (fraction, default: _25000/1000_): import frame rate  
<a id="autofps">__autofps__</a> (boolean, default: _true_): detect FPS from bitstream, fallback to [fps](#fps) option if not possible  
<a id="index">__index__</a> (number, default: _-1.0_): indexing window length. If 0, bitstream is not probed for duration. A negative value skips the indexing if the source file is larger than 100M (slows down importers) unless a play with start range > 0 is issued, otherwise uses the positive value  
<a id="importer">__importer__</a> (boolean, default: _false_): compatibility with old importer  
<a id="deps">__deps__</a> (boolean, default: _false_): import samples dependencies information  
  
