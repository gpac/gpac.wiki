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
  
__src__ (string                             , no default): location of source content  
__block_size__ (unsigned int                , default 10000): block size used to read socket  
__sockbuf__ (unsigned int                   , default 65536): socket max buffer size  
__port__ (unsigned int                      , default 1234): default port if not specified  
__ifce__ (string                            , no default): default multicast interface  
__listen__ (boolean                         , default false): indicate the input socket works in server mode  
__ka__ (boolean                             , default false): keep socket alive if no more connections  
__maxc__ (unsigned int                      , default +I): max number of concurrent connections  
__tsprobe__ (boolean                        , default true): probe for MPEG-2 TS data, either RTP or raw UDP. Disabled if mime or ext are given and don't match MPEG-2 TS mimes/extensions  
__ext__ (string                             , no default): indicate file extension of udp data  
__mime__ (string                            , no default): indicate mime type of udp data  
__block__ (boolean                          , default false): set blocking mode for socket(s)  
__timeout__ (unsigned int                   , default 5000): set timeout in ms for UDP socket(s)  
__reorder_pck__ (unsigned int               , default 100): number of packets delay for RTP reordering (M2TS over RTP)   
__reorder_delay__ (unsigned int             , default 10): number of ms delay for RTP reordering (M2TS over RTP)  
  
