[**HOME**](Home) » [**Filters**](Filters) » IVF/OBU/annexB writer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# IVF/OBU/annexB writer  
  
Register name used to load filter: __ufobu__  
This filter may be automatically loaded during graph resolution.  
  
This filter rewrites IVF (VPx, AV1) and OBU (AV1) bitstreams into a IVF, annexB or OBU sequence.  
Note1: VP8/9 are IVF-only (equivalent to .ivf in :ext property).  
Note2: The temporal delimiter OBU is re-inserted in annexB (.av1 and .av1b, with obu_size set)  
       and OBU sequences (.obu, without obu_size)  
  

# Options    
  
<a id="rcfg">__rcfg__</a> (bool, default: _true_): force repeating decoder config at each I-frame  
  
