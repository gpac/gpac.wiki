[**HOME**](Home) » [**Filters**](Filters) » Probe source
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# probe  
  
Description: Probe source  
  
The Probe filter is used by applications (typically `MP4Box`) to query demuxed pids available in a source chain.  
The filter does not produce any output nor feedback, it is up to the app developper to query input pids of the prober and take appropriated decisions.  
  

# Options    
  
__log__ (string, default: _stderr_, minmax: fileName or stderr or stdout): set inspect log filename  
__mode__ (enum, default: _pck_):         dump mode  
	* pck: dumps full packet  
	* blk: dumps packets before reconstruction  
	* frame: force reframer  
	* raw: dumps source packets without demuxing  
  
__interleave__ (boolean, default: _true_): dump packets as they are received on each pid. If false, report per pid is generated  
__deep__ (boolean, default: _false_):    dump packets along with PID state change - implied when fmt is set  
__props__ (boolean, default: _true_):    dump packet properties - ignored when fmt is set, see filter help  
__dump_data__ (boolean, default: _false_, updatable): enable full data dump, WARNING heavy - ignored when fmt is set, see filter help  
__fmt__ (string, no default, updatable): set packet dump format - see filter help  
__hdr__ (boolean, default: _true_):      print a header corresponding to fmt string without '$ 'or "pid."  
__all__ (boolean, default: _false_):     analyse for the entire duration, rather than stoping when all pids are found  
__info__ (boolean, default: _false_):    monitor PID info changes  
__pcr__ (boolean, default: _false_):     dump M2TS PCR info  
__speed__ (number, default: _1.0_):      set playback command speed. If speed is negative and start is 0, start is set to -1  
__start__ (number, default: _0.0_):      set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__dur__ (fraction, default: _0/0_):      set inspect duration  
__analyze__ (boolean, default: _false_): analyse sample content (NALU, OBU). This will force XML formatting  
__xml__ (boolean, default: _false_):     use xml formatting. This disables any custom format set through fmt option  
__test__ (enum, default: _no_):          skip some properties  
	* no: no properties skipped  
	* noprop: all properties/info changes on pid are skipped, only packets are dumped  
	* network: URL/path dump, cache state, file size properties skipped (used for hashing network results)  
	* encode: same as network plus skip decoder config (used for hashing encoding results)  
  
  
