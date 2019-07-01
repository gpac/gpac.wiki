[**HOME**](Home) » [**Filters**](Filters) » GSF Muxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# GSF Muxer  
  
Register name used to load filter: __gsfmx__  
  
This filter provides GSF (_GPAC Super/Simple/Serialized/Stream/State Format_) multiplexing.  
It serializes the stream states (config/reconfig/info update/remove/eos) and packets of input PIDs. This allows either saving to file a session, or forwarding the state/data of streams to another instance of GPAC using either pipes or sockets. Upstream events are not serialized.  
  
The default behaviour does not insert sequence numbers. When running over general protocols not ensuring packet order, this should be inserted.  
The serializer sends tune-in packets (global and per pid) at the requested carousel rate - if 0, no carousel. These packets are marked as redundant so that they can be discarded by output filters if needed  
  
The stream format can be encrypted in AES 128 CBC mode. For all packets, the packet header (header, size, frame size/block offset and optionnal seq num) are in the clear and the followings byte until the last byte of the last multiple of block size (16) fitting in the payload are encrypted.  
For data packets, each fragment is encrypted individually to avoid error propagation in case of losses.  
For other packets, the entire packet is encrypted before fragmentation (fragments cannot be processed individually).  
For header/tunein packets, the first 25 bytes after the header are in the clear (signature,version,IV and pattern).  
The [IV](#IV) is constant to avoid packet overhead, randomly generated if not set and sent in the initial stream header. Pattern mode can be used (cf CENC cbcs) to encrypt K block and leave N blocks in the clear.  
  
The header/tunein packet may get quite big when all pid properties are kept. In order to help reduce its size, the [minp](#minp) option can be used: this will remove all built-in properties marked as dropable (cf property help) as well as all non built-in properties.  
The [skp](#skp) option may also be used to specify which property to drop:  
Example
```
skp="4CC1,Name2
```  
This will remove properties of type 4CC1 and properties (built-in or not) of name Name2.  
  
  
  

# Options    
  
<a id="sigsn">__sigsn__</a> (boolean, default: _false_): signal packet sequence number after header field and before size field. Sequence number is per PID, encoded on 16 bits. Header packet does not have a SN  
<a id="sigdur">__sigdur__</a> (boolean, default: _true_): signal duration  
<a id="sigbo">__sigbo__</a> (boolean, default: _false_): signal byte offset  
<a id="sigdts">__sigdts__</a> (boolean, default: _true_): signal decoding timestamp  
<a id="dbg">__dbg__</a> (enum, default: _no_): set debug mode  
* no: disable debug  
* nodata: force packet size to 0  
* nopck: skip packet  
  
<a id="key">__key__</a> (data, no default): encrypt packets using given key - see filter helps  
<a id="IV">__IV__</a> (data, no default): set IV for encryption - a constant IV is used to keep packet overhead small (cbcs-like)  
<a id="pattern">__pattern__</a> (fraction, default: _1/0_): set nb crypt / nb_skip block pattern. default is all encrypted  
<a id="mpck">__mpck__</a> (unsigned int, default: _0_): set max packet size. 0 means no fragmentation (each AU is sent in one packet)  
<a id="magic">__magic__</a> (string, no default): magic string to append in setup packet  
<a id="skp">__skp__</a> (string, no default): comma separated list of pid property names to skip - see filter help  
<a id="minp">__minp__</a> (boolean, default: _false_): include only the minimum set of properties required for stream processing - see filter help  
<a id="crate">__crate__</a> (number, default: _0_): carousel period for tune-in info in seconds - see filter help  
  
