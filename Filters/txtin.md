[**HOME**](Home) » [**Filters**](Filters) » Subtitle loader
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Subtitle loader  
  
Register name used to load filter: __txtin__  
This filter may be automatically loaded during graph resolution.  
  
This filter reads subtitle data (srt/webvtt/ttxt/sub) to produce media PIDs and frames.  
The TTXT documentation is available at https://wiki.gpac.io/TTXT-Format-Documentation  
  
  

# Options    
  
<a id="webvtt">__webvtt__</a> (bool, default: _false_): force WebVTT import of SRT files  
<a id="nodefbox">__nodefbox__</a> (bool, default: _false_): skip default text box  
<a id="noflush">__noflush__</a> (bool, default: _false_): skip final sample flush for srt  
<a id="fontname">__fontname__</a> (str): default font to use  
<a id="fontsize">__fontsize__</a> (uint, default: _18_): default font size  
<a id="lang">__lang__</a> (str): default language to use  
<a id="width">__width__</a> (uint, default: _0_): default width of text area, set to 0 to resolve against visual PIDs  
<a id="height">__height__</a> (uint, default: _0_): default height of text area, set to 0 to resolve against visual PIDs  
<a id="txtx">__txtx__</a> (uint, default: _0_): default horizontal offset of text area: -1 (left), 0 (center) or 1 (right)  
<a id="txty">__txty__</a> (uint, default: _0_): default vertical offset of text area: -1 (bottom), 0 (center) or 1 (top)  
<a id="zorder">__zorder__</a> (sint, default: _0_): default z-order of the PID  
<a id="timescale">__timescale__</a> (uint, default: _1000_): default timescale of the PID  
<a id="ttml_single">__ttml_single__</a> (bool, default: _false_): force importing TTML doc as a single sample  
<a id="ttml_embed">__ttml_embed__</a> (bool, default: _false_): force embedding TTML resources (images and co) as subsamples  
  
