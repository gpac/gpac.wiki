[**HOME**](Home) » [**Filters**](Filters) » AV1/IVF/VP9 reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfav1  
  
Description: AV1/IVF/VP9 reframer  
  
This filter parses AV1 OBU, AV1 AnnexB or IVF with AV1 or VP9 files/data and outputs corresponding visual PID and frames.  
  

# Options    
  
__fps__ (fraction):                         import frame rate. Default 25000/1000.  
__autofps__ (boolean):                      detect FPS from bitstream, fallback to fps option if not possible. Default true.  
__index_dur__ (number):                     indexing window length. Default 1.0.  
__importer__ (boolean):                     compatibility with old importer. Default false.  
__deps__ (boolean):                         import samples dependencies information. Default false.  
  
