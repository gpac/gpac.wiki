[**HOME**](Home) » [**Filters**](Filters) » AV1/IVF/VP9 reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfav1  
  
Description: AV1/IVF/VP9 reframer  
  
This filter parses AV1 OBU, AV1 AnnexB or IVF with AV1 or VP9 files/data and outputs corresponding visual PID and frames.  
  

# Options    
  
__fps__ (fraction, default: _25000/1000_): import frame rate  
__autofps__ (boolean, default: _true_):  detect FPS from bitstream, fallback to fps option if not possible  
__index_dur__ (number, default: _1.0_):  indexing window length  
__importer__ (boolean, default: _false_): compatibility with old importer  
__deps__ (boolean, default: _false_):    import samples dependencies information  
  
