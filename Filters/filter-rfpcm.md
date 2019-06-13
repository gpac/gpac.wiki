[**HOME**](Home) » [**Filters**](Filters) » PCM reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfpcm  
  
Description: PCM reframer  
  
This filter parses raw PCM file/data and outputs corresponding raw audio PID and frames.  
  

# Options    
  
__sr__ (unsigned int, default: _44100_): sample rate  
__safmt__ (audio format, default: _none_, minmax: none,u8,s16,s24,s32,flt,dbl,u8p,s16p,s24p,s32p,fltp,dblp): audio format  
__ch__ (unsigned int, default: _2_):     number of channels  
__framelen__ (unsigned int, default: _1024_): number of samples to put in one audio frame. For planar formats, indicate plane size in samples  
  
