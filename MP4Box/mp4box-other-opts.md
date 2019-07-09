[**HOME**](Home) » [**MP4Box**](MP4Box) » Other Features<!-- automatically generated - do not edit, patch gpac/applications/mp4box/main.c -->

# Hinting Options  
  
IsoMedia hinting consists in creating special tracks in the file that contain transport protocol specific information and optionally multiplexing information. These tracks are then used by the server to create the actual packets being sent over the network, in other words they provide the server with hints on how to build packets, hence their names `hint tracks`.  
MP4Box supports creation of hint tracks for RTSP servers supporting these such as QuickTime Streaming Server, DarwinStreaming Server or 3GPP-compliant RTSP servers.  
_Note: GPAC streaming tools [rtp output](rtpout) and [rtsp server](rtspout) do not use hint tracks, they use on-the-fly packetization from any media sources, not just MP4_  
    
Options:  
<a id="hint">__-hint__</a> (boolean):    hint the file for RTP/RTSP  
<a id="hint">__-hint__</a> (int, default: __1450__): specify RTP MTU (max size) in bytes (this includes 12 bytes RTP header)  
<a id="copy">__-copy__</a> (boolean):    copy media data to hint track rather than reference (speeds up server but takes much more space)  
<a id="multi">__-multi__</a>  `[maxptime]` (int): enable frame concatenation in RTP packets if possible (with max duration 100 ms or `maxptime` ms if given)  
<a id="rate">__-rate__</a> (int, default: __90000__): specify rtp rate in Hz when no default for payload  
<a id="mpeg4">__-mpeg4__</a> (boolean):  force MPEG-4 generic payload whenever possible  
<a id="latm">__-latm__</a> (boolean):    force MPG4-LATM transport for AAC streams  
<a id="static">__-static__</a> (boolean): enable static RTP payload IDs whenever possible (by default, dynamic payloads are always used)  
<a id="add-sdp">__-add-sdp__</a> (string): add given SDP string to hint track (`ID:string`) or movie (`string`)  
<a id="unhint">__-unhint__</a> (boolean): remove all hinting information from file  
<a id="group-single">__-group-single__</a> (boolean): put all tracks in a single hint group  
<a id="ocr">__-ocr__</a> (boolean):      force all MPEG-4 streams to be synchronized (MPEG-4 Systems only)  
<a id="rap">__-rap__</a> (boolean):      signal random access points in RTP packets (MPEG-4 Systems)  
<a id="ts">__-ts__</a> (boolean):        signal AU Time Stamps in RTP packets (MPEG-4 Systems)  
<a id="size">__-size__</a> (boolean):    signal AU size in RTP packets (MPEG-4 Systems)  
<a id="idx">__-idx__</a> (boolean):      signal AU sequence numbers in RTP packets (MPEG-4 Systems)  
<a id="iod">__-iod__</a> (boolean):      prevent systems tracks embedding in IOD (MPEG-4 Systems), not compatible with [-isma](#isma)  

# ATSC 3.0 Grabber Options  
  
MP4Box can be used to grab files from an ATSC 3.0 ROUTE session and records them to disk.  
    
_Note: On OSX with VM packet replay you will need to force mcast routing_  
Example
```
route add -net 239.255.1.4/32 -interface vboxnet0
```  
    
Options  
<a id="atsc">__-atsc__</a> (boolean):    enable ATSC 3.0 reader  
<a id="ifce">__-ifce__</a> (string):     IP address of network interface to use  
<a id="dir">__-dir__</a> (string):       local filesystem path to which the files are written. If not set, nothing is written to disk  
<a id="service">__-service__</a> (int):  ID of the service to grab  
* not set or -1: all services are dumped  
* 0: no services are dumped  
* -2: the first service found is used  
* positive: tunes to given service ID  
  
<a id="nb-segs">__-nb-segs__</a> (int, default: __-1__): set max segments to keep on disk per stream, `-1` keeps all  
<a id="atsc-stats">__-atsc-stats__</a> (int): print stats every N seconds  
