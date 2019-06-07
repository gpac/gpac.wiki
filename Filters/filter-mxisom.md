[**HOME**](Home) » [**Filters**](Filters) » ISOBMFF muxer
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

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
  
  
Options (expert):  
__m4sys__ (boolean):                        force MPEG-4 Systems signaling of tracks. Default false.  
__dref__ (boolean):                         only references data from source file - not compatible with all media sources. Default false.  
__ctmode__ (unsigned int):                  set composition offset mode for video tracks.  
- edit: uses edit lists to shift first frame to presentation time 0  
- noedit: doesn't shift timeline  
- negctts: uses ctts v1 with possibly negative offsets and no edit lists. Default edit. Enum: edit|noedit|negctts  
__idur__ (fraction):                        only import the specified duration. Default 0.  
__pack3gp__ (unsigned int):                 pack a given number of 3GPP audio frames in one sample. Default 1.  
__importer__ (boolean):                     compatibility with old importer, displays import progress. Default false.  
__pack_nal__ (boolean):                     repack NALU size length to minimum possible size for AVC/HEVC/.... Default false.  
__xps_inband__ (unsigned int):              use inband (in sample data) param set for AVC/HEVC/...  
- no: paramater sets are not inband, several sample descriptions might be created  
- all: paramater sets are inband, no param sets in sample description  
- mix: creates non-standard files using single sample entry with first PSs found, and moves other PS inband. Default no. Enum: no|all|mix  
__store__ (unsigned int):                   file storage mode  
- inter: uses cdur to interleave the file  
- flat: writes a flat file, moov at end  
- cap: flushes to disk as soon as samples are added  
- tight:  uses per-sample interleaving of all tracks  
- frag: fragments the file using cdur duration  
- sfrag: framents the file using cdur duration but adjusting to start with SAP1/3. Default inter. Enum: inter|flat|cap|tight|frag|sfrag  
__cdur__ (number):                          chunk duration for interleaving and fragmentation modes. Default 1.0.  
__moovts__ (int):                           timescale to use for movie. A negative value picks the media timescale of the first track added. Default 600.  
__moof_first__ (boolean):                   generate fragments starting with moof then mdat. Default true.  
__abs_offset__ (boolean):                   use absolute file offset in fragments rather than offsets from moof. Default false.  
__fsap__ (boolean):                         split truns in video fragments at SAPs to reduce file size. Default true.  
__file__ (pointer):                         pointer to a write/edit ISOBMF file used internally by importers and exporters. No default.  
__subs_sidx__ (int):                        number of subsegments per sidx. negative value disables sidx. Default -1.  
__m4cc__ (string):                          4 character code of empty box to appen at the end of a segment. No default.  
__chain_sidx__ (boolean):                   use daisy-chaining of SIDX. Default false.  
__msn__ (unsigned int):                     sequence number of first moof to N. Default 1.  
__msninc__ (unsigned int):                  sequence number increase between moofs. Default 1.  
__tfdt__ (64-bit fraction):                 set TFDT of first traf. Default 0.  
__tfdt_traf__ (boolean):                    set TFDT in each traf. Default false.  
__nofragdef__ (boolean):                    disable default flags in fragments. Default false.  
__straf__ (boolean):                        use a single traf per moov (smooth streaming and co). Default false.  
__strun__ (boolean):                        use a single traf per moov (smooth streaming and co). Default false.  
__psshs__ (unsigned int):                   set PSSH boxes store mode  
- moof: in first moof of each segments  
- moov: in movie box  
- none: pssh is discarded. Default moov. Enum: moov|moof|none  
__sgpd_traf__ (boolean):                    store sample group descriptions in traf (duplicated for each traf). If not used, sample group descriptions are stored in the movie box. Default false.  
__cache__ (boolean):                        enable temp storage for VoD dash modes. When disabled, SIDX size will be estimated based on duration and DASH segment length, and padding will be used in the file before the final SIDX. When enabled, file data is stored to a cache and flushed upon completion. Default false.  
__noinit__ (boolean):                       do not produce initial moov, used for DASH bitstream switching mode. Default false.  
__tktpl__ (unsigned int):                   use track box from input if any as a template to create new track  
- no: disables template  
- yes: clones the track (except edits and decoder config)  
- udta: only loads udta. Default yes. Enum: no|yes|udta  
__mudta__ (unsigned int):                   use udta and other moov extension boxes from input if any  
- no: disables import  
- yes: clones all extension boxes  
- udta: only loads udta. Default yes. Enum: no|yes|udta  
__tmpd__ (string):                          set temp dire for intermediate file(s). No default.  
__mvex__ (boolean):                         set mvex after tracks. Default false.  
__tkid__ (unsigned int):                    track ID of created track for single track. Default 0 uses next available trackID. Default 0.  
__fdur__ (boolean):                         fragment based on fragment duration rather than CTS. Mostly used for MP4Box -frag option. Default false.  
__btrt__ (boolean):                         set btrt box in sample description. Default true.  
__mediats__ (int):                          set media timescale. A value of 0 means inherit from pid, a value of -1 means derive from samplerate or frame rate. Default 0.  
__ase__ (unsigned int):                     set audio sample entry mode for more than stereo layouts  
- v0: use v0 signaling but channel count from stream, recommended for backward compatibility  
- v0s: use v0 signaling and force channel count to 2 (stereo) if more than 2 channels  
- v1: use v1 signaling, ISOBMFF style  
- v1qt: use v1 signaling, QTFF style. Default v0. Enum: |v0|v0s|v1|v1qt  
__ssix__ (boolean):                         create ssix when sidx is present, level 1 mappping I-frames byte ranges, level 0xFF mapping the rest. Default false.  
__ccst__ (boolean):                         insert coding constraint box for video tracks. Default false.  
__block_size__ (unsigned int):              target output block size, 0 for default internal value (10k). Default 10000.  
  
