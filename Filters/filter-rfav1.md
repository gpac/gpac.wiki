[**HOME**](Home) » [**Filters**](Filters) » AV1/IVF/VP9 reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfav1  
  
Description: AV1/IVF/VP9 reframer  
  
This filter parses AV1 OBU, AV1 AnnexB or IVF with AV1 or VP9 files/data and outputs corresponding visual PID and frames.  
  

# Options    
  
__fps__ (fraction                            Default 25000/1000. ):    
	import frame rate  
__autofps__ (boolean                         Default true. ):    
	detect FPS from bitstream, fallback to fps option if not possible  
__index_dur__ (number                        Default 1.0. ):    
	indexing window length  
__importer__ (boolean                        Default false. ):    
	compatibility with old importer  
__deps__ (boolean                            Default false. ):    
	import samples dependencies information  
  
