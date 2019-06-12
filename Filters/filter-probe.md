[**HOME**](Home) » [**Filters**](Filters) » Probe source
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# probe  
  
Description: Probe source  
  
The Probe filter is used by applications (typically `MP4Box`) to query demuxed pids available in a source chain.  
The filter does not produce any output nor feedback, it is up to the app developper to query input pids of the prober and take appropriated decisions.  
  

# Options    
  
__log__ (string                             , default stderr, minmax: fileName or stderr or stdout): set inspect log filename  
__mode__ (unsigned int                      , default pck, Enum: pck|blk|frame|raw): dump mode  
- pck: dumps full packet  
- blk: dumps packets before reconstruction  
- frame: force reframer  
- raw: dumps source packets without demuxing  
  
__interleave__ (boolean                     , default true): dump packets as they are received on each pid. If false, report per pid is generated  
__deep__ (boolean                           , default false): dump packets along with PID state change - implied when fmt is set  
__props__ (boolean                          , default true): dump packet properties - ignored when fmt is set, see filter help  
__dump_data__ (boolean                      , default false, updatable): enable full data dump, WARNING heavy - ignored when fmt is set, see filter help  
__fmt__ (string                             , no default, updatable): set packet dump format - see filter help  
__hdr__ (boolean                            , default true): print a header corresponding to fmt string without '$ 'or "pid."  
__all__ (boolean                            , default false): analyse for the entire duration, rather than stoping when all pids are found  
__info__ (boolean                           , default false): monitor PID info changes  
__pcr__ (boolean                            , default false): dump M2TS PCR info  
__speed__ (number                           , default 1.0): set playback command speed. If speed is negative and start is 0, start is set to -1  
__start__ (number                           , default 0.0): set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__dur__ (fraction                           , default 0/0): set inspect duration  
__analyze__ (boolean                        , default false): analyse sample content (NALU, OBU). This will force XML formatting  
__xml__ (boolean                            , default false): use xml formatting. This disables any custom format set through fmt option  
__test__ (unsigned int                      , default no, Enum: no|noprop|network|encode): skip some properties  
- no: no properties skipped  
- noprop: all properties/info changes on pid are skipped, only packets are dumped  
- network: URL/path dump, cache state, file size properties skipped (used for hashing network results)  
- encode: same as network plus skip decoder config (used for hashing encoding results)  
  
  
