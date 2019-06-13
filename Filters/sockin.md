[**HOME**](Home) » [**Filters**](Filters) » UDP/TCP input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# sockin  
  
Description: UDP/TCP input  
  
This filter handles generic TCP and UDP input sockets. It can also probe for MPEG-2 TS over RTP input. Probing of MPEG-2 TS over UDP/RTP is enabled by default but can be turned off.  
  
Format of data can be specified by setting either ext or mime option. If not set, the format will be guessed by probing the first data packet  
  
UDP sockets are used for source URLs formatted as udp://NAME  
TCP sockets are used for source URLs formatted as tcp://NAME  
UDP unix domain sockets are used for source URLs formatted as udpu://NAME  
TCP unix domain sockets are used for source URLs formatted as tcpu://NAME  
  
On OSX with VM packet replay you will need to force multicast routing, eg: route add -net 239.255.1.4/32 -interface vboxnet0  
  

# Options    
  
<a id="src">__src__</a> (string, no default  
): location of source content  
<a id="block_size">__block_size__</a> (unsigned int, default: _10000_  
): block size used to read socket  
<a id="sockbuf">__sockbuf__</a> (unsigned int, default: _65536_  
): socket max buffer size  
<a id="port">__port__</a> (unsigned int, default: _1234_  
): default port if not specified  
<a id="ifce">__ifce__</a> (string, no default  
): default multicast interface  
<a id="listen">__listen__</a> (boolean, default: _false_  
): indicate the input socket works in server mode  
<a id="ka">__ka__</a> (boolean, default: _false_  
): keep socket alive if no more connections  
<a id="maxc">__maxc__</a> (unsigned int, default: _+I_  
): max number of concurrent connections  
<a id="tsprobe">__tsprobe__</a> (boolean, default: _true_  
): probe for MPEG-2 TS data, either RTP or raw UDP. Disabled if mime or ext are given and don't match MPEG-2 TS mimes/extensions  
<a id="ext">__ext__</a> (string, no default  
): indicate file extension of udp data  
<a id="mime">__mime__</a> (string, no default  
): indicate mime type of udp data  
<a id="block">__block__</a> (boolean, default: _false_  
): set blocking mode for socket(s)  
<a id="timeout">__timeout__</a> (unsigned int, default: _5000_  
): set timeout in ms for UDP socket(s)  
<a id="reorder_pck">__reorder_pck__</a> (unsigned int, default: _100_  
): number of packets delay for RTP reordering (M2TS over RTP)   
<a id="reorder_delay">__reorder_delay__</a> (unsigned int, default: _10_  
): number of ms delay for RTP reordering (M2TS over RTP)  
  
