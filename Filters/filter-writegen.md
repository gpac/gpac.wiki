[**HOME**](Home) » [**Filters**](Filters) » Stream to file
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# writegen  
  
Description: Stream to file  
  
Generic single stream to file converter, used when extracting/converting PIDs.  
The writegen filter should usually not be explicetly loaded without a source ID specified, since the filter would likely match any pid connection.  
  

# Options    
  
__exporter__ (boolean                        Default false. ):    
	compatibility with old exporter, displays export results  
__pfmt__ (pixel format                       Default none.  minmax: none,yuv420,yuv420_10,yuv422,yuv422_10,yuv444,yuv444_10,uyvy,vyuy,yuyv,yvyu,nv12,nv21,nv1l,nv2l,yuva,yuvd,grey,algr,gral,rgb4,rgb5,rgb6,rgba,argb,bgra,abgr,rgb,bgr,xrgb,rgbx,xbgr,bgrx,rgbd,rgbds,rgbs,rgbas.):    
	pixel format for raw extract. If not set, derived from extension  
__afmt__ (audio format                       Default none.  minmax: none,u8,s16,s24,s32,flt,dbl,u8p,s16p,s24p,s32p,fltp,dblp.):    
	audio format for raw extract. If not set, derived from extension  
__decinfo__ (unsigned int                    Default auto.  Enum: no|first|sap|auto.):    
	decoder config insert mode  
- no: never inserted  
- first: inserted on first packet  
- sap: inserted at each SAP  
- auto: selects between no and first based on media type  
  
__split__ (boolean                           Default false. ):    
	force one file per decoded frame.  
__frame__ (boolean                           Default false. ):    
	force single frame dump with no rewrite. In this mode, all codecids are supported  
__sstart__ (unsigned int                     Default 0. ):    
	start number of frame to dump. If 0, all samples are dumped  
__send__ (unsigned int                       Default 0. ):    
	end number of frame to dump. If start<end, all samples after start are dumped  
  
