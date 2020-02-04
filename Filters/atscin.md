[**HOME**](Home) » [**Filters**](Filters) » ATSC input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# ATSC input  
  
Register name used to load filter: __atscin__  
  
This filter is a receiver for ATSC 3.0 ROUTE sessions. Source is identified using the string `atsc://`.  
The filter can work in cached mode, source mode or standalone mode.  

# Cached mode  
  
The cached mode is the default filter behaviour. It populates GPAC HTTP Cache with the recieved files, using `http://gpatsc/serviceN/` as service root, N being the ATSC service ID.  
In cached mode, repeated files are always send.  
    
The cached MPD is assigned the following headers:  
* x-dash-atsc: integer value, indicates the ATSC service ID.  
* x-dash-first-seg: string value, indicates the name of the first segment completely retrieved from the broadcast.  
* x-atsc-loop: boolean value, if yes indicates a loop in the service has been detected (usually pcap replay loop).  
    
The cached files are assigned the following headers:  
* x-atsc: boolean value, if yes indicates the file comes from an ATSC session.  
  

# Source mode  
  
In source mode, the filter outputs files on a single output pid of type `file`. The files are dispatched once fully received, the output pid carries a sequence of complete files. Repeated files are not sent unless requested.  
If needed, one pid per TSI can be used rather than a single pid. This avoids mixing files of different mime types on the same pid (e.g. mpd and isobmff).  
Example
```
gpac -i atsc://cache=false -o $ServiceID$/$File$:dynext
```  
This will grab the files and forward them as output PIDs, consumed by the [fout](fout) filter.  
  

# Standalone mode  
  
In standalone mode, the filter does not produce any output pid and writes received files to the [odir](#odir) directory.  
Example
```
gpac -i atsc://odir=output
```  
This will grab the files and write them to `output` directory.  
  

# Interface setup  
  
On some systems (OSX), when using VM packet replay, you may need to force multicast routing on your local interface.  
You will have to do this for the base ATSC3 multicast (224.0.23.60):  
Example
```
route add -net 224.0.23.60/32 -interface vboxnet0
```  
and on each service multicast:  
Example
```
route add -net 239.255.1.4/32 -interface vboxnet0
```  
  
  

# Options    
  
<a id="src">__src__</a> (string):        location of source content - see filter help  
<a id="ifce">__ifce__</a> (string):      default interface to use for multicast. If NULL, the default system interface will be used  
<a id="cache">__cache__</a> (boolean, default: _true_): indicate the files should populate GPAC HTTP cache - see filter help  
<a id="tunein">__tunein__</a> (int, default: _-2_): service ID to bootstrap on. 0 means tune to no service, -1 tune all services -2 means tune on first service found  
<a id="buffer">__buffer__</a> (unsigned int, default: _0x80000_): receive buffer size to use in bytes  
<a id="timeout">__timeout__</a> (unsigned int, default: _5000_): timeout in ms after which tunein fails  
<a id="kc">__kc__</a> (boolean, default: _false_): keep corrupted file  
<a id="sr">__sr__</a> (boolean, default: _true_): skip repeated files - ignored in [cache](#cache) mode  
<a id="stsi">__stsi__</a> (boolean, default: _false_): define one output pid per tsi/serviceID - ignored in [cache](#cache) mode, see filter help  
<a id="stats">__stats__</a> (unsigned int, default: _1000_): log statistics at the given rate in ms (0 disables stats)  
<a id="tsidbg">__tsidbg__</a> (unsigned int, default: _0_): gather only objects with given TSI (debug)  
<a id="max_segs">__max_segs__</a> (unsigned int, default: _0_): maximum number of segments to keep - ignored in [cache](#cache) mode  
<a id="odir">__odir__</a> (string):      output directory for stand-alone mode - see filter help  
<a id="reorder">__reorder__</a> (boolean, default: _false_): ignore order flag in ROUTE/LCT packets, avoiding considering object done when TOI changes  
<a id="rtimeout">__rtimeout__</a> (unsigned int, default: _5000_): default timeout in ms to wait when gathering out-of-order packets  
  
