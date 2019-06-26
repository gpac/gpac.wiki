[**HOME**](Home) » [**Filters**](Filters) » DekTec SDIOut
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# DekTec SDIOut  
  
Registry name used to load filter: __dtout__  
  
This filter provides SDI output to be used with _DTA 2174_ or _DTA 2154_ cards.  
  

# Options    
  
<a id="bus">__bus__</a> (int, default: _-1_): PCI bus number - if not set, device discovery is used  
<a id="slot">__slot__</a> (int, default: _-1_): PCI bus number - if not set, device discovery is used  
<a id="fps">__fps__</a> (fraction, default: _30/1_): default FPS to use if input stream fps cannot be detected  
<a id="clip">__clip__</a> (boolean, default: _false_): clip YUV data to valid SDI range, slower  
<a id="port">__port__</a> (unsigned int, default: _1_): set sdi output port of card  
<a id="start">__start__</a> (number, default: _0.0_): set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
  
