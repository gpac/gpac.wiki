[**HOME**](Home) » [**Filters**](Filters) » ISOBMFF/QT muxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# mxisom  
  
Description: ISOBMFF/QT muxer  
  
Muxes file according to ISOBMFF (14496-12 and derived specifications) or QuickTime  
  
By default all input PIDs with ItemID property set are muxed as items, otherwise they are muxed as tracks.  
To prevent source items to be muxed as items, use `itemid` option from ISOBMF demuxer.  
Example
```
-i source.mp4:itemid=false -o file.mp4
```  
    
To force non-item streams to be muxed as items, use _#ItemID_ option on that PID:  
Example
```
-i source.jpg:#ItemID=1 -o file.mp4
```  
    
The `cache` mode allows controling how DASH onDemand segments are generated:  
-  When disabled, SIDX size will be estimated based on duration and DASH segment length, and padding will be used in the file _before_ the final SIDX.  
- When enabled, file data is stored to a temporary file on disk and flushed upon completion, no padding is present.  
  
  

# Options    
  
__m4sys__ (boolean, default: _false_):   force MPEG-4 Systems signaling of tracks  
__dref__ (boolean, default: _false_):    only references data from source file - not compatible with all media sources  
__ctmode__ (enum, default: _edit_):      set composition offset mode for video tracks.  
	* edit: uses edit lists to shift first frame to presentation time 0  
	* noedit: doesn't shift timeline  
	* negctts: uses ctts v1 with possibly negative offsets and no edit lists  
  
__idur__ (fraction, default: _0_):       only import the specified duration  
__pack3gp__ (unsigned int, default: _1_): pack a given number of 3GPP audio frames in one sample  
__importer__ (boolean, default: _false_): compatibility with old importer, displays import progress  
__pack_nal__ (boolean, default: _false_): repack NALU size length to minimum possible size for AVC/HEVC/...  
__xps_inband__ (enum, default: _no_):    use inband (in sample data) param set for AVC/HEVC/...  
	* no: paramater sets are not inband, several sample descriptions might be created  
	* all: paramater sets are inband, no param sets in sample description  
	* mix: creates non-standard files using single sample entry with first PSs found, and moves other PS inband  
  
__store__ (enum, default: _inter_):      file storage mode  
	* inter: uses cdur to interleave the file  
	* flat: writes a flat file, moov at end  
	* cap: flushes to disk as soon as samples are added  
	* tight:  uses per-sample interleaving of all tracks  
	* frag: fragments the file using cdur duration  
	* sfrag: framents the file using cdur duration but adjusting to start with SAP1/3  
  
__cdur__ (number, default: _1.0_):       chunk duration for interleaving and fragmentation modes  
__moovts__ (int, default: _600_):        timescale to use for movie. A negative value picks the media timescale of the first track added  
__moof_first__ (boolean, default: _true_): generate fragments starting with moof then mdat  
__abs_offset__ (boolean, default: _false_): use absolute file offset in fragments rather than offsets from moof  
__fsap__ (boolean, default: _true_):     split truns in video fragments at SAPs to reduce file size  
__subs_sidx__ (int, default: _-1_):      number of subsegments per sidx. negative value disables sidx  
__m4cc__ (string, no default):           4 character code of empty box to appen at the end of a segment  
__chain_sidx__ (boolean, default: _false_): use daisy-chaining of SIDX  
__msn__ (unsigned int, default: _1_):    sequence number of first moof to N  
__msninc__ (unsigned int, default: _1_): sequence number increase between moofs  
__tfdt__ (64-bit fraction, default: _0_): set TFDT of first traf  
__tfdt_traf__ (boolean, default: _false_): set TFDT in each traf  
__nofragdef__ (boolean, default: _false_): disable default flags in fragments  
__straf__ (boolean, default: _false_):   use a single traf per moov (smooth streaming and co)  
__strun__ (boolean, default: _false_):   use a single traf per moov (smooth streaming and co)  
__psshs__ (enum, default: _moov_):       set PSSH boxes store mode  
	* moof: in first moof of each segments  
	* moov: in movie box  
	* none: pssh is discarded  
  
__sgpd_traf__ (boolean, default: _false_): store sample group descriptions in traf (duplicated for each traf). If not used, sample group descriptions are stored in the movie box  
__cache__ (boolean, default: _false_):   enable temp storage for VoD dash modes - see filter help  
__noinit__ (boolean, default: _false_):  do not produce initial moov, used for DASH bitstream switching mode  
__tktpl__ (enum, default: _yes_):        use track box from input if any as a template to create new track  
	* no: disables template  
	* yes: clones the track (except edits and decoder config)  
	* udta: only loads udta  
  
__mudta__ (enum, default: _yes_):        use udta and other moov extension boxes from input if any  
	* no: disables import  
	* yes: clones all extension boxes  
	* udta: only loads udta  
  
__tmpd__ (string, no default):           set temp dire for intermediate file(s)  
__mvex__ (boolean, default: _false_):    set mvex after tracks  
__tkid__ (unsigned int, default: _0_):   track ID of created track for single track. Default 0 uses next available trackID  
__fdur__ (boolean, default: _false_):    fragment based on fragment duration rather than CTS. Mostly used for MP4Box -frag option  
__btrt__ (boolean, default: _true_):     set btrt box in sample description  
__mediats__ (int, default: _0_):         set media timescale. A value of 0 means inherit from pid, a value of -1 means derive from samplerate or frame rate  
__ase__ (enum, default: _v0_):           set audio sample entry mode for more than stereo layouts  
	* v0: use v0 signaling but channel count from stream, recommended for backward compatibility  
	* v0s: use v0 signaling and force channel count to 2 (stereo) if more than 2 channels  
	* v1: use v1 signaling, ISOBMFF style  
	* v1qt: use v1 signaling, QTFF style  
  
__ssix__ (boolean, default: _false_):    create ssix when sidx is present, level 1 mappping I-frames byte ranges, level 0xFF mapping the rest  
__ccst__ (boolean, default: _false_):    insert coding constraint box for video tracks  
__block_size__ (unsigned int, default: _10000_): target output block size, 0 for default internal value (10k)  
  
