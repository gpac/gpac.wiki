[**HOME**](Home) » [**Filters**](Filters) » Subtitle loader
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# txtin  
  
Description: Subtitle loader  
  
This filter reads subtitle data (srt/webvtt/ttxt/sub) to produce media PIDs and frames.  
  

# Options    
  
__webvtt__ (boolean                          Default false. ):    
	force WebVTT import of SRT files  
__nodefbox__ (boolean                        Default false. ):    
	skip default text box  
__noflush__ (boolean                         Default false. ):    
	skip final sample flush for srt  
__fontname__ (string                         No default. ):    
	default font to use  
__fontsize__ (unsigned int                   Default 18. ):    
	default font size  
__lang__ (string                             No default. ):    
	default language to use  
__width__ (unsigned int                      Default 0. ):    
	default width of text area, set to 0 to resolve against visual PIDs  
__height__ (unsigned int                     Default 0. ):    
	default height of text area, set to 0 to resolve against visual PIDs  
__x__ (unsigned int                          Default 0. ):    
	default horizontal offset of text area: -1 (left), 0 (center) or 1 (right)  
__y__ (unsigned int                          Default 0. ):    
	default vertical offset of text area: -1 (bottom), 0 (center) or 1 (top)  
__zorder__ (int                              Default 0. ):    
	default z-order of the PID  
__timescale__ (unsigned int                  Default 1000. ):    
	default timescale of the PID  
  
