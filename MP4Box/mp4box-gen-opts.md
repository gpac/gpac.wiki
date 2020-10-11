[**HOME**](Home) » [**MP4Box**](MP4Box) » General<!-- automatically generated - do not edit, patch gpac/applications/mp4box/main.c -->
# Syntax
MP4Box [option] input [option] [other_dash_inputs]  
    

# General Options  
  
MP4Box is a multimedia packager, with a vast number of functionalities: conversion, splitting, hinting, dumping, DASH-ing, encryption and others.  
MP4Box provides a large set of options, classified by categories (see [-h](#h)). These options do not follow any particular ordering.  
MP4Box performs in-place rewrite of IsoMedia files (the input file is overwritten). You can change this behaviour by using the [-out](#out) option.  
MP4Box stores by default the file with 0.5 second interleaving and meta-data (`moov`...) at the beginning, making it suitable for HTTP streaming. This may however takes longer to store the file, use [-flat](#flat) to change this behaviour.  
MP4Box usually generates a temporary file when creating a new IsoMedia file. The location of this temporary file is OS-dependent, and it may happen that the drive/partition the temporary file is created on has not enough space or no write access. In such a case, you can specify a temporary file location with [-tmp](#tmp).  
_Note: Track operations identify tracks through their ID (usually refered as tkID in the help), not their order._  
Option values:  
Unless specified otherwise, an option of type `integer` expects a trackID value following it.An option of type `boolean` expects no following value.    

# File Splitting and Concatenation  
  
MP4Box can split IsoMedia files by size, duration or extract a given part of the file to new IsoMedia file(s). This process requires that at most one track in the input file has non random-access points (typically one video track at most). This process will also ignore all MPEG-4 Systems tracks and hint tracks, but will try to split private media tracks.  
_Note: The input file must have enough random access points in order to be split. This may not be the case with some video files where only the very first sample of the video track is a key frame (many 3GP files with H263 video are recorded that way). In order to split such files you will have to use a real video editor and re-encode the content._  
_Note: You can add media to a file and split it in the same pass. In this case, the destination file (the one which would be obtained without spliting) will not be stored._  
    
Options:  
<a id="mem-track">__-mem-track__</a>: enable memory tracker  
<a id="mem-track-stack">__-mem-track-stack__</a>: enable memory tracker with stack dumping  
<a id="p">__-p__</a>:          use indicated profile for the global GPAC config. If not found, config file is created. If a file path is indicated, this will load profile from that file. Otherwise, this will create a directory of the specified name and store new config there. Reserved name `0` means a new profile, not stored to disk. Works using -p=NAME or -p NAME  
<a id="inter">__-inter__</a> (number, default: __0.5__): interleave file, producing track chunks with given duration in ms. A value of 0 disables interleaving   
<a id="old-inter">__-old-inter__</a> (number): same as [-inter](#inter) but wihout drift correction  
<a id="tight">__-tight__</a> (number): tight interleaving (sample based) of the file. This reduces disk seek operations but increases file size  
<a id="flat">__-flat__</a>:    store file with all media data first, non-interleaved. This speeds up writing time when creating new files  
<a id="frag">__-frag__</a> (number): fragment file, producing track fragments of given duration in ms. This disables interleaving  
<a id="out">__-out__</a> (string): specify output file name. By default input file is overwritten  
<a id="tmp">__-tmp__</a> (string): specify directory for temporary file creation  
<a id="co64">__-co64__</a>:    force usage of 64-bit chunk offsets for ISOBMF files  
<a id="new">__-new__</a>:      force creation of a new destination file  
<a id="newfs">__-newfs__</a>:  force creation of a new destination file without temp file but interleaving support  
<a id="no-sys">__-no-sys__</a>: remove all MPEG-4 Systems info except IOD, kept for profiles. This is the default when creating regular AV content  
<a id="no-iod">__-no-iod__</a>: remove MPEG-4 InitialObjectDescriptor from file  
<a id="mfra">__-mfra__</a>:    insert movie fragment random offset when fragmenting file (ignored in dash mode)  
<a id="isma">__-isma__</a>:    rewrite the file as an ISMA 1.0 file  
<a id="ismax">__-ismax__</a>:  same as [-isma](#isma) and remove all clock references  
<a id="3gp">__-3gp__</a>:      rewrite as 3GPP(2) file (no more MPEG-4 Systems Info), always enabled if destination file extension is `.3gp`, `.3g2` or `.3gpp`. Some tracks may be removed in the process  
<a id="ipod">__-ipod__</a>:    rewrite the file for iPod/old iTunes  
<a id="psp">__-psp__</a>:      rewrite the file for PSP devices  
<a id="brand">__-brand__</a> (string): set major brand of file (`ABCD`) or brand with optional version (`ABCD:v`)  
<a id="ab">__-ab__</a> (string): add given brand to file's alternate brand list  
<a id="rb">__-rb__</a> (string): remove given brand to file's alternate brand list  
<a id="cprt">__-cprt__</a> (string): add copyright string to file  
<a id="chap">__-chap__</a> (string): set chapter information from given file. The following formats are supported (but cannot be mixed) in the chapter text file:  
  * ZoomPlayer: `AddChapter(nb_frames,chapter name)`, `AddChapterBySeconds(nb_sec,chapter name)` and `AddChapterByTime(h,m,s,chapter name)` with 1 chapter per line  
  * Time codes: `h:m:s chapter_name`, `h:m:s:ms chapter_name` and `h:m:s.ms chapter_name` with 1 chapter per line  
  * SMPTE codes: `h:m:s;nb_f/fps chapter_name` and `h:m:s;nb_f chapter_name` with `nb_f` the number of frames and `fps` the framerate with 1 chapter per line  
  * Common syntax: `CHAPTERX=h:m:s[:ms or .ms]` on first line and `CHAPTERXNAME=name` on next line (reverse order accepted)  
  
<a id="chapqt">__-chapqt__</a> (string): set chapter information from given file, using QT signaling for text tracks  
<a id="set-track-id">__-set-track-id__</a>  `id1:id2` (string): change id of track with id1 to id2  
<a id="swap-track-id">__-swap-track-id__</a>  `id1:id2` (string): swap the id between tracks with id1 to id2  
<a id="rem">__-rem__</a> (int): remove given track from file  
<a id="rap">__-rap__</a> (int): remove all non-RAP samples from given track  
<a id="refonly">__-refonly__</a> (int): remove all non-reference pictures from given track  
<a id="enable">__-enable__</a> (int): enable given track  
<a id="disable">__-disable__</a> (int): disable given track  
<a id="timescale">__-timescale__</a> (int, default: __600__): set movie timescale to given value (ticks per second)  
<a id="lang">__-lang__</a>  `[tkID=]LAN` (string): set language. LAN is the BCP-47 code (eng, en-UK, ...). If no track ID is given, sets language to all tracks  
<a id="delay">__-delay__</a>  `tkID=TIME` (string): set track start delay in ms  
<a id="par">__-par__</a>  `tkID=PAR` (string): set visual track pixel aspect ratio. PAR is:  
  * N:D: set PAR to N:D in track, do not modify the bitstream  
  * wN:D: set PAR to N:D in track and try to modify the bitstream  
  * none: remove PAR info from track, do not modify the bitstream  
  * auto: retrieve PAR info from bitstream and set it in track  
  * force: force 1:1 PAR in track, do not modify the bitstream  
  
<a id="clap">__-clap__</a>  `tkID=CLAP` (string): set visual track clean aperture. CLAP is `Wn,Wd,Hn,Hd,HOn,HOd,VOn,VOd` or `none`  
* n, d: numerator, denominator  
* W, H, HO, VO: clap width, clap height, clap horizontal offset, clap vertical offset  
  
  
<a id="mx">__-mx__</a>  `tkID=MX` (string): set track matrix, with MX is M1:M2:M3:M4:M5:M6:M7:M8:M9 in 16.16 fixed point intergers or hexa  
<a id="name">__-name__</a>  `tkID=NAME` (string): set track handler name to NAME (UTF-8 string)  
<a id="itags">__-itags__</a>  `tag1[:tag2]` (string): set iTunes tags to file, see [-tag-list](#tag-list)  
<a id="tag-list">__-tag-list__</a>: print the set of supported iTunes tags  
<a id="split">__-split__</a> (string): split in files of given max duration  
<a id="split-size">__-split-size__</a>,__-splits__ (string): split in files of given max size (in kb)  
<a id="split-rap">__-split-rap__</a>,__-splitr__ (string): split in files at each new RAP  
<a id="split-chunk">__-split-chunk__</a>,__-splitx__  VAL (string): extract a new file from source. `VAL` can be formated as:  
* `S:E`: `S` (number of seconds) to `E` with `E` a number (in seconds), `end` or `end-N`, N  number of seconds before the end  
* `S-E`: start and end dates, each formatted as `HH:MM:SS.ms` or `MM:SS.ms`  
  
<a id="splitz">__-splitz__</a>  `S:E` (string): same as -split-chunk, but adjust the end time to be before the last RAP sample  
<a id="group-add">__-group-add__</a> (string): create a new grouping information in the file. Format is a colon-separated list of following options:  
* refTrack=ID: ID of the track used as a group reference. If not set, the track will belong to the same group as the previous trackID specified. If 0 or no previous track specified, a new alternate group will be created  
* switchID=ID: ID of the switch group to create. If 0, a new ID will be computed for you. If <0, disables SwitchGroup  
* criteria=string: list of space-separated 4CCs  
* trackID=ID: ID of the track to add to this group  
    

__Warning: Options modify state as they are parsed, `trackID=1:criteria=lang:trackID=2` is different from `criteria=lang:trackID=1:trackID=2`__  
  
  
  
<a id="group-rem-track">__-group-rem-track__</a> (int): remove given track from its group  
<a id="group-rem">__-group-rem__</a> (int): remove the track's group  
  
<a id="group-clean">__-group-clean__</a>: remove all group information from all tracks  
  
<a id="ref">__-ref__</a>  `id:XXXX:refID` (string): add a reference of type 4CC from track ID to track refID  
  
<a id="keep-utc">__-keep-utc__</a>: keep UTC timing in the file after edit  
  
<a id="udta">__-udta__</a>  tkID:[OPTS] (string): set udta for given track or movie if tkID is 0. OPTS is a colon separated list of:  
* type=CODE: 4CC code of the UDTA (not needed for `box=` option)  
* box=FILE: location of the udta data, formatted as serialized boxes  
* box=base64,DATA: base64 encoded udta data, formatted as serialized boxes  
* src=FILE: location of the udta data (will be stored in a single box of type CODE)  
* src=base64,DATA: base64 encoded udta data (will be stored in a single box of type CODE)  
* str=STRING: use the given string as payload for the udta box  
_Note: If no source is set, UDTA of type CODE will be removed_  
  
  
<a id="patch">__-patch__</a>  [tkID=]FILE (string): apply box patch described in FILE, for given trackID if set  
  
<a id="bo">__-bo__</a>:        freeze the order of boxes in input file  
  
<a id="init-seg">__-init-seg__</a> (string): use the given file as an init segment for dumping or for encryption  
  
<a id="zmov">__-zmov__</a>:    compress movie box according to ISOBMFF box compression  
  

# Encryption/Decryption Options  
  
MP4Box supports encryption and decryption of ISMA, OMA and CENC content, see [encryption filter `gpac -h cecrypt`](cecrypt).  
It requires a specific XML file called `CryptFile`, whose syntax is available at https://wiki.gpac.io/Common-Encryption  
    
Options:  
<a id="crypt">__-crypt__</a> (string): encrypt the input file using the given `CryptFile`  
<a id="decrypt">__-decrypt__</a> (string): decrypt the input file, potentially using the given `CryptFile`. If `CryptFile` is not given, will fail if the key management system is not supported  
<a id="set-kms">__-set-kms__</a> (string): change ISMA/OMA KMS location for all tracks, or for a given one if `ID=kms_uri` is used  
# Help Options
<a id="hx">__-hx__</a> (string): look for given string in all possible options  
<a id="nodes">__-nodes__</a>:  list supported MPEG4 nodes  
<a id="node">__-node__</a> (string): get given MPEG4 node syntax and QP infolist  
<a id="xnodes">__-xnodes__</a>: list supported X3D nodes  
<a id="xnode">__-xnode__</a> (string): get given X3D node syntax  
<a id="snodes">__-snodes__</a>: list supported SVG nodes  
<a id="languages">__-languages__</a>: list supported ISO 639 languages  
<a id="boxes">__-boxes__</a>:  list all supported ISOBMF boxes and their syntax  
<a id="fstat">__-fstat__</a>:  print filter session statistics (import/export/encrypt/decrypt/dashing)  
<a id="fgraph">__-fgraph__</a>: print filter session graph (import/export/encrypt/decrypt/dashing)  
<a id="v">__-v__</a>:          verbose mode  
<a id="version">__-version__</a>: get build version  
<a id="--">__---__</a>  INPUT: escape option if INPUT starts with `-` character  
