[**HOME**](Home) » [**Filters**](Filters) » ADTS reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfadts  
  
Description: ADTS reframer  
  
This filter parses AAC files/data and outputs corresponding audio PID and frames.  
  

# Options    
  
__frame_size__ (unsigned int, default: _1024_): size of AAC frame in audio samples  
__index_dur__ (number, default: _1.0_):  indexing window length  
__mpeg4__ (boolean, default: _false_):   force signaling as MPEG-4 AAC  
__ovsbr__ (boolean, default: _false_):   force oversampling SBR (does not multiply timescales by 2)  
__sbr__ (enum, default: _no_):           set SBR signaling  
	* no: no SBR signaling at all  
	* imp: backward-compatible SBR signaling (audio signaled as AAC-LC)  
	* exp: explicit SBR signaling (audio signaled as AAC-SBR)  
  
__ps__ (enum, default: _no_):            set PS signaling  
	* no: no PS signaling at all  
	* imp: backward-compatible PS signaling (audio signaled as AAC-LC)  
	* exp: explicit PS signaling (audio signaled as AAC-PS)  
  
  
