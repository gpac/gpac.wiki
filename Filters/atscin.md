[**HOME**](Home) » [**Filters**](Filters) » ATSC input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# ATSC input  
  
Register name used to load filter: __atscin__  
  
This filter is a receiver for ATSC 3.0 ROUTE sessions. Source is identified using the string `atsc://`.  
The default behaviour is to populate GPAC HTTP Cache with the recieved files, using `http://gpatsc/serviceN/` as service root, N being the ATSC service ID.  
In [cache](#cache) mode, repeated files are always send.  
    
The cached MPD is assigned the following headers:  
* x-dash-atsc: integer value, indicates the ATSC service ID  
* x-dash-first-seg: string value, indicates the name of the first segment completely retrieved from the broadcast  
* x-atsc-loop: boolean value, if yes indicates a loop in the service has been detected  
    
The cached files are assigned the following headers:  
* x-atsc: boolean value, if yes indicates the file comes from an ATSC session  
  
This behaviour can be changed by disabling the cache, in which case the filter will output files on a single output pid of type `file`. The files are dispatched once fully received, the output pid carries a sequence of complete files. Repeated files are not repeated unless requested.  
If needed, one pid per TSI can be used rather than a single pid. This avoids mixing files of different mime types on the same pid (e.g. mpd and isobmff).  
  
On OSX with VM packet replay you will need to force multicast routing on ATSC 3.0 base multicast  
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
  
