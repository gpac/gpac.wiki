[**HOME**](Home) » [**MP4Box**](MP4Box) » Scene Description<!-- automatically generated - do not edit, patch gpac/applications/mp4box/main.c -->

# MPEG-4 Scene Encoding Options  
  

## General considerations  
MP4Box supports encoding and decoding of of BT, XMT, VRML and (partially) X3D formats int MPEG-4 BIFS, and encoding and decoding of XSR and SVG into MPEG-4 LASeR  
Any media track specified through a `MuxInfo` element will be imported in the resulting MP4 file.  
See https://github.com/gpac/gpac/wiki/MPEG-4-BIFS-Textual-Format and related pages.  

## Scene Random Access  
MP4Box can encode BIFS or LASeR streams and insert random access points at a given frequency. This is useful when packaging content for broadcast, where users will not turn in the scene at the same time. In MPEG-4 terminology, this is called the _scene carousel_.## BIFS Chunk Processing  
The BIFS chunk encoding mode alows encoding single BIFS access units from an initial context and a set of commands.  
The generated AUs are raw BIFS (not SL-packetized), in files called FILE-ESID-AUIDX.bifs, with FILE the basename of the input file.  
Commands with a timing of 0 in the input will modify the carousel version only (i.e. output context).  
Commands with a timing different from 0 in the input will generate new AUs.  
    
Options:  
<a id="mp4">__-mp4__</a> (boolean):      specify input file is for encoding  
<a id="def">__-def__</a> (boolean):      encode DEF names in BIFS  
<a id="sync">__-sync__</a> (int):        force BIFS sync sample generation every given time in ms.  
_Note: cannot be used with [-shadow](#shadow)_  
<a id="shadow">__-shadow__</a> (int):    force BIFS sync shadow sample generation every given time in ms.  
_Note: cannot be used with [-sync](#sync)_  
<a id="log">__-log__</a> (boolean):      generate scene codec log file if available  
<a id="ms">__-ms__</a> (string):         import tracks from the given file  
<a id="ctx-in">__-ctx-in__</a> (string): specify initial context (MP4/BT/XMT) file for chunk processing. Input file must be a commands-only file  
<a id="ctx-out">__-ctx-out__</a> (string): specify storage of updated context (MP4/BT/XMT) file for chunk processing, optionnal  
<a id="resolution">__-resolution__</a> (int): resolution factor (-8 to 7, default 0) for LASeR encoding, and all coords are multiplied by `2^res` before truncation (LASeR encoding)  
<a id="coord-bits">__-coord-bits__</a> (int): number of bits used for encoding truncated coordinates (0 to 31, default 12) (LASeR encoding)  
<a id="scale-bits">__-scale-bits__</a> (int): extra bits used for encoding truncated scales (0 to 4, default 0) (LASeR encoding)  
<a id="auto-quant">__-auto-quant__</a> (int): resolution is given as if using -resolution but coord-bits and scale-bits are infered (LASeR encoding)  

# Live Scene Encoder Options  
  
The options shall be specified as òpt_name=opt_val.  
Options:  
  
<a id="dst">__-dst__</a> (string):       destination IP  
<a id="port">__-port__</a> (int, default: __7000__): destination port  
<a id="mtu">__-mtu__</a> (int, default: __1450__): path MTU for RTP packets  
<a id="ifce">__-ifce__</a> (string):     IP address of the physical interface to use  
<a id="ttl">__-ttl__</a> (int, default: __1__): time to live for multicast packets  
<a id="sdp">__-sdp__</a> (string, default: __session.sdp__): output SDP file  
<a id="dims">__-dims__</a> (boolean):    turn on DIMS mode for SVG input  
<a id="no-rap">__-no-rap__</a> (boolean): disable RAP sending and carousel generation  
<a id="src">__-src__</a> (string):       source of scene updates  
<a id="rap">__-rap__</a> (int):          duration in ms of base carousel; you can specify the RAP period of a single ESID (not in DIMS) using `ESID=X:time`  
    
Runtime options:  
* q: quits  
* u: inputs some commands to be sent  
* U: same as u but signals the updates as critical  
* e: inputs some commands to be sent without being aggregated  
* E: same as e but signals the updates as critical  
* f: forces RAP sending  
* F: forces RAP regeneration and sending  
* p: dumps current scene  

# SWF Importer Options  
  
  
MP4Box can import simple Macromedia Flash files (".SWF")  
You can specify a SWF input file with '-bt', '-xmt' and '-mp4' options  
    
Options:  
<a id="global">__-global__</a> (boolean): all SWF defines are placed in first scene replace rather than when needed  
<a id="no-ctrl">__-no-ctrl__</a> (boolean): use a single stream for movie control and dictionary (this will disable ActionScript)  
<a id="no-text">__-no-text__</a> (boolean): remove all SWF text  
<a id="no-font">__-no-font__</a> (boolean): remove all embedded SWF Fonts (local playback host fonts used)  
<a id="no-line">__-no-line__</a> (boolean): remove all lines from SWF shapes  
<a id="no-grad">__-no-grad__</a> (boolean): remove all gradients from swf shapes  
<a id="quad">__-quad__</a> (boolean):    use quadratic bezier curves instead of cubic ones  
<a id="xlp">__-xlp__</a> (boolean):      support for lines transparency and scalability  
<a id="flatten">__-flatten__</a> (number): complementary angle below which 2 lines are merged, value `0`means no flattening  
<a id="atsc">__-atsc__</a> (boolean):    enable ATSC 3.O reader  
<a id="ifce">__-ifce__</a> (string):     IP address of network interface to use  
<a id="dir">__-dir__</a> (string):       local filesystem path to which the files are written. If not set, nothing is written to disk  
<a id="service">__-service__</a> (int):  ID of the service to grab  
* not set or -1: all services are dumped  
* 0: no services are dumped  
* -2: the first service found is used  
* positive: tunes to given service ID  
  
<a id="nb-segs">__-nb-segs__</a> (int, default: __-1__): set max segments to keep on disk per stream, `-1` keeps all  
<a id="atsc-stats">__-atsc-stats__</a> (int): print stats every N seconds  
