[**HOME**](Home) » [**Filters**](Filters) » Inspect packets
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# inspect  
  
Description: Inspect packets  
  
The inspector filter can be used to dump pid and packets. Te default options load only pid changes.  
The packet inspector mode can be configured to dump specific properties of packets using the fmt option.  
When the option is not present, all properties are dumped. Otherwise, only properties identified by $TOKEN$ are printed use $, @ or % for TOKEN separator. TOKEN can be:  
- pn: packet (frame in framed mode) number  
- dts: decoding time stamp in stream timescale, N/A if not available  
- ddts: difference between current and previous packet's decoding time stamp in stream timescale, N/A if not available  
- cts: composition time stamp in stream timescale, N/A if not available  
- dcts: difference between current and previous packet's composition time stamp in stream timescale, N/A if not available  
- ctso: difference between composition time stamp and decoding time stamp in stream timescale, N/A if not available  
- dur: duration in stream timescale  
- frame: framing status: frame_full (complete AU), frame_start, , frame_end, frame_cont  
- sap or rap: SAP type of the frame  
- ilace: interlacing flag (0: progressive, 1: top field, 2: bottom field)  
- corr: corrupted packet flag  
- seek: seek flag  
- bo: byte offset in source, N/A if not available  
- roll: roll info  
- crypt: crypt flag  
- vers: carrousel version number  
- size: size of packet  
- crc: 32 bit CRC of packet  
- lf: insert linefeed  
- cr: insert carriage return  
- data: hex dump of packet - WARNING, THIS IS BIG !!  
- lp: leading picture flag  
- depo: depends on other packet flag  
- depf: is depended on other packet flag  
- red: redundant coding flag  
- ck: clock type (used for PCR discontinuities)  
- Property name or 4cc.  
- pid.P4CC: PID property 4CC  
- pid.PropName: PID property name  
  
EX: fmt="PID $pid.ID$ packet $pn$ DTS $dts$ CTS $cts$ $lf$" dumps packet number, cts and dts, eg "PID 1 packet 10 DTS 100 CTS 108 \n"   
  
An unrecognized keywork or missing property will resolve to an empty string  
  
_Note: when dumping in interleaved mode, there is no guarantee that the packets will be dumped in their original sequence order_  
since the inspector fetches one packet at a time on each PID  
  
  

# Options    
  
__log__ (string                              Default stderr.  minmax: fileName or stderr or stdout.):    
	set inspect log filename  
__mode__ (unsigned int                       Default pck.  Enum: pck|blk|frame|raw.):    
	dump mode  
- pck: dumps full packet  
- blk: dumps packets before reconstruction  
- frame: force reframer  
- raw: dumps source packets without demuxing  
  
__interleave__ (boolean                      Default true. ):    
	dump packets as they are received on each pid. If false, report per pid is generated  
__deep__ (boolean                            Default false. ):    
	dump packets along with PID state change - implied when fmt is set  
__props__ (boolean                           Default true. ):    
	dump packet properties - ignored when fmt is set, see filter help  
__dump_data__ (boolean                       Default false.  Updatable):    
	enable full data dump, WARNING heavy - ignored when fmt is set, see filter help  
__fmt__ (string                              No default.  Updatable):    
	set packet dump format - see filter help  
__hdr__ (boolean                             Default true. ):    
	print a header corresponding to fmt string without '$ 'or "pid."  
__all__ (boolean                             Default false. ):    
	analyse for the entire duration, rather than stoping when all pids are found  
__info__ (boolean                            Default false. ):    
	monitor PID info changes  
__pcr__ (boolean                             Default false. ):    
	dump M2TS PCR info  
__speed__ (number                            Default 1.0. ):    
	set playback command speed. If speed is negative and start is 0, start is set to -1  
__start__ (number                            Default 0.0. ):    
	set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__dur__ (fraction                            Default 0/0. ):    
	set inspect duration  
__analyze__ (boolean                         Default false. ):    
	analyse sample content (NALU, OBU). This will force XML formatting  
__xml__ (boolean                             Default false. ):    
	use xml formatting. This disables any custom format set through fmt option  
__test__ (unsigned int                       Default no.  Enum: no|noprop|network|encode.):    
	skip some properties  
- no: no properties skipped  
- noprop: all properties/info changes on pid are skipped, only packets are dumped  
- network: URL/path dump, cache state, file size properties skipped (used for hashing network results)  
- encode: same as network plus skip decoder config (used for hashing encoding results)  
  
  
