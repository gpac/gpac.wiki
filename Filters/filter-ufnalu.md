[**HOME**](Home) » [**Filters**](Filters) » AVC/HEVC to AnnexB writer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# ufnalu  
  
Description: AVC/HEVC to AnnexB writer  
  
This filter converts AVC|H264 and HEVC streams into AnnexB format, with inband parameter sets and start codes.  
  

# Options    
  
__rcfg__ (boolean                            Default true. ):    
	force repeating decoder config at each I-frame  
__extract__ (unsigned int                    Default all.  Enum: all|base|layer.):    
	layer extraction mode  
- full: extracts all layers  
- base: extract base layer only  
- layer: extract non-base layer(s) only  
  
__delim__ (boolean                           Default true. ):    
	insert AU Delimiter NAL  
  
