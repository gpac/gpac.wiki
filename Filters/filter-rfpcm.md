[**HOME**](Home) » [**Filters**](Filters) » PCM reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfpcm  
  
Description: PCM reframer  
  
This filter parses raw PCM file/data and outputs corresponding raw audio PID and frames.  
  

# Options    
  
__sr__ (unsigned int):                      sample rate. Default 44100.  
__safmt__ (audio format):                   audio format. Default none. minmax: none,u8,s16,s24,s32,flt,dbl,u8p,s16p,s24p,s32p,fltp,dblp  
__ch__ (unsigned int):                      number of channels. Default 2.  
__framelen__ (unsigned int):                number of samples to put in one audio frame. For planar formats, indicate plane size in samples. Default 1024.  
  
