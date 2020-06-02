[**HOME**](Home) » [**Filters**](Filters) » Compressed bitstream rewriter
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Compressed bitstream rewriter  
  
Register name used to load filter: __bsrw__  
This filter is not checked during graph resolution and needs explicit loading.  
  
This filter rewrites some metadata of various bitstream formats.  
The filter can currently modify the following properties in the bitstream:  
* MPEG-4 Visual: aspect ratio and profile/level  
* AVC|H264: aspect ratio, profile, level, profile compatibility  
* HEVC: aspect ratio  
* ProRes: aspect ratio, color primaries, transfer characteristics and matrix coefficients  
    
The filter can currently modify the following properties in the stream configuration but not in the bitstream:  
* HEVC: profile IDC, profile space, general compatibility flags  
  
  

# Options    
  
<a id="sar">__sar__</a> (frac, default: _0/0_, updatable): aspect ratio to rewrite  
<a id="m4vpl">__m4vpl__</a> (sint, default: _-1_, updatable): set ProfileLevel for MPEG-4 video part two  
<a id="clrp">__clrp__</a> (str, updatable): color primaries according to ISO/IEC 23001-8 / 23091-2. Value can be the integer value or (case insensitive) `BT709`, `BT601-625`, `BT601-525`, `BT2020`, `P3` or `P3-D65`  
<a id="txchar">__txchar__</a> (str, updatable): transfer characteristics according to ISO/IEC 23001-8 / 23091-2. Value can be the integer value or (case insensitive) `BT709`, `ST2084` or `STDB67`  
<a id="mxcoef">__mxcoef__</a> (str, updatable): matrix coeficients according to ISO/IEC 23001-8 / 23091-2. Value can be the integer value or (case insensitive) `BT709`, `BT601` or `BT2020`  
<a id="prof">__prof__</a> (sint, default: _-1_, updatable): profile indication for AVC|H264  
<a id="lev">__lev__</a> (sint, default: _-1_, updatable): level indication for AVC|H264  
<a id="pcomp">__pcomp__</a> (sint, default: _-1_, updatable): profile compatibility for AVC|H264  
<a id="pidc">__pidc__</a> (sint, default: _-1_, updatable): profile IDC for HEVC  
<a id="pspace">__pspace__</a> (sint, default: _-1_, updatable): profile space for HEVC  
<a id="gpcflags">__gpcflags__</a> (sint, default: _-1_, updatable): general compatibility flags for HEVC  
<a id="remsei">__remsei__</a> (bool, default: _false_, updatable): remove SEI messages from bitstream  
  
