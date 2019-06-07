[**HOME**](Home) » [**Filters**](Filters) » Generic single stream to file converter, used when extracting/converting PIDs
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# writegen  
  
Description: Generic single stream to file converter, used when extracting/converting PIDs  
  
The writegen filter should usually not be explicetly loaded without a source ID specified, since the filter would likely match any pid connection.  
  
Options (expert):  
__exporter__ (boolean):                     compatibility with old exporter, displays export results. Default false.  
__pfmt__ (pixel format):                    pixel format for raw extract. If not set, derived from extension. Default none. minmax: none,yuv420,yuv420_10,yuv422,yuv422_10,yuv444,yuv444_10,uyvy,vyuy,yuyv,yvyu,nv12,nv21,nv1l,nv2l,yuva,yuvd,grey,algr,gral,rgb4,rgb5,rgb6,rgba,argb,bgra,abgr,rgb,bgr,xrgb,rgbx,xbgr,bgrx,rgbd,rgbds,rgbs,rgbas  
__afmt__ (audio format):                    audio format for raw extract. If not set, derived from extension. Default none. minmax: none,u8,s16,s24,s32,flt,dbl,u8p,s16p,s24p,s32p,fltp,dblp  
__decinfo__ (unsigned int):                 decoder config insert mode  
- no: never inserted  
- first: inserted on first packet  
- sap: inserted at each SAP  
- auto: selects between no and first based on media type. Default auto. Enum: no|first|sap|auto  
__split__ (boolean):                        force one file per decoded frame.. Default false.  
__frame__ (boolean):                        force single frame dump with no rewrite. In this mode, all codecids are supported. Default false.  
__sstart__ (unsigned int):                  start number of frame to dump. If 0, all samples are dumped. Default 0.  
__send__ (unsigned int):                    end number of frame to dump. If start<end, all samples after start are dumped. Default 0.  
  
