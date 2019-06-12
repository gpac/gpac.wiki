[**HOME**](Home) » [**Filters**](Filters) » ADTS reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfadts  
  
Description: ADTS reframer  
  
This filter parses AAC files/data and outputs corresponding audio PID and frames.  
  

# Options    
  
__frame_size__ (unsigned int):              size of AAC frame in audio samples. Default 1024.  
__index_dur__ (number):                     indexing window length. Default 1.0.  
__mpeg4__ (boolean):                        force signaling as MPEG-4 AAC. Default false.  
__ovsbr__ (boolean):                        force oversampling SBR (does not multiply timescales by 2). Default false.  
__sbr__ (unsigned int):                     set SBR signaling  
- no: no SBR signaling at all  
- imp: backward-compatible SBR signaling (audio signaled as AAC-LC)  
- exp: explicit SBR signaling (audio signaled as AAC-SBR). Default no. Enum: no|imp|exp  
__ps__ (unsigned int):                      set PS signaling  
- no: no PS signaling at all  
- imp: backward-compatible PS signaling (audio signaled as AAC-LC)  
- exp: explicit PS signaling (audio signaled as AAC-PS). Default no. Enum: no|imp|exp  
  
