[**HOME**](Home) » [**Filters**](Filters) » ATSC input
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# atscin  
  
Description: ATSC input  
  
This filter is a receiver for ATSC 3.0 ROUTE sessions. Source is identified using the string atsc://.  
The default behaviour is to populate GPAC HTTP cache with the recieved files, using "http://gpatsc/serviceN/" as service root, N being the ATSC service ID.  
In cache mode, repeated files are always send.  
The cached MPD is assigned the following headers:  
- x-dash-atsc: integer value, indicates the ATSC service ID  
- x-dash-first-seg: string value, indicates the name of the first segment completely retrieved from the broadcast  
- x-atsc-loop: boolean value, if yes indicates a loop in the service has been detected  
The cached files are assigned the following headers:  
- x-atsc: bollean value, if yes indicates the file comes from an ATSC session  
  
This behaviour can be changed by disabling the cache, in which case the filter will output files on a single output pid of type "file". The files are dispatched once fully received, the output pid carries a sequence of complete files. Repeated files are not repeated unless requested.  
If needed, one pid per TSI can be used rather than a single pid. This avoids mixing files of different mime types on the same pid (e.g. mpd and isobmff).  
  
On OSX with VM packet replay you will need to force multicast routing, eg: "route add -net 239.255.1.4/32 -interface vboxnet0"  
  
Options (expert):  
__src__ (string):                           location of source content - see filter help. No default.  
__ifce__ (string):                          default interface to use for multicast. If NULL, the default system interface will be used. No default.  
__cache__ (boolean):                        indicate the files should populate GPAC HTTP cache - see filter help. Default true.  
__service__ (int):                          service ID to bootstrap on. 0 means tune to no service, -1 tune all services -2 means tune on first service found. Default -2.  
__buffer__ (unsigned int):                  receive buffer size to use in bytes. Default 0x80000.  
__timeout__ (unsigned int):                 timeout in ms after which tunein fails. Default 5000.  
__kc__ (boolean):                           keep corrupted file. Default false.  
__sr__ (boolean):                           skip repeated files - ignored in cache mode. Default true.  
__stsi__ (boolean):                         define one output pid per tsi/serviceID - ignored in cache mode, see filter help. Default false.  
  
