[**HOME**](Home) » [**Filters**](Filters) » Subtitle loader
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# txtin  
  
Description: Subtitle loader  
  
This filter reads subtitle data (srt/webvtt/ttxt/sub) to produce media PIDs and frames.  
  

# Options    
  
__webvtt__ (boolean, default: _false_):  force WebVTT import of SRT files  
__nodefbox__ (boolean, default: _false_): skip default text box  
__noflush__ (boolean, default: _false_): skip final sample flush for srt  
__fontname__ (string, no default):       default font to use  
__fontsize__ (unsigned int, default: _18_): default font size  
__lang__ (string, no default):           default language to use  
__width__ (unsigned int, default: _0_):  default width of text area, set to 0 to resolve against visual PIDs  
__height__ (unsigned int, default: _0_): default height of text area, set to 0 to resolve against visual PIDs  
__x__ (unsigned int, default: _0_):      default horizontal offset of text area: -1 (left), 0 (center) or 1 (right)  
__y__ (unsigned int, default: _0_):      default vertical offset of text area: -1 (bottom), 0 (center) or 1 (top)  
__zorder__ (int, default: _0_):          default z-order of the PID  
__timescale__ (unsigned int, default: _1000_): default timescale of the PID  
  
