[**HOME**](Home) » [**MP4Box**](MP4Box) » Media Import<!-- automatically generated - do not edit, patch gpac/applications/mp4box/main.c -->

# Importing Options  
  

# File importing  
  
Syntax is [-add](#add) / [-cat](#cat) `filename[#FRAGMENT][:opt1...:optN=val]`  
This process will create the destination file if not existing, and add the track(s) to it. If you wish to always create a new destination file, add [-new](mp4box-gen-opts/#new).  
The supported input media types depend on your installation, check [filters documentation](Filters) for more info.  
    
To select a desired media track from a source, a fragment identifier '#' can be specified, bfore any other options. The following syntax is used:  
* `#video`: adds the first video track found in source  
* `#audio`: adds the first audio track found in source  
* `#auxv`: adds the first auxiliary video track found in source  
* `#pict`: adds the first picture track found in source  
* `#trackID=ID` or `#ID`: adds the specified track. For IsoMedia files, ID is the track ID. For other media files, ID is the value indicated by `MP4Box -info inputFile`  
* `#pid=ID`: number of desired PID for MPEG-2 TS sources  
* `#prog_id=ID`: number of desired program for MPEG-2 TS sources  
* `#program=NAME`: name of desired program for MPEG-2 TS sources  
    
By default all imports are performed sequentially, and final interleaving is done at the end; this however requires a temporary file holding original ISOBMF file (if any) and added files before creating the final output. Since this can become quite large, it is possible to add media to a new file without temporary storage, using [-flat](mp4box-gen-opts/#flat) option, but this disables media interleaving.  
    
If you wish to create an interleaved new file with no temporary storage, use the [-newfs](mp4box-gen-opts/#newfs) option. The interleaving might not be as precise as when using [-new](#new) since it is dependent on muxer input scheduling (each execution might lead to a slightly different result). Additionally in this mode:   
 - Some muxing options (marked with `X` below) will be activated for all inputs (e.g it is not possible to import one AVC track with `xps_inband` and another without).  
 - Some muxing options (marked as `D` below) cannot be used as they require temporary storage for file edition.  
 - Usage of [-cat](#cat) is possible, but concatenated sources will not be interleaved in the output. If you wish to perforom more complex cat/add operations without temp file, use the [gpac application](Filters).  
    
_Note: MP4Box cannot start importing from a random point in the input, it always import from the begining.  If you wish to import from another point in the source, use the [gpac application](Filters)._  
    
_Note: When importing SRT or SUB files, MP4Box will choose default layout options to make the subtitle appear at the bottom of the video. You SHOULD NOT import such files before any video track is added to the destination file, otherwise the results will likelly not be useful (default SRT/SUB importing uses default serif font, fontSize 18 and display size 400x60). For more details, check [TTXT doc](Subtitling-with-GPAC)._  
    
When importing several tracks/sources in one pass, all options will be applied if relevant to each source. These options are set for all imported streams. If you need to specify these options par stream, set per-file options using the syntax `-add stream[:opt1:...:optN]`. Allowed per-file options:  
  
<a id="dur">__-dur__</a> (int): `X` import only the specified duration from the media. Value can be:  
  * positive float: specifies duration in seconds  
  * fraction: specifies duration as NUM/DEN fraction  
  * negative integer: specifies duration in number of coded frames  
  
<a id="lang">__-lang__</a> (string): set imported media language code  
<a id="delay">__-delay__</a> (int): set imported media initial delay in ms  
<a id="par">__-par__</a> (string): set visual pixel aspect ratio (see [-par](mp4box-gen-opts/#par) )  
<a id="clap">__-clap__</a> (string): set visual clean aperture (see [-clap](mp4box-gen-opts/#clap) )  
<a id="mx">__-mx__</a> (string): set track matrix (see [-mx](mp4box-gen-opts/#mx) )  
<a id="name">__-name__</a> (string): set track handler name  
<a id="ext">__-ext__</a> (string): override file extension when importing  
<a id="hdlr">__-hdlr__</a> (string): set track handler type to the given code point (4CC)  
<a id="disable">__-disable__</a>: disable imported track(s)  
<a id="group">__-group__</a> (int): add the track as part of the G alternate group. If G is 0, the first available GroupID will be picked  
<a id="fps">__-fps__</a> (string): same as [-fps](#fps)  
<a id="rap">__-rap__</a>:      `D` import only RAP samples  
<a id="refs">__-refs__</a>:    `D` import only reference pictures  
<a id="trailing">__-trailing__</a>: keep trailing 0-bytes in AVC/HEVC samples  
<a id="agg">__-agg__</a> (int): `X` same as [-agg](#agg)  
<a id="dref">__-dref__</a>:    `X` same as [-dref](#dref)  
<a id="keep_refs">__-keep_refs__</a>: keep track reference when importing a single track  
<a id="nodrop">__-nodrop__</a>: same as [-nodrop](#nodrop)  
<a id="packed">__-packed__</a>: `X` same as [-packed](#packed)  
<a id="sbr">__-sbr__</a>:      same as [-sbr](#sbr)  
<a id="sbrx">__-sbrx__</a>:    same as [-sbrx](#sbrx)  
<a id="ovsbr">__-ovsbr__</a>:  same as [-ovsbr](#ovsbr)  
<a id="ps">__-ps__</a>:        same as [-ps](#ps)  
<a id="psx">__-psx__</a>:      same as [-psx](#psx)  
<a id="asemode">__-asemode__</a> (string): `X` set the mode to create the AudioSampleEntry. Value can be:  
  * v0-bs: use MPEG AudioSampleEntry v0 and the channel count from the bitstream (even if greater than 2) - default  
  * v0-2: use MPEG AudioSampleEntry v0 and the channel count is forced to 2  
  * v1: use MPEG AudioSampleEntry v1 and the channel count from the bitstream  
  * v1-qt: use QuickTime Sound Sample Description Version 1 and the channel count from the bitstream (even if greater than 2). This will also trigger using alis data references instead of url, even for non-audio tracks  
  
<a id="audio_roll">__-audio_roll__</a> (int): add a roll sample group with roll_distance `N`  
<a id="mpeg4">__-mpeg4__</a>:  `X` same as [-mpeg4](#mpeg4) option  
<a id="nosei">__-nosei__</a>:  discard all SEI messages during import  
<a id="svc">__-svc__</a>:      import SVC/LHVC with explicit signaling (no AVC base compatibility)  
<a id="nosvc">__-nosvc__</a>:  discard SVC/LHVC data when importing  
<a id="svcmode">__-svcmode__</a> (string): `D` set SVC/LHVC import mode. Value can be:  
  * split: each layer is in its own track  
  * merge: all layers are merged in a single track  
  * splitbase: all layers are merged in a track, and the AVC base in another  
  * splitnox: each layer is in its own track, and no extractors are written  
  * splitnoxib: each layer is in its own track, no extractors are written, using inband param set signaling  
  
<a id="temporal">__-temporal__</a> (string): `D` set HEVC/LHVC temporal sublayer import mode. Value can be:  
  * split: each sublayer is in its own track  
  * splitbase: all sublayers are merged in a track, and the HEVC base in another  
  * splitnox: each layer is in its own track, and no extractors are written  
  
<a id="subsamples">__-subsamples__</a>: add SubSample information for AVC+SVC  
<a id="deps">__-deps__</a>:    import sample dependency information for AVC and HEVC  
<a id="ccst">__-ccst__</a>:    add default HEIF ccst box to visual sample entry  
<a id="forcesync">__-forcesync__</a>: force non IDR samples with I slices to be marked as sync points (AVC GDR).  

__Warning: RESULTING FILE IS NOT COMPLIANT WITH THE SPEC but will fix seeking in most players__  
  
<a id="xps_inband">__-xps_inband__</a>: `X` set xPS inband for AVC/H264 and HEVC (for reverse operation, re-import from raw media)  
<a id="xps_inbandx">__-xps_inbandx__</a>: `X` same as xps_inband and also keep first xPS in sample desciption  
<a id="au_delim">__-au_delim__</a>: keep AU delimiter NAL units in the imported file  
<a id="max_lid">__-max_lid__</a> (int): set HEVC max layer ID to be imported to `N` (by default imports all layers)  
<a id="max_tid">__-max_tid__</a> (int): set HEVC max temporal ID to be imported to `N` (by default imports all temporal sublayers)  
<a id="tiles">__-tiles__</a>:  add HEVC tiles signaling and NALU maps without splitting the tiles into different tile tracks  
<a id="split_tiles">__-split_tiles__</a>: `D` split HEVC tiles into different tile tracks, one tile (or all tiles of one slice) per track  
<a id="negctts">__-negctts__</a>: use negative CTS-DTS offsets (ISO4 brand)  
<a id="chap">__-chap__</a>:    specify the track is a chapter track  
<a id="chapter">__-chapter__</a> (string): add a single chapter (old nero format) with given name lasting the entire file  
<a id="chapfile">__-chapfile__</a> (string): add a chapter file (old nero format)  
<a id="layout">__-layout__</a> (string): specify the track layout as WxHxXxY  
  * if W (resp H) = 0: the max width (resp height) of the tracks in the file are used  
  * if Y=-1: the layout is moved to the bottom of the track area  
  * X and Y can be omitted: `:layout=WxH`  
  
<a id="rescale">__-rescale__</a> (int): force media timescale to TS !! changes the media duration  
<a id="timescale">__-timescale__</a> (int): set imported media timescale to TS  
<a id="moovts">__-moovts__</a> (int): set movie timescale to TS. A negative value picks the media timescale of the first track imported  
<a id="noedit">__-noedit__</a>: `X` do not set edit list when importing B-frames video tracks  
<a id="rvc">__-rvc__</a> (string): set RVC configuration for the media  
<a id="fmt">__-fmt__</a> (string): override format detection with given format (cf BT/XMTA doc)  
<a id="profile">__-profile__</a> (int): override AVC profile  
<a id="level">__-level__</a> (int): override AVC level  
<a id="novpsext">__-novpsext__</a>: remove VPS extensions from HEVC VPS  
<a id="keepav1t">__-keepav1t__</a>: keep AV1 temporal delimiter OBU in samples, might help if source file had losses  
<a id="font">__-font__</a> (string): specify font name for text import (default `Serif`)  
<a id="size">__-size__</a> (int): specify font size for text import (default `18`)  
<a id="text_layout">__-text_layout__</a> (string): specify the track text layout as WxHxXxY  
  * if W (resp H) = 0: the max width (resp height) of the tracks in the file are used.  
  * if Y=-1: the layout is moved to the bottom of the track area  
  * X and Y can be omitted: `:layout=WxH`  
  
<a id="swf-global">__-swf-global__</a>: all SWF defines are placed in first scene replace rather than when needed  
<a id="swf-no-ctrl">__-swf-no-ctrl__</a>: use a single stream for movie control and dictionary (this will disable ActionScript)  
<a id="swf-no-text">__-swf-no-text__</a>: remove all SWF text  
<a id="swf-no-font">__-swf-no-font__</a>: remove all embedded SWF Fonts (local playback host fonts used)  
<a id="swf-no-line">__-swf-no-line__</a>: remove all lines from SWF shapes  
<a id="swf-no-grad">__-swf-no-grad__</a>: remove all gradients from SWF shapes  
<a id="swf-quad">__-swf-quad__</a>: use quadratic bezier curves instead of cubic ones  
<a id="swf-xlp">__-swf-xlp__</a>: support for lines transparency and scalability  
<a id="swf-ic2d">__-swf-ic2d__</a>: use indexed curve 2D hardcoded proto  
<a id="swf-same-app">__-swf-same-app__</a>: appearance nodes are reused  
<a id="swf-flatten">__-swf-flatten__</a> (number): complementary angle below which 2 lines are merged, `0` means no flattening  
<a id="kind">__-kind__</a> (string): set kind for the track as `schemeURI=value`  
<a id="txtflags">__-txtflags__</a> (int): set display flags (hexa number) of text track. Use `txtflags+=FLAGS` to add flags and `txtflags-=FLAGS` to remove flags  
<a id="rate">__-rate__</a> (int): force average rate and max rate to VAL (in bps) in btrt box. If 0, removes btrt box  
<a id="stz2">__-stz2__</a>:    use compact size table (for low-bitrates)  
<a id="bitdepth">__-bitdepth__</a> (int): set bit depth to VAL for imported video content (default is 24)  
<a id="colr">__-colr__</a> (string): set color profile for imported video content (see ISO/IEC 23001-8). Value is formatted as:  
  * nclc,p,t,m: with p colour primary, t transfer characteristics and m matrix coef  
  * nclx,p,t,m,r: same as `nclx` with r full range flag  
  * prof,path: with path indicating the file containing the ICC color profile  
  * rICC,path: with path indicating the file containing the restricted ICC color profile  
  
<a id="dv-profile">__-dv-profile__</a> (int): set the Dolby Vision profile  
<a id="tc">__-tc__</a> (string): inject a single QT timecode. Value is formated as:  
  * [d]FPS[/FPS_den],h,m,s,f[,framespertick]: optional drop flag, framerate (integer or fractional), hours, minutes, seconds and frame number  
  * : `d` is an optional flag used to indicate that the counter is in drop-frame format  
  * : the `framespertick` is optional and defaults to round(framerate); it indicates the number of frames per counter tick  
  
<a id="lastsampdur">__-lastsampdur__</a> (string): set duration of the last sample. Value is formated as:  
  * no value: use the previous sample duration  
  * integer: indicate the duration in milliseconds  
  * N/D: indicate the duration as fractional second  
  
<a id="fstat">__-fstat__</a>:  print filter session stats after import  
<a id="fgraph">__-fgraph__</a>: print filter session graph after import  
<a id="sopt:[OPTS]">__-sopt:[OPTS]__</a>: set `OPTS` as additional arguments to source filter. `OPTS` can be any usual filter argument, see [filter doc `gpac -h doc`](Filters)  
<a id="dopt:[OPTS]">__-dopt:[OPTS]__</a>: `X` set `OPTS` as additional arguments to [destination filter](mp4mx). OPTS can be any usual filter argument, see [filter doc `gpac -h doc`](Filters)  
<a id="@@f1[:args][@@fN:args]">__-@@f1[:args][@@fN:args]__</a>: set a filter chain to insert before the muxer. Each filter in the chain is formatted as a regular filter, see [filter doc `gpac -h doc`](Filters). If several filters are set, they will be chained in the given order. The last filter shall not have any Filter ID specified  
  
_Note: `sopt`, `dopt` and `@@f` must be placed after all other options._  

# Global import options  
  
<a id="add">__-add__</a> (string): add given file tracks to file. Multiple inputs can be specified using `+`, eg `-add url1+url2`  
<a id="cat">__-cat__</a> (string): concatenate given file samples to file, creating tracks if needed. Multiple inputs can be specified using `+`(eg `-cat url1+url2).`  
_Note: This aligns initial timestamp of the file to be concatenated_  
<a id="catx">__-catx__</a> (string): same as [-cat](#cat) but new tracks can be imported before concatenation by specifying `+ADD_COMMAND` where `ADD_COMMAND` is a regular [-add](#add) syntax  
<a id="catpl">__-catpl__</a> (string): concatenate files listed in the given playlist file (one file per line, lines starting with # are comments).  
_Note: Each listed file is concatenated as if called with -cat_  
<a id="unalign-cat">__-unalign-cat__</a> (string): do not attempt to align timestamps of samples inbetween tracks  
<a id="force-cat">__-force-cat__</a> (string): skip media configuration check when concatenating file.  

__Warning: THIS MAY BREAK THE CONCATENATED TRACK(S)__  
  
<a id="keep-sys">__-keep-sys__</a>: keep all MPEG-4 Systems info when using [-add](#add) and [-cat](#cat) (only used when adding IsoMedia files)  
<a id="dref">__-dref__</a>:    keep media data in original file using `data referencing`. The resulting file only contains the meta-data of the presentation (frame sizes, timing, etc...) and references media data in the original file. This is extremely useful when developping content, since importing and storage of the MP4 file is much faster and the resulting file much smaller.  
_Note: Data referencing may fail on some files because it requires the framed data (eg an IsoMedia sample) to be continuous in the original file, which is not always the case depending on the original interleaving or bitstream format (_AVC_ or _HEVC_ cannot use this option)_  
<a id="no-drop">__-no-drop__</a>: force constant FPS when importing AVI video  
<a id="packed">__-packed__</a>: force packed bitstream when importing raw MPEG-4 part 2 Advanced Simple Profile  
<a id="sbr">__-sbr__</a>:      backward compatible signaling of AAC-SBR  
<a id="sbrx">__-sbrx__</a>:    non-backward compatible signaling of AAC-SBR  
<a id="ps">__-ps__</a>:        backward compatible signaling of AAC-PS  
<a id="psx">__-psx__</a>:      non-backward compatible signaling of AAC-PS  
<a id="ovsbr">__-ovsbr__</a>:  oversample SBR import (SBR AAC, PS AAC and oversampled SBR cannot be detected at import time)  
<a id="fps">__-fps__</a> (string, default: __25__): force frame rate for video and SUB subtitles import to the given value, expressed as a number or as `timescale-increment`.  
_Note: For raw H263 import, default FPS is `15`, otherwise `25`_  

__Warning: This is ignored for ISOBMFF import, use `:rescale` option for that__  
  
<a id="mpeg4">__-mpeg4__</a>:  force MPEG-4 sample descriptions when possible. For AAC, forces MPEG-4 AAC signaling even if MPEG-2  
<a id="agg">__-agg__</a> (int): aggregate N audio frames in 1 sample (3GP media only).  
_Note: Maximum value is 15_  
