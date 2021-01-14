[**HOME**](Home) » [**Filters**](Filters) » Probe source
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Probe source  
  
Register name used to load filter: __probe__  
This filter is not checked during graph resolution and needs explicit loading.  
  
The Probe filter is used by applications (typically `MP4Box`) to query demuxed pids available in a source chain.  
The filter does not produce any output nor feedback, it is up to the app developper to query input pids of the prober and take appropriated decisions.  
  

# Options    
  
<a id="log">__log__</a> (str, default: _stderr_, minmax: fileName, stderr, stdout or null): set inspect log filename  
<a id="mode">__mode__</a> (enum, default: _pck_): dump mode  
* pck: dump full packet  
* blk: dump packets before reconstruction  
* frame: force reframer  
* raw: dump source packets without demuxing  
  
<a id="interleave">__interleave__</a> (bool, default: _true_): dump packets as they are received on each pid. If false, report per pid is generated  
<a id="deep">__deep__</a> (bool, default: _false_, updatable): dump packets along with PID state change, implied when [fmt](#fmt) is set  
<a id="props">__props__</a> (bool, default: _true_, updatable): dump packet properties, ignored when [fmt](#fmt) is set (see filter help)  
<a id="dump_data">__dump_data__</a> (bool, default: _false_, updatable): enable full data dump (_WARNING_ heavy!), ignored when [fmt](#fmt) is set (see filter help)  
<a id="fmt">__fmt__</a> (str, updatable): set packet dump format (see filter help)  
<a id="hdr">__hdr__</a> (bool, default: _true_): print a header corresponding to fmt string without '$ 'or "pid."  
<a id="allp">__allp__</a> (bool, default: _false_): analyse for the entire duration, rather than stoping when all pids are found  
<a id="info">__info__</a> (bool, default: _false_, updatable): monitor PID info changes  
<a id="pcr">__pcr__</a> (bool, default: _false_, updatable): dump M2TS PCR info  
<a id="speed">__speed__</a> (dbl, default: _1.0_): set playback command speed. If speed is negative and start is 0, start is set to -1  
<a id="start">__start__</a> (dbl, default: _0.0_): set playback start offset. Negative value means percent of media dur with -1 <=> dur  
<a id="dur">__dur__</a> (frac, default: _0/0_): set inspect duration  
<a id="analyze">__analyze__</a> (enum, default: _off_, updatable): analyze sample content (NALU, OBU)  
* off: no analyzing  
* on: simple analyzing  
* bs: log bitstream syntax (all elements read from bitstream)  
* full: log bitstream syntax and bit sizes signaled as `(N)` after field value, except 1-bit fields (ommited)  
  
<a id="xml">__xml__</a> (bool, default: _false_, updatable): use xml formatting (implied if (-analyze]() is set) and disable [fmt](#fmt)  
<a id="crc">__crc__</a> (bool, default: _false_, updatable): dump crc of NALU/OBU/... when analyzing  
<a id="fftmcd">__fftmcd__</a> (bool, default: _false_, updatable): consider timecodes use ffmpeg-compatible signaling rather than QT compliant one  
<a id="dtype">__dtype__</a> (bool, default: _false_, updatable): dump property type  
<a id="buffer">__buffer__</a> (uint, default: _0_): set buffer in ms (mostly used for testing DASH algo)  
<a id="test">__test__</a> (enum, default: _no_, updatable): skip predefined set of properties, used for test mode  
* no: no properties skipped  
* noprop: all properties/info changes on pid are skipped, only packets are dumped  
* network: URL/path dump, cache state, file size properties skipped (used for hashing network results)  
* netx: same as network but skip track duration and templates (used for hashing progressive load of fmp4)  
* encode: same as network plus skip decoder config (used for hashing encoding results)  
* encx: same as encode and skip bitrates, media data size and co  
* nocrc: disable packet CRC dump  
* nobr: skip bitrate  
  
  
