[**HOME**](Home) » [**Filters**](Filters) » UDP / TCP socket input
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# sockin  
  
Description: UDP / TCP socket input  
  
This filter handles generic TCP and UDP input sockets. It can also probe for MPEG-2 TS over RTP input. Probing of MPEG-2 TS over UDP/RTP is enabled by default but can be turned off.  
  
Format of data can be specified by setting either ext or mime option. If not set, the format will be guessed by probing the first data packet  
  
UDP sockets are used for source URLs formatted as udp://NAME  
TCP sockets are used for source URLs formatted as tcp://NAME  
UDP unix domain sockets are used for source URLs formatted as udpu://NAME  
TCP unix domain sockets are used for source URLs formatted as tcpu://NAME  
  
On OSX with VM packet replay you will need to force multicast routing, eg: route add -net 239.255.1.4/32 -interface vboxnet0  
  
Options (expert):  
__src__ (string):                           location of source content. No default.  
__block_size__ (unsigned int):              block size used to read socket. Default 10000.  
__sockbuf__ (unsigned int):                 socket max buffer size. Default 65536.  
__port__ (unsigned int):                    default port if not specified. Default 1234.  
__ifce__ (string):                          default multicast interface. No default.  
__listen__ (boolean):                       indicate the input socket works in server mode. Default false.  
__ka__ (boolean):                           keep socket alive if no more connections. Default false.  
__maxc__ (unsigned int):                    max number of concurrent connections. Default +I.  
__tsprobe__ (boolean):                      probe for MPEG-2 TS data, either RTP or raw UDP. Disabled if mime or ext are given and don't match MPEG-2 TS mimes/extensions. Default true.  
__ext__ (string):                           indicate file extension of udp data. No default.  
__mime__ (string):                          indicate mime type of udp data. No default.  
__block__ (boolean):                        set blocking mode for socket(s). Default false.  
__timeout__ (unsigned int):                 set timeout in ms for UDP socket(s). Default 5000.  
__reorder_pck__ (unsigned int):             number of packets delay for RTP reordering (M2TS over RTP) . Default 100.  
__reorder_delay__ (unsigned int):           number of ms delay for RTP reordering (M2TS over RTP). Default 10.  
  
