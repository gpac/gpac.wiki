[**HOME**](Home) » [**Filters**](Filters) » ADTS reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfadts  
  
Description: ADTS reframer  
  
This filter parses AAC files/data and outputs corresponding audio PID and frames.  
  

# Options    
  
__frame_size__ (unsigned int                 Default 1024. ):    
	size of AAC frame in audio samples  
__index_dur__ (number                        Default 1.0. ):    
	indexing window length  
__mpeg4__ (boolean                           Default false. ):    
	force signaling as MPEG-4 AAC  
__ovsbr__ (boolean                           Default false. ):    
	force oversampling SBR (does not multiply timescales by 2)  
__sbr__ (unsigned int                        Default no.  Enum: no|imp|exp.):    
	set SBR signaling  
- no: no SBR signaling at all  
- imp: backward-compatible SBR signaling (audio signaled as AAC-LC)  
- exp: explicit SBR signaling (audio signaled as AAC-SBR)  
  
__ps__ (unsigned int                         Default no.  Enum: no|imp|exp.):    
	set PS signaling  
- no: no PS signaling at all  
- imp: backward-compatible PS signaling (audio signaled as AAC-LC)  
- exp: explicit PS signaling (audio signaled as AAC-PS)  
  
  
