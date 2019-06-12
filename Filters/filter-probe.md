[**HOME**](Home) » [**Filters**](Filters) » Probe source
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# probe  
  
Description: Probe source  
  
The Probe filter is used by applications (typically `MP4Box`) to query demuxed pids available in a source chain.  
The filter does not produce any output nor feedback, it is up to the app developper to query input pids of the prober and take appropriated decisions.  
  

# Options    
  
__log__ (string):                           set inspect log filename. Default stderr. minmax: fileName or stderr or stdout  
__mode__ (unsigned int):                    dump mode  
- pck: dumps full packet  
- blk: dumps packets before reconstruction  
- frame: force reframer  
- raw: dumps source packets without demuxing. Default pck. Enum: pck|blk|frame|raw  
__interleave__ (boolean):                   dump packets as they are received on each pid. If false, report per pid is generated. Default true.  
__deep__ (boolean):                         dump packets along with PID state change - implied when fmt is set. Default false.  
__props__ (boolean):                        dump packet properties - ignored when fmt is set, see filter help. Default true.  
__dump_data__ (boolean):                    enable full data dump, WARNING heavy - ignored when fmt is set, see filter help. Default false. Updatable  
__fmt__ (string):                           set packet dump format - see filter help. No default. Updatable  
__hdr__ (boolean):                          print a header corresponding to fmt string without '$ 'or "pid.". Default true.  
__all__ (boolean):                          analyse for the entire duration, rather than stoping when all pids are found. Default false.  
__info__ (boolean):                         monitor PID info changes. Default false.  
__pcr__ (boolean):                          dump M2TS PCR info. Default false.  
__speed__ (number):                         set playback command speed. If speed is negative and start is 0, start is set to -1. Default 1.0.  
__start__ (number):                         set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur. Default 0.0.  
__dur__ (fraction):                         set inspect duration. Default 0/0.  
__analyze__ (boolean):                      analyse sample content (NALU, OBU). This will force XML formatting. Default false.  
__xml__ (boolean):                          use xml formatting. This disables any custom format set through fmt option. Default false.  
__test__ (unsigned int):                    skip some properties  
- no: no properties skipped  
- noprop: all properties/info changes on pid are skipped, only packets are dumped  
- network: URL/path dump, cache state, file size properties skipped (used for hashing network results)  
- encode: same as network plus skip decoder config (used for hashing encoding results). Default no. Enum: no|noprop|network|encode  
  
