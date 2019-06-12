[**HOME**](Home) » [**Filters**](Filters) » ISOBMFF muxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# mxisom  
  
Description: ISOBMFF muxer  
  
Muxes file according to ISOBMFF (14496-12 and derived specifications)  
  
By default all input PIDs with ItemID property set are muxed as items, otherwise they are muxed as tracks.  
To prevent items to be muxed as items, use itemid option from ISOBMF demuxer.  
To force non)item streams to be muxed as items, use #ItemID option on that PID:  
Example
```
-i source.jpg:#ItemID=1 -o file.mp4
```  
  
  

# Options    
  
__m4sys__ (boolean                           Default false. ):    
	force MPEG-4 Systems signaling of tracks  
__dref__ (boolean                            Default false. ):    
	only references data from source file - not compatible with all media sources  
__ctmode__ (unsigned int                     Default edit.  Enum: edit|noedit|negctts.):    
	set composition offset mode for video tracks.  
- edit: uses edit lists to shift first frame to presentation time 0  
- noedit: doesn't shift timeline  
- negctts: uses ctts v1 with possibly negative offsets and no edit lists  
  
__idur__ (fraction                           Default 0. ):    
	only import the specified duration  
__pack3gp__ (unsigned int                    Default 1. ):    
	pack a given number of 3GPP audio frames in one sample  
__importer__ (boolean                        Default false. ):    
	compatibility with old importer, displays import progress  
__pack_nal__ (boolean                        Default false. ):    
	repack NALU size length to minimum possible size for AVC/HEVC/...  
__xps_inband__ (unsigned int                 Default no.  Enum: no|all|mix.):    
	use inband (in sample data) param set for AVC/HEVC/...  
- no: paramater sets are not inband, several sample descriptions might be created  
- all: paramater sets are inband, no param sets in sample description  
- mix: creates non-standard files using single sample entry with first PSs found, and moves other PS inband  
  
__store__ (unsigned int                      Default inter.  Enum: inter|flat|cap|tight|frag|sfrag.):    
	file storage mode  
- inter: uses cdur to interleave the file  
- flat: writes a flat file, moov at end  
- cap: flushes to disk as soon as samples are added  
- tight:  uses per-sample interleaving of all tracks  
- frag: fragments the file using cdur duration  
- sfrag: framents the file using cdur duration but adjusting to start with SAP1/3  
  
__cdur__ (number                             Default 1.0. ):    
	chunk duration for interleaving and fragmentation modes  
__moovts__ (int                              Default 600. ):    
	timescale to use for movie. A negative value picks the media timescale of the first track added  
__moof_first__ (boolean                      Default true. ):    
	generate fragments starting with moof then mdat  
__abs_offset__ (boolean                      Default false. ):    
	use absolute file offset in fragments rather than offsets from moof  
__fsap__ (boolean                            Default true. ):    
	split truns in video fragments at SAPs to reduce file size  
__file__ (pointer                            No default. ):    
	pointer to a write/edit ISOBMF file used internally by importers and exporters  
__subs_sidx__ (int                           Default -1. ):    
	number of subsegments per sidx. negative value disables sidx  
__m4cc__ (string                             No default. ):    
	4 character code of empty box to appen at the end of a segment  
__chain_sidx__ (boolean                      Default false. ):    
	use daisy-chaining of SIDX  
__msn__ (unsigned int                        Default 1. ):    
	sequence number of first moof to N  
__msninc__ (unsigned int                     Default 1. ):    
	sequence number increase between moofs  
__tfdt__ (64-bit fraction                    Default 0. ):    
	set TFDT of first traf  
__tfdt_traf__ (boolean                       Default false. ):    
	set TFDT in each traf  
__nofragdef__ (boolean                       Default false. ):    
	disable default flags in fragments  
__straf__ (boolean                           Default false. ):    
	use a single traf per moov (smooth streaming and co)  
__strun__ (boolean                           Default false. ):    
	use a single traf per moov (smooth streaming and co)  
__psshs__ (unsigned int                      Default moov.  Enum: moov|moof|none.):    
	set PSSH boxes store mode  
- moof: in first moof of each segments  
- moov: in movie box  
- none: pssh is discarded  
  
__sgpd_traf__ (boolean                       Default false. ):    
	store sample group descriptions in traf (duplicated for each traf). If not used, sample group descriptions are stored in the movie box  
__cache__ (boolean                           Default false. ):    
	enable temp storage for VoD dash modes. When disabled, SIDX size will be estimated based on duration and DASH segment length, and padding will be used in the file before the final SIDX. When enabled, file data is stored to a cache and flushed upon completion  
__noinit__ (boolean                          Default false. ):    
	do not produce initial moov, used for DASH bitstream switching mode  
__tktpl__ (unsigned int                      Default yes.  Enum: no|yes|udta.):    
	use track box from input if any as a template to create new track  
- no: disables template  
- yes: clones the track (except edits and decoder config)  
- udta: only loads udta  
  
__mudta__ (unsigned int                      Default yes.  Enum: no|yes|udta.):    
	use udta and other moov extension boxes from input if any  
- no: disables import  
- yes: clones all extension boxes  
- udta: only loads udta  
  
__tmpd__ (string                             No default. ):    
	set temp dire for intermediate file(s)  
__mvex__ (boolean                            Default false. ):    
	set mvex after tracks  
__tkid__ (unsigned int                       Default 0. ):    
	track ID of created track for single track. Default 0 uses next available trackID  
__fdur__ (boolean                            Default false. ):    
	fragment based on fragment duration rather than CTS. Mostly used for MP4Box -frag option  
__btrt__ (boolean                            Default true. ):    
	set btrt box in sample description  
__mediats__ (int                             Default 0. ):    
	set media timescale. A value of 0 means inherit from pid, a value of -1 means derive from samplerate or frame rate  
__ase__ (unsigned int                        Default v0.  Enum: |v0|v0s|v1|v1qt.):    
	set audio sample entry mode for more than stereo layouts  
- v0: use v0 signaling but channel count from stream, recommended for backward compatibility  
- v0s: use v0 signaling and force channel count to 2 (stereo) if more than 2 channels  
- v1: use v1 signaling, ISOBMFF style  
- v1qt: use v1 signaling, QTFF style  
  
__ssix__ (boolean                            Default false. ):    
	create ssix when sidx is present, level 1 mappping I-frames byte ranges, level 0xFF mapping the rest  
__ccst__ (boolean                            Default false. ):    
	insert coding constraint box for video tracks  
__block_size__ (unsigned int                 Default 10000. ):    
	target output block size, 0 for default internal value (10k)  
  
