[**HOME**](Home) » [**Filters**](Filters) » DASH and HLS segmenter
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# dasher  
  
Description: DASH and HLS segmenter  
  

# GPAC DASH and HLS segmenter  
  

## Template strings  
The segmenter uses template strings to derive output file names, regardless of the DASH mode (even when templates are not used)  
The default template is $File$_dash for ondemand and single file modes, and $File$_$Number$ for seperate segment files  
Example
```
template=Great_$File$_$Width$_$Number$
```  
If source is foo.mp4 with 640x360 video, this will resolve in Great_foo_640_$Number$ for the DASH template  
Example
```
template=Great_$File$_$Width$
```  
If source is foo.mp4 with 640x360 video, this will resolve in Great_foo_640.mp4 for onDemand case  
  
Standard DASH replacement strings  
- $Number[%%0Nd]$: replaced by the segment number, possibly prefixed with 0  
- $RepresentationID$: replaced by representation name  
- $Time$: replaced by segment start time  
- $Bandwidth$: replaced by representation bandwidth.  
  
Additionnal replacement strings (not DASH, not generic GPAC replacements but may occur multiple times in template):  
- $Init=NAME$: replaced by NAME for init segment, ignored otherwise  
- $Index=NAME$: replaced by NAME for index segments, ignored otherwise  
- $Path=PATH$: replaced by PATH when creating segments, ignored otherwise  
- $Segment=NAME$: replaced by NAME for media segments, ignored for init segments  
- $DS$ (Dash Suffix): replaced by "_trackN" in case the source is an AV multiplex, or kept empty otherwise  
  

## PID assignment  
To assign PIDs into periods and adaptation sets and configure the session, the dasher looks for the following properties on each input pid:  
- Representation: assigns representation ID to input pid. If not set, the default behaviour is to have each media component in different adaptation sets. Setting the RepresentationID allows explicit multiplexing of the source(s)  
- Period: assigns period ID to input pid. If not set, the default behaviour is to have all media in the same period with the same start time  
- PStart: assigns period start. If not set, 0 is assumed, and periods appear in the Period ID declaration order. If negative, this gives the period order (-1 first, then -2 ...). If positive, this gives the true start time and will abort DASHing at period end  
_Note: When both positive and negative values are found, the by-order periods (negative) will be inserted AFTER the timed period (positive)_  
- ASID: assigns parent adaptation set ID. If not 0, only sources with same AS ID will be in the same adaptation set  
_Note: If multiple streams in source, only the first stream will have an AS ID assigned_  
- xlink: for remote periods, only checked for null pid  
- Role, PDesc, ASDesc, ASCDesc, RDesc: various descriptors to set for period, AS or representation  
- BUrl: base URLs to use for the pid (per representation)  
- Template: overrides dasher template for this PID  
- DashDur: overrides dasher segment duration for this PID  
- StartNumber: sets the start number for the first segment in the PID, default is 1  
- Non-dash properties: Bitrate, SAR, Language, Width, Height, SampleRate, NumChannels, Language, ID, DependencyID, FPS, Interlaced. These properties are used to setup each representation and can be overriden on input PIDs using the general PID property settings (cf global help).  
Example
```
src=test.mp4:#Bitrate=1M dst=test.mpd
```  
This will force declaring a bitrate of 1M for the representation, regardless of actual source bitrate  
Example
```
src=muxav.mp4 dst=test.mpd
```  
This will create unmuxed DASH segments  
Example
```
src=muxav.mp4:#Representation=1 dst=test.mpd
```  
This will create muxed DASH segments  
Example
```
src=m1.mp4 src=m2.mp4:#Period=Yep dst=test.mpd
```  
This will put src m1.mp4 in first period, m2.mp4 in second period  
Example
```
src=m1.mp4:#BUrl=http://foo/bar dst=test.mpd
```  
This will assign a base URL to src m1.mp4  
Example
```
src=m1.mp4:#ASCDesc=<ElemName val="attval">text</ElemName> dst=test.mpd
```  
This will assign the specified XML descriptor to the adaptation set.  
_Note:  this can be used to inject most DASH descriptors not natively handled by the dasher. The dasher handles the XML descriptor as a string and does not attempt to validate it. Descriptors, as well as some dasher filter arguments, are string lists (comma-separated by default), so that multiple descriptors can be added:_  
Example
```
src=m1.mp4:#RDesc=<Elem attribute="1"/>,<Elem2>text</Elem2> dst=test.mpd
```  
This will insert two descriptors in the representation(s) of m1.mp4  
Example
```
src=video.mp4:#Template=foo$Number$ src=audio.mp4:#Template=bar$Number$ dst=test.mpd
```  
This will assign different templates to the audio and video sources.  
Example
```
src=null:#xlink=http://foo/bar.xml:#PDur=4 src=m.mp4:#PStart=-1
```  
This will insert an create an MPD with first a remote period then a regular one  
Example
```
src=null:#xlink=http://foo/bar.xml:#PStart=6 src=m.mp4
```  
This will insert an create an MPD with first a regular period, dashing ony 6s of content, then a remote one  
  
The dasher will request muxing filter chains for each representation and will reassign PID IDs  
so that each media component (video, audio, ...) in an adaptation set has the same ID  
  
For HLS, the output pid will deliver the master playlist and the variant playlists  
The default variant playlist are $NAME_$N.m3u8, where $NAME is the radical of the output file name and $N is the 1-based index of the variant  
  

## Cue-driven segmentation  
The segmenter can take a list of cues to use for the segmentation process, in which case only these cues are used to derive segment boundaries.  
Cues are given in an XML file with a root element called <DASHCues>, with currently no attribute specified. The children are <Stream> elements, with attributes:  
- id: integer for stream/track/pid ID  
- timescale:integer giving the units of following timestamps  
- mode: if present and value is "edit", the timestamp are in presentation time (edit list applied). Otherwise they are in media time  
The children of <Stream> are <Cue> elements, with attributes:  
- sample: integer giving the sample/frame number of a sample at which spliting shall happen  
- dts: long integer giving the decoding time stamp of a sample at which spliting shall happen  
- cts: long integer giving the composition / presentation time stamp of a sample at which spliting shall happen  

__Warning: cues shall be listed in decoding order. Cue files can be specified for the entire dasher, or per PID using DashCue property.__  
  
  

## Muxer development considerations  
Output muxers allowing segmented output must obey the following:  
- add a "DashMode" capability to their input caps (value of the cap is ignored, only its presence is required)  
- inspect packet properties  
 - FileNumber: gives the signal of a new DASH segment  
 - FileName: gives the optional file name (if not present, output shall be a single file). It is only set for packet carrying the "FileNumber" property, and only on one PID (usually the first) for multiplexed outputs  
 - IDXName: gives the optional index name (if not present, index shall be in the same file as dash segment). Only used for MPEG-2 TS for now  
 - EODS: property is set on packets with no DATA, no TS to signal the end of a DASH segment. This is only used when stoping/resuming the segmentation process, in order to flush segments without dispatching an EOS (see dasher "subdur" option)  
- for each segment done, send a downstream event on the first connected PID signaling the size of the segment and the size of its index if any  
- for muxers with init data, send a downstream event signaling the size of the init and the size of the global index if any  
- the following filter options are passed to muxers, which should declare them as arguments:  
 - noinit: disables output of init segment for the muxer (used to handle bitstream switching with single init in DASH)  
 - frag: indicates muxer shall used fragmented format (used for ISOBMFF mostly)  
 - subs_sidx=0: indicates an SIDX shall be generated - only added if not already specified by user  
 - xps_inband=all|no: indicates AVC/HEVC/... parameter sets shall be sent inband or out of band  
 - nofragdef: indicates fragment defaults should be set in each segment rather than in init segment  
  
The dasher will add the following properties to the output PIDs:  
- DashMode: identifies VoD (single file with global index) or regular DASH mode used by dasher  
- DashDur: identifies target DASH segment duration - this can be used to estimate the SIDX size for example  
  
  

# Options    
  
__dur__ (number                              Default 1.0. ):    
	target segment duration in seconds  
__tpl__ (boolean                             Default true. ):    
	use template mode (multiple segment, template URLs)  
__stl__ (boolean                             Default false. ):    
	use segment timeline (ignored in on_demand mode)  
__dmode__ (unsigned int                      Default static.  Enum: static|dynamic|dynlast. Updatable):    
	dash content mode  
- static: static content  
- dynamic: live generation  
- dynlast: last call for live, will turn the MPD into static  
  
__sseg__ (boolean                            Default false. ):    
	single segment is used  
__sfile__ (boolean                           Default false. ):    
	use a single file for all segments (default in on_demand)  
__align__ (boolean                           Default true. ):    
	enable segment time alignment between representations  
__sap__ (boolean                             Default true. ):    
	enable spliting segments at SAP boundaries  
__mix_codecs__ (boolean                      Default false. ):    
	enable mixing different codecs in an adaptation set  
__ntp__ (unsigned int                        Default rem.  Enum: rem|yes|keep.):    
	insert/override NTP clock at the begining of each segment  
- rem: removes NTP from all input packets  
- yes: inserts NTP at each segment start  
- keep: leaves input packet NTP untouched.  
  
__no_sar__ (boolean                          Default false. ):    
	do not check for identical sample aspect ratio for adaptation sets  
__m2ts__ (boolean                            Default false. ):    
	generate MPEG-2 TS output  
__forcep__ (boolean                          Default false. ):    
	force profile string for avc/hevc/aac  
__bs_switch__ (unsigned int                  Default def.  Enum: def|off|on|inband|force|multi.):    
	bitstream switching mode (single init segment)  
- def: resolves to off for onDemand and inband for live  
- off: disables BS switching  
- on: enables it if same decoder configuration is possible  
- inband: moves decoder config inband if possible  
- force: enables it even if only one representation  
- multi: uses multiple stsd entries in ISOBMFF  
  
__avcp__ (string                             No default. ):    
	profile to use for AVC|H264 if no profile could be found. If forcep is set, enforces this profile  
__hvcp__ (string                             No default. ):    
	profile to use for HEVC if no profile could be found. If forcep is set, enforces this profile  
__aacp__ (string                             No default. ):    
	profile to use for AAC if no profile could be found. If forcep is set, enforces this profile  
__av1p__ (string                             No default. ):    
	profile to use for AV1 if no profile could be found. If forcep is set, enforces this profile  
__vpxp__ (string                             No default. ):    
	profile to use for VP8/9 if no profile could be found. If forcep is set, enforces this profile  
__template__ (string                         No default. ):    
	template string to use to generate segment name - see filter help  
__ext__ (string                              Default m4s. ):    
	file extension to use for segments  
__asto__ (unsigned int                       Default 0. ):    
	availabilityStartTimeOffset to use. A negative value simply increases the AST, a positive value sets the ASToffset to representations  
__profile__ (unsigned int                    Default auto.  Enum: auto|live|onDemand|main|full|hbbtv1.5.live|dashavc264.live|dashavc264.onDemand.):    
	target DASH profile. This will set default option values to ensure conformance to the desired profile. For MPEG-2 TS, only main and live are used, others default to main.  
- auto: turns profile to live for dynamic and full for non-dynamic  
- live: DASH live profile, using segment template  
- onDemand: MPEG-DASH live profile  
- main: MPEG-DASH main profile, using segment list  
- full: MPEG-DASH full profile  
- hbbtv1.5.live: HBBTV 1.5 DASH profile  
- dashavc264.live: DASH-IF live profile  
- dashavc264.onDemand: DASH-IF onDemand profile  
  
__profX__ (string                            No default. ):    
	list of profile extensions, as used by DASH-IF and DVB. The string will be colon-concatenated with the profile used  
__cp__ (unsigned int                         Default set.  Enum: set|rep|both.):    
	content protection element location  
- set: in adaptation set element  
- rep: in representation element  
- both: in both adaptation set and representation elements  
  
__pssh__ (unsigned int                       Default v.  Enum: v|f|mv|mf|m|n.):    
	storage mode for PSSH box  
- f: stores in movie fragment only  
- v: stores in movie only  
- m: stores in mpd only  
- mf: stores in mpd and movie fragment  
- mv: stores in mpd and movie  
- n: discard pssh from mpd and segments  
  
__buf__ (int                                 Default -100. ):    
	min buffer duration in ms. negative value means percent of segment duration (eg -150 = 1.5*seg_dur)  
__timescale__ (int                           Default 0. ):    
	set timescale for timeline and segment list/template. A value of 0 picks up the first timescale of the first stream in an adaptation set. A negative value forces using stream timescales for each timed element (multiplication of segment list/template/timelines). A positive value enforces the MPD timescale  
__check_dur__ (boolean                       Default true. ):    
	check duration of sources in period, trying to have roughly equal duration. Enforced whenever period start times are used  
__skip_seg__ (boolean                        Default false. ):    
	increment segment number whenever an empty segment would be produced - NOT DASH COMPLIANT  
__title__ (string                            No default. ):    
	MPD title  
__source__ (string                           No default. ):    
	MPD Source  
__info__ (string                             No default. ):    
	MPD info url  
__cprt__ (string                             No default. ):    
	MPD copyright string  
__lang__ (string                             No default. ):    
	language of MPD Info  
__location__ (string list                    No default. ):    
	set MPD locations to given URL  
__base__ (string list                        No default. ):    
	set base URLs of MPD  
__refresh__ (number                          Default 0. ):    
	refresh rate for dynamic manifests, in seconds. A negative value sets the MPD duration. If 0, uses dash duration  
__tsb__ (number                              Default 30. ):    
	time-shift buffer depth in seconds. A negative value means infinity  
__subdur__ (number                           Default 0. ):    
	maximum duration of the input file to be segmentated. This does not change the segment duration, segmentation stops once segments produced exceeded the duration.  
__ast__ (string                              No default. ):    
	set start date (as xs:date, eg YYYY-MM-DDTHH:MM:SSZ) for live mode. Default is now. !! Do not use with multiple periods, nor when DASH duration is not a multiple of GOP size !!  
__state__ (string                            No default. ):    
	path to file used to store/reload state info when simulating live. This is stored as a valid MPD with GPAC XML extensions  
__loop__ (boolean                            Default false. ):    
	loop source file when dashing with subdur and state. If not set, a new period is created once the source is over  
__split__ (boolean                           Default true. ):    
	enable cloning samples for text/metadata/scene description streams, marking further clones as redundant  
__hlsc__ (boolean                            Default false. ):    
	insert clock reference in variant playlist in live HLS  
__cues__ (string                             No default. ):    
	set cue file - see filter help  
__strict_cues__ (boolean                     Default false. ):    
	strict mode for cues, complains if spliting is not on SAP type 1/2/3 or if unused cue is found  
__subs_sidx__ (int                           Default -1. ):    
	number of subsegments per sidx. negative value disables sidx. Only used to inherit sidx option of destination  
__cmpd__ (boolean                            Default false. ):    
	skip line feed and spaces in MPD XML for more compacity  
___p_gentime__ (pointer                      No default. ):    
	pointer to u64 holding the ntp clock in ms of next DASH generation in live mode  
___p_mpdtime__ (pointer                      No default. ):    
	pointer to u64 holding the mpd time in ms of the last generated segment  
  
