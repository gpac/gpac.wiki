[**HOME**](Home) » [**MP4Box**](MP4Box) » General Options<!-- automatically generated - do not edit, patch gpac/applications/mp4box/main.c -->

# General Options  
  
MP4Box is a multimedia packager, with a vast number of functionalities: conversion, splitting, hinting, dumping, DASH-ing, encryption and others.  
MP4Box provides a large set of options, classified by categories (see [-h](#h)). These options do not follow any particular ordering.  
MP4Box performs in-place rewrite of IsoMedia files (the input file is overwritten). You can change this behaviour by using the [out](#out) option.  
MP4Box stores by default the file with 0.5 second interleaving and meta-data (`moov`...) at the beginning, making it suitable for HTTP streaming. This may however takes longer to store the file, use [flat](#flat) to change this behaviour.  
MP4Box usually generates a temporary file when creating a new IsoMedia file. The location of this temporary file is OS-dependent, and it may happen that the drive/partition the temporary file is created on has not enough space or no write access. In such a case, you can specify a temporary file location with [tmp](#tmp).  
_Note: Track operations identify tracks through their ID, not their order_  
    

# File Splitting and Concatenation  
  
MP4Box can split IsoMedia files by size, duration or extract a given part of the file to new IsoMedia file(s). This process requires that at most one track in the input file has non random-access points (typically one video track at most). This process will also ignore all MPEG-4 Systems tracks and hint tracks, but will try to split private media tracks.  
_Note: The input file must have enough random access points in order to be split. This may not be the case with some video files where only the very first sample of the video track is a key frame (many 3GP files with H263 video are recorded that way). In order to split such files you will have to use a real video editor and re-encode the content._  
_Note: You can add media to a file and split it in the same pass. In this case, the destination file (the one which would be obtained without spliting) will not be stored._  
<a id="mem-track">__-mem-track__</a> (boolean): enable memory tracker  
<a id="mem-track">__-mem-track__</a> (boolean): enable memory tracker with stack dumping  
<a id="inter">__-inter__</a> (number, default: __0.5__): interleave file, producing track chunks with given duration in ms. A value of 0 disables interleaving   
<a id="old-inter">__-old-inter__</a> (number): same as [inter](#inter) but wihout drift correction  
<a id="tight">__-tight__</a> (number):   tight interleaving (sample based) of the file. This reduces disk seek operations but increases file size  
<a id="flat">__-flat__</a> (boolean):    store file with all media data first, non-interleaved. This speeds up writing time when creating new files  
<a id="frag">__-frag__</a> (number):     fragment file, producing track fragments of given duration in ms. This disables interleaving  
<a id="out">__-out__</a> (string):       specify output file name. By default input file is overwritten  
<a id="tmp">__-tmp__</a> (string):       specify directory for temporary file creation  
<a id="co64">__-co64__</a> (boolean):    force usage of 64-bit chunk offsets for ISOBMF files  
<a id="write-buffer">__-write-buffer__</a> (int): specify write buffer in bytes for ISOBMF files to reduce disk IO  
<a id="new">__-new__</a> (boolean):      force creation of a new destination file  
<a id="no-sys">__-no-sys__</a> (boolean): remove all MPEG-4 Systems info except IOD, kept for profiles. This is the default when using [add](#add) and [cat](#cat)  
<a id="no-sys">__-no-sys__</a> (boolean): remove MPEG-4 InitialObjectDescriptor from file  
<a id="mfra">__-mfra__</a> (boolean):    insert movie fragment random offset when fragmenting file (ignored in dash mode)  
<a id="isma">__-isma__</a> (boolean):    rewrite the file as an ISMA 1.0 file  
<a id="ismax">__-ismax__</a> (boolean):  same as [isma](#isma) and remove all clock references  
<a id="3gp">__-3gp__</a> (boolean):      rewrite as 3GPP(2) file (no more MPEG-4 Systems Info), always enabled if destination file extension is `.3gp`, `.3g2` or `.3gpp`. Some tracks may be removed in the process  
<a id="ipod">__-ipod__</a> (boolean):    rewrite the file for iPod/old iTunes  
<a id="psp">__-psp__</a> (boolean):      rewrite the file for PSP devices  
<a id="brand">__-brand__</a> (string):   set major brand of file (`ABCD`) or brand with optionnal version (`ABCD:v`)  
<a id="ab">__-ab__</a> (string):         add given brand to file's alternate brand list  
<a id="rb">__-rb__</a> (string):         remove given brand to file's alternate brand list  
<a id="cprt">__-cprt__</a> (string):     add copyright string to file  
<a id="chap">__-chap__</a> (string):     add chapter information from given file  
<a id="set-track-id">__-set-track-id__</a>  `id1:id2` (string): change id of track with id1 to id2  
<a id="swap-track-id">__-swap-track-id__</a>  `id1:id2` (string): swap the id between tracks with id1 to id2  
<a id="rem">__-rem__</a> (int):          remove given track from file  
<a id="rap">__-rap__</a> (int):          remove all non-RAP samples from given track  
<a id="refonly">__-refonly__</a> (int):  remove all non-reference pictures from given track  
<a id="enable">__-enable__</a> (int):    enable given track  
<a id="disable">__-disable__</a> (int):  disable given track  
<a id="timescale">__-timescale__</a> (int, default: __600__): set movie timescale to given value (ticks per second)  
<a id="lang">__-lang__</a>  `[ID=]LAN` (string): set language. LAN is the BCP-47 code (eng, en-UK, ...). If no track ID is given, sets language to all tracks  
<a id="delay">__-delay__</a>  `ID=TIME` (string): set track start delay in ms  
<a id="par">__-par__</a>  `ID=PAR` (string): set visual track pixel aspect ratio. PAR is `N:D` or `none`  
<a id="clap">__-clap__</a>  `ID=CLAP` (string): set visual track clean aperture. CLAP is `Wn:Wd:Hn:Hd:HOn:HOd:VOn:VOd` or `none`  
* n, d: numerator, denominator  
* W, H, HO, VO: clap width, clap height, clap horizontal offset, clap vertical offset  
  
  
<a id="mx">__-mx__</a>  `ID=MX` (string): set track matrix, with MX is M1:M2:M3:M4:M5:M6:M7:M8:M9 in 16.16 fixed point intergers or hexa  
<a id="name">__-name__</a>  `ID=NAME` (string): set track handler name to NAME (UTF-8 string)  
<a id="itags">__-itags__</a>  `tag1[:tag2]` (string): set iTunes tags to file - see [tag-list](#tag-list)  
  
<a id="split">__-split__</a> (string):   split in files of given max duration, starting each file at RAP  
<a id="split-size">__-split-size__</a> __-splits__ (string): split in files of given max size (in kb)  
<a id="split-rap">__-split-rap__</a> __-splitr__ (string): split in files at each new RAP  
<a id="split-chunk">__-split-chunk__</a> __-splitx__  `S:E` (string): extract a new file from `S` (number of seconds) to `E` with `E` a number (in seconds), `end` or `end-N`, N being the desired number of seconds before the end  
<a id="splitz">__-splitz__</a>  `S:E` (string): same as -split-chunk, but adjust the end time to be before the last RAP sample  
<a id="group-add">__-group-add__</a> (string): create a new grouping information in the file. Format is a colon-separated list of following options:  
* refTrack=ID: ID of the track used as a group reference. If not set, the track will belong to the same group as the previous trackID specified. If 0 or no previous track specified, a new alternate group will be created  
* switchID=ID: ID of the switch group to create. If 0, a new ID will be computed for you. If <0, disables SwitchGroup  
* criteria=string: list of space-separated 4CCs.  
* trackID=ID: ID of the track to add to this group.  
    

__Warning: Options modify state as they are parsed, `trackID=1:criteria=lang:trackID=2` is different from `criteria=lang:trackID=1:trackID=2`__  
  
  
  
<a id="group-rem-track">__-group-rem-track__</a> (int): remove given track from its group  
<a id="group-rem">__-group-rem__</a> (int): remove the track's group  
  
<a id="group-clean">__-group-clean__</a> (string): remove all group information from all tracks  
  
<a id="ref">__-ref__</a>  `id:XXXX:refID` (string): add a reference of type 4CC from track ID to track refID  
  
<a id="keep-utc">__-keep-utc__</a> (boolean): keep UTC timing in the file after edit  
  
<a id="udta">__-udta__</a>  ID:[OPTS] (string): set udta for given track or movie if ID is 0. OPTS is a colon separated list of:  
* type=CODE: 4CC code of the UDTA (not needed for `box=` option)  
* box=FILE: location of the udta data, formatted as serialized boxes  
* box=base64,DATA: base64 encoded udta data, formatted as serialized boxes  
* src=FILE: location of the udta data (will be stored in a single box of type CODE)  
* src=base64,DATA: base64 encoded udta data (will be stored in a single box of type CODE)  
_Note: If no source is set, UDTA of type CODE will be removed_  
  
  

# Extracting Options  
  
MP4Box can be used to extract media tracks from MP4 files. If you need to convert these tracks however, please check the [filterd doc](Filters).  
    
Options:  
<a id="raw">__-raw__</a> (string):       extract given track in raw format when supported. Use `ID:output=FileName` to set output file name  
<a id="raws">__-raws__</a> (string):     extract each sample of the given track to a file. Use `ID:N`to extract the Nth sample  
<a id="nhnt">__-nhnt__</a> (int):        extract given track to [NHNT](nhntr) format  
<a id="nhml">__-nhml__</a> (string):     extract given track to [NHML](nhmlr) format. Use `ID:full` for full NHML dump  
<a id="webvtt-raw">__-webvtt-raw__</a> (string): extract given track as raw media in WebVTT as metadata. Use `ID:embedded` to include media data in the WebVTT file  
<a id="single">__-single__</a> (int):    extract given track to a new mp4 file  
<a id="six">__-six__</a> (int):          extract given track as raw media in __experimental__ XML streaming instructions  
<a id="avi">__-avi__</a> (int):          extract given track to an avi file  
<a id="avi">__-avi__</a> (int):          same as [raw](#raw) but defaults to QCP file for EVRC/SMV  
<a id="aviraw">__-aviraw__</a> (string, values: _video|audio_): extract AVI track in raw format; parameter can be `video`, `audio`or `audioN`  
<a id="saf">__-saf__</a> (boolean):      remux file to SAF multiplex  
<a id="dvbhdemux">__-dvbhdemux__</a> (boolean): demux DVB-H file into IP Datagrams sent on the network  
<a id="raw-layer">__-raw-layer__</a> (int): same as [raw](#raw) but skips SVC/MVC/LHVC extractors when extracting  
<a id="diod">__-diod__</a> (boolean):    extract file IOD in raw format  

# File Dumping  
  
    
MP4Box has many dump functionalities, from simple track listing to more complete reporting of special tracks.  
    
Options:  
<a id="stdb">__-stdb__</a> (boolean):    dump/write to stdout and assume stdout is opened in binary mode  
<a id="stdb">__-stdb__</a> (boolean):    dump/write to stdout  and try to reopen stdout in binary mode  
<a id="info">__-info__</a> (string):     print movie info (no parameter) or track info with specified ID  
<a id="diso">__-diso__</a> (boolean):    dump IsoMedia file boxes in XML output  
<a id="dxml">__-dxml__</a> (boolean):    dump IsoMedia file boxes and known track samples in XML output  
<a id="bt">__-bt__</a> (boolean):        dump scene to BT format  
<a id="xmt">__-xmt__</a> (boolean):      dump scene to XMT format  
<a id="wrl">__-wrl__</a> (boolean):      dump scene to VRML format  
<a id="x3d">__-x3d__</a> (boolean):      dump scene to X3D XML format  
<a id="x3dc">__-x3dc__</a> (boolean):    dump scene to X3D VRML format  
<a id="lsr">__-lsr__</a> (boolean):      dump scene to LASeR XML (XSR) format  
<a id="drtp">__-drtp__</a> (boolean):    dump rtp hint samples structure to XML output  
<a id="dts">__-dts__</a> (boolean):      print sample timing, size and position in file to text output  
<a id="dtsx">__-dtsx__</a> (boolean):    same as [dts](#dts) but does not print offset  
<a id="dtsc">__-dtsc__</a> (boolean):    same as [dts](#dts) but analyse each sample for duplicated dts/cts - slow !  
  
<a id="dtsxc">__-dtsxc__</a> (boolean):  same as [dtsc](#dtsc) but does not print offset - slow !  
  
<a id="dnal">__-dnal__</a> (int):        print NAL sample info of given track  
<a id="dnalc">__-dnalc__</a> (int):      print NAL sample info of given track, adding CRC for each nal  
<a id="sdp">__-sdp__</a> (boolean):      dump SDP description of hinted file  
<a id="dsap">__-dsap__</a> (int):        dump DASH SAP cues (see -cues) for a given track  
<a id="dsaps">__-dsaps__</a> (int):      same as [dsap](#dsap) but only print sample number  
<a id="dsapc">__-dsapc__</a> (int):      same as [dsap](#dsap) but only print CTS  
<a id="dsapd">__-dsapd__</a> (int):      same as [dsap](#dsap) but only print DTS, `-dsapp` to only print presentation time  
<a id="dsapp">__-dsapp__</a> (int):      same as [dsap](#dsap) but only print presentation time  
<a id="dcr">__-dcr__</a> (boolean):      dump ISMACryp samples structure to XML output  
<a id="dump-cover">__-dump-cover__</a> (boolean): extract cover art  
<a id="dump-chap">__-dump-chap__</a> (boolean): extract chapter file  
<a id="dump-chap-ogg">__-dump-chap-ogg__</a> (boolean): extract chapter file as OGG format  
<a id="dump-udta">__-dump-udta__</a>  `[ID:]4cc` (string): extract udta for the given 4CC. If `ID` is given, dumps from UDTA of the given track ID, otherwise moov is used  
<a id="mergevtt">__-mergevtt__</a> (boolean): merge vtt cues while dumping  
<a id="ttxt">__-ttxt__</a> (int):        convert input subtitle to GPAC TTXT format if no parameter. Otherwise, dump given text track to GPAC TTXT format  
<a id="srt">__-srt__</a> (boolean):      convert input subtitle to SRT format if no parameter. Otherwise, dump given text track to SRT format  
<a id="rip-mpd">__-rip-mpd__</a> (boolean): download manifest and segments of an MPD. Does not work with live sessions  
<a id="stat">__-stat__</a> (boolean):    generate node/field statistics for scene  
<a id="stats">__-stats__</a> (boolean):  generate node/field statistics per Access Unit  
<a id="statx">__-statx__</a> (boolean):  generate node/field statistics for scene after each AU  
<a id="hash">__-hash__</a> (boolean):    generate SHA-1 Hash of the input file  
<a id="-comp">__--comp__</a> (string):   replace with compressed version all top level box types given as parameter, formated as `orig_4cc_1=comp_4cc_1[,orig_4cc_2=comp_4cc_2]`  
<a id="bin">__-bin__</a> (boolean):      convert input XML file using NHML bitstream syntax to binary  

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
<a id="iod">__-iod__</a> (boolean):      prevent systems tracks embedding in IOD (MPEG-4 Systems), not compatible with [isma](#isma)  

# Encryption/Decryption Options  
  
MP4Box supports encryption and decryption of ISMA, OMA and CENC content, see [encryption filter `gpac -h cecrypt`](cecrypt).  
It requires a specific XML file called `CryptFile`, whose syntax is available at https://github.com/gpac/gpac/wiki/Common-Encryption  
    
Options:  
<a id="crypt">__-crypt__</a> (string):   encrypt the input file using the given CryptFile  
<a id="decrypt">__-decrypt__</a>  `[drm_file]` (string): decrypt the input file, potentially using the given CryptFile. If not given, will fail if the key management system is not supported  
<a id="set-kms">__-set-kms__</a> (string): change ISMA/OMA KMS location for all tracks, or for a given one if `ID=kms_uri`is used  

# Meta and HEIF Options  
  
IsoMedia files can be used as generic meta-data containers, for examples storing XML information and sample images for a movie. The resulting file may not always contain a movie as is the case with some HEIF files or MPEG-21 files.  
    
These information can be stored at the file root level, as is the case for MPEG-21 file format, or at the moovie or track level for a regular movie.<a id="set-meta">__-set-meta__</a>  `ABCD[:tk=ID]` (string): set meta box type, with `ABCD` the four char meta type (NULL or 0 to remove meta)  
* tk not set: use root (file) meta  
* ID == 0: use moov meta  
* ID != 0: use meta of given track  
  
<a id="add-items">__-add-items__</a> (string): add resource to meta, with parameter syntax `file_path[:opt1:optN]`  
* file_path `this` or `self`: item is the file itself  
* tk=ID: meta location (file, moov, track)  
* name=str: item name  
* type=itype: item 4cc type (not needed if mime is provided)  
* mime=mtype: item mime type  
* encoding=enctype: item content-encoding type  
* id=ID: item ID  
* ref=4cc,id: reference of type 4cc to an other item  
  
<a id="add-image">__-add-image__</a> (string): add the given file (with parameters) as HEIF image item. Same syntax as [add-item](#add-item)  
* name=str: see [add-item](#add-item)  
* id=id: see [add-item](#add-item)  
* ref=4cc, id: see [add-item](#add-item)  
* primary: indicate that this item should be the primary item.  
* time=t: use the next sync sample after time t (float, in sec, default 0)  
* split_tiles: for an HEVC tiled image, each tile is stored as a separate item  
* rotation=a: set the rotation angle for this image to 90*a degrees anti-clockwise.  
* hidden: indicate that this image item should be hidden.  
* icc_path: path to icc to add as colr.  
* alpha: indicate that the image is an alpha image (should use ref=auxl also)  
  
<a id="rem-item">__-rem-item__</a>  `item_ID[:tk=ID]` (string): remove resource from meta  
<a id="set-primary">__-set-primary__</a>  `item_ID[:tk=ID]` (string): set item as primary for meta  
<a id="set-xml">__-set-xml__</a>  `xml_file_path[:tk=ID][:binary]` (string): set meta XML data  
<a id="rem-xml">__-rem-xml__</a>  `[tk=ID]` (string): remove meta XML data  
<a id="dump-xml">__-dump-xml__</a>  `file_path[:tk=ID]` (string): dump meta XML to file  
<a id="dump-item">__-dump-item__</a>  `item_ID[:tk=ID][:path=fileName]` (string): dump item to file  
<a id="package">__-package__</a> (string): package input XML file into an ISO container, all media referenced except hyperlinks are added to file  
<a id="package">__-package__</a> (string): package input XML file into an MPEG-U widget with ISO container, all files contained in the current folder are added to the widget package  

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
_Note: cannot be used with [shadow](#shadow)_  
<a id="shadow">__-shadow__</a> (int):    force BIFS sync shadow sample generation every given time in ms.  
_Note: cannot be used with [sync](#sync)_  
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

# ATSC 3.0 reader Options  
  
    
On OSX with VM packet replay you will need to force mcast routing, eg:  
route add -net 239.255.1.4/32 -interface vboxnet0  
    
Options  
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
