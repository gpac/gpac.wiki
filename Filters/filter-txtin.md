[**HOME**](Home) » [**Filters**](Filters) » Subtitle loader
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# txtin  
  
Description: Subtitle loader  
  
This filter reads subtitle data (srt/webvtt/ttxt/sub) to produce media PIDs and frames.  
  

# Options    
  
__webvtt__ (boolean                         , default false): force WebVTT import of SRT files  
__nodefbox__ (boolean                       , default false): skip default text box  
__noflush__ (boolean                        , default false): skip final sample flush for srt  
__fontname__ (string                        , no default): default font to use  
__fontsize__ (unsigned int                  , default 18): default font size  
__lang__ (string                            , no default): default language to use  
__width__ (unsigned int                     , default 0): default width of text area, set to 0 to resolve against visual PIDs  
__height__ (unsigned int                    , default 0): default height of text area, set to 0 to resolve against visual PIDs  
__x__ (unsigned int                         , default 0): default horizontal offset of text area: -1 (left), 0 (center) or 1 (right)  
__y__ (unsigned int                         , default 0): default vertical offset of text area: -1 (bottom), 0 (center) or 1 (top)  
__zorder__ (int                             , default 0): default z-order of the PID  
__timescale__ (unsigned int                 , default 1000): default timescale of the PID  
  
