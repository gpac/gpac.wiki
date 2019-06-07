[**HOME**](Home) » [**Filters**](Filters) » ISOBMFF to AnnexB (start codes) writer for AVC|H264 and HEVC
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# ufnalu  
  
Description: ISOBMFF to AnnexB (start codes) writer for AVC|H264 and HEVC  
Options (expert):  
__rcfg__ (boolean):                         force repeating decoder config at each I-frame. Default true.  
__extract__ (unsigned int):                 layer extraction mode  
- full: extracts all layers  
- base: extract base layer only  
- layer: extract non-base layer(s) only. Default all. Enum: all|base|layer  
__delim__ (boolean):                        insert AU Delimiter NAL. Default true.  
  
