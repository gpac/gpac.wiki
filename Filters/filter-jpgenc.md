[**HOME**](Home) » [**Filters**](Filters) » JPG encoder
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# jpgenc  
  
Description: JPG encoder  
  
This filter encodes a single uncompressed video PID to JPEG using libjpeg.  
  

# Options    
  
__dctmode__ (unsigned int):                 type of DCT used  
- slow: precise but slow integer DCT  
- fast: less precise but faster integer DCT  
- float: float DCT. Default fast. Enum: slow|fast|float  
__quality__ (unsigned int):                 compression quality. Default 100. minmax: 0-100 Updatable  
  
