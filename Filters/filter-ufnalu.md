[**HOME**](Home) » [**Filters**](Filters) » AVC/HEVC to AnnexB writer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# ufnalu  
  
Description: AVC/HEVC to AnnexB writer  
  
This filter converts AVC|H264 and HEVC streams into AnnexB format, with inband parameter sets and start codes.  
  

# Options    
  
__rcfg__ (boolean):                         force repeating decoder config at each I-frame. Default true.  
__extract__ (unsigned int):                 layer extraction mode  
- full: extracts all layers  
- base: extract base layer only  
- layer: extract non-base layer(s) only. Default all. Enum: all|base|layer  
__delim__ (boolean):                        insert AU Delimiter NAL. Default true.  
  
