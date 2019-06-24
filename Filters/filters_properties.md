[**HOME**](Home) » [**Filters**](Filters) » Built-in Properties
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# GPAC Built-in properties  
  
Built-in properties for PIDs and packets, pixel formats and audio formats.  
    
Flags can be:  
* D: dropable property, see [GSF mux](gsfmx) filter help for more info  
* P: property applying to packet  
    
Name | 4CC | type | Flags | Description    
--- | --- | --- | --- | ---    
ID | PIDI | unsigned int |  | Stream ID    
ESID | ESID | unsigned int | D | MPEG-4 ESID of pid    
ItemID | ITID | unsigned int |  | ID of image item in HEIF, same value as ID    
ServiceID | PSID | unsigned int | D | ID of parent service    
ClockID | CKID | unsigned int | D | ID of clock reference pid    
DependencyID | DPID | unsigned int |  | ID of layer dependended on    
SubLayer | DPSL | boolean |  | pid is a sublayer of the stream depended on rather than an enhancement layer    
PlaybackMode | PBKM | unsigned int | D | Playback mode supported:  <br/>* 0: no time control  <br/>* 1: play/pause/seek,speed=1  <br/>* 2: play/pause/seek,speed>=0  <br/>* 3: play/pause/seek, reverse playback    
Scalable | SCAL | boolean |  | Scalable stream    
TileBase | SABT | boolean |  | Tile base stream    
Language | LANG | string |  | Language code: ISO639 2/3 character code or RFC 4646    
ServiceName | SNAM | string | D | Name of parent service    
ServiceProvider | SPRO | string | D | Provider of parent service    
StreamType | PMST | unsigned int |  | Media stream type    
StreamSubtype | PSST | unsigned int | D | Media subtype 4CC (auxiliary, pic sequence, etc ..)    
ISOMSubtype | PIST | unsigned int | D | ISOM media subtype 4CC (avc1 avc2...)    
OrigStreamType | POST | unsigned int |  | Original stream type before encryption    
CodecID | POTI | unsigned int |  | Codec ID (MPEG-4 OTI or ISOBMFF 4CC)    
InitialObjectDescriptor | PIOD | boolean |  | Indicates if pid is declared in the IOD for MPEG-4    
Unframed | PFRM | boolean |  | Indicates that the media data is not framed, i.e. each packet is not a complete AU/frame or is not in internal format (eg annexB for avc/hevc, adts for aac)    
UnframedAU | PFRF | boolean |  | Indicates that the unframed media still has correct AU boundaries: one packet is one full AU, but the packet format might not be the internal one (eg annexB for avc/hevc, adts for aac)    
LATM | LATM | boolean |  | Indicates media is unframed AAC in LATM format    
Duration | PDUR | fraction |  | Media duration    
NumFrames | NFRM | unsigned int | D | Number of frames in the stream    
ConstantFrameSize | CFRS | unsigned int |  | Size of the frames for constant frame size streams    
TimeshiftDepth | PTSD | fraction | D | Depth of the timeshift buffer    
TimeshiftTime | PTST | number | D | Time in the timeshift buffer in seconds - changes are signaled through pid info (no reconfigure)    
TimeshiftState | PTSS | unsigned int | D | State of timeshift buffer: 0 is OK, 1 is underflow, 2 is overflow - changes are signaled through pid info (no reconfigure)    
Timescale | TIMS | unsigned int |  | Media timescale (a timestamp delta of N is N/timescale seconds)    
ProfileLevel | PRPL | unsigned int | D | MPEG-4 profile and level    
DecoderConfig | DCFG | data |  | Decoder configuration data    
DecoderConfigEnhancement | ECFG | data |  | Decoder configuration data of the enhancement layer(s). Also used by 3GPP/Apple text streams to give the full sample description table used in SDP.    
DecoderConfigIndex | ICFG | unsigned int |  | 1-based index of decoder config for ISO base media files    
SampleRate | AUSR | unsigned int |  | Audio sample rate    
SamplesPerFrame | FRMS | unsigned int |  | Number of audio sample in one coded frame    
NumChannels | CHNB | unsigned int |  | Number of audio channels    
ChannelLayout | CHLO | unsigned int |  | Channel Layout    
AudioFormat | AFMT | audio format |  | Audio sample format    
AudioPlaybackSpeed | ASPD | number | D | Audio playback speed, only used for audio output reconfiguration    
Delay | MDLY | int |  | Delay of presentation compared to composition timestamps, in media timescale. Positive value imply holding (delaying) the stream. Negative value imply skipping the beginning of stream    
CTSShift | MDTS | unsigned int |  | CTS offset to apply in case of negative ctts    
Width | WIDT | unsigned int |  | Visual Width (video / text / graphics)    
Height | HEIG | unsigned int |  | Visual Height (video / text / graphics)    
PixelFormat | PFMT | pixel format |  | Pixel format    
Stride | VSTY | unsigned int |  | Image or Y/alpha plane stride    
StrideUV | VSTC | unsigned int |  | UV plane or U/V planes stride    
BitDepthLuma | YBPS | unsigned int |  | Bit depth for luma components    
BitDepthChroma | CBPS | unsigned int |  | Bit depth for chroma components    
FPS | VFPF | fraction |  | Video framerate    
Interlaced | VILC | boolean |  | Video interlaced flag    
SAR | PSAR | fraction |  | Sample (ie pixel) aspect ratio    
PAR | VPAR | fraction | D | Picture aspect ratio    
MaxWidth | MWID | unsigned int |  | Maximum width (video / text / graphics) of all enhancement layers    
MaxHeight | MHEI | unsigned int |  | Maximum height (video / text / graphics) of all enhancement layers    
ZOrder | VZIX | unsigned int |  | Z-order of the video, from 0 (first) to max int (last)    
TransX | VTRX | int |  | Horizontal translation of the video    
TransY | VTRY | int |  | Vertical translation of the video    
Hidden | HIDE | boolean |  | Indicates the PID is hidden in visual/audio rendering    
CropOrigin | VCXY | vec2d int |  | Position in source window, X,Y indicates coord in source    
OriginalSize | VOWH | vec2d int |  | Original resolution of video    
SRD | SRD  | vec4d int |  | Position and size of the video in the referential given by SRDRef    
SRDRef | SRDR | vec2d int |  | Width and Height of the SRD referential    
Alpha | VALP | boolean |  | Indicates the video in this pid is an alpha map    
Bitrate | RATE | unsigned int |  | Bitrate in bps    
Maxrate | MRAT | unsigned int |  | Max bitrate in bps    
DBSize | DBSZ | unsigned int |  | Decode buffer size in bytes    
MediaDataSize | MDSZ | unsigned long int | D | Size in bytes of media data    
DataRef | DREF | boolean | D | Data referencing is possible (each compressed frame is a continuous set of bytes in source, with no transformation)    
URL | FURL | string | D | URL of source    
RemoteURL | RURL | string | D | Remote URL of source - used for MPEG-4 systems    
RedirectURL | RELO | string | D | Redirection URL of source    
SourcePath | FSRC | string | D | Path of source file on file system    
MIME Type | MIME | string | D | MIME type of source    
Extension | FEXT | string | D | File extension of source    
Cached | CACH | boolean | D | indicates the file is completely cached    
DownloadRate | DLBW | unsigned int | D | Dowload rate of resource in bits per second - changes are signaled through pid info (no reconfigure)    
DownloadSize | DLSZ | unsigned long int | D | Size of resource in bytes    
DownBytes | DLBD | unsigned long int | D | Number of bytes downloaded - changes are signaled through pid info (no reconfigure)    
ByteRange | FBRA | 64-bit fraction | D | Byte range of resource    
DisableProgressive | NPRG | boolean | D | stream/file cannot be progressivley uploaded because first blocks need patching upon closing    
IsoAltBrands | ABRD | uint list | D | indicates ISOBMFF brands associated with PID/file    
IsoBrand | MBRD | unsigned int | D | indicates ISOBMFF major brand associated with PID/file    
ServiceWidth | DWDT | unsigned int | D | Display width of service    
ServiceHeight | DHGT | unsigned int | D | Display height of service    
CarouselRate | CARA | unsigned int | D | Repeat rate in ms for systems carousel data    
UTC | UTCD | unsigned long int | D | UTC date and time of PID    
UTCTimestamp | UTCT | unsigned long int | D | Timestamp corresponding to UTC date and time    
AudioVolume | AVOL | unsigned int | D | Volume of audio    
AudioPan | APAN | unsigned int | D | Balance/Pan of audio    
AudioPriority | APRI | unsigned int | D | Audio thread priority    
ProtectionScheme | SCHT | unsigned int |  | Protection scheme type (4CC) used    
SchemeVersion | SCHV | unsigned int |  | Protection scheme version used    
SchemeURI | SCHU | string |  | Protection scheme URI    
KMS_URI | KMSU | string |  | URI for key management system    
SelectiveEncryption | ISSE | boolean |  | Indicates if ISAM/OMA selective encryption is used    
IVLength | ISIV | unsigned int |  | ISMA IV size    
KILength | ISKI | unsigned int |  | ISMA KeyIndication size    
CryptType | OMCT | unsigned int |  | OMA encryption type    
ContentID | OMID | string |  | OMA Content ID    
TextualHeaders | OMTH | string |  | OMA textual headers    
PlaintextLen | OMPT | unsigned long int |  | OMA size of plaintext data    
CryptInfo | ECRI | string | D | URL (local file only) of crypt info file for this pid    
DecryptInfo | EDRI | string | D | URL (local file only) of crypt info file for this pid - see decrypter help    
SenderNTP | NTPS | unsigned long int | DP | Sender NTP time    
Encrypted | EPCK | boolean |  | Packets for the stream are by default encrypted (however the encryption state is carried in packet crypt flags) - changes are signaled through pid_set_info (no reconfigure)    
OMAPreview | ODPR | unsigned long int |  | OMA Preview range     
CENC_PSSH | PSSH | data |  | PSSH blob for CENC, formatted as (u32)NbSystems [ (bin128)SystemID(u32)version(u32)KID_count[ (bin128)keyID ] (u32)priv_size(char*priv_size)priv_data]    
CENC_SAI | SAIS | data | P | CENC SAI for the packet, formated as (char(IV_Size))IV(u16)NbSubSamples [(u16)ClearBytes(u32)CryptedBytes]    
KID | SKID | data |  | Key ID for packets of the PID - changes are signaled through pid_set_info (no reconfigure)    
IVSize | SAIV | unsigned int |  | IV size for packets of the PID    
ConstantIV | CBIV | data |  | Constant IV for packets of the PID    
CENCPattern | CPTR | fraction |  | CENC crypt pattern, CENC pattern, skip as frac.num crypt as frac.den    
CENCStore | CSTR | unsigned int |  | Storage location 4CC of SAI data    
AMRModeSet | AMST | unsigned int |  | ModeSet for AMR and AMR-WideBand    
SubSampleInfo | SUBS | data |  | Binary blob describing N subsamples of the sample, formatted as N [(u32)flags(u32)size(u32)reserved(u8)priority(u8) discardable]    
NALUMaxSize | NALS | unsigned int |  | Max size of NAL units in stream - changes are signaled through pid_set_info (no reconfigure)    
FileNumber | FNUM | unsigned int | P | Index of file when dumping to files    
FileName | FNAM | string | P | Name of output file when dumping / dashing. Must be set on first packet belonging to new file    
IDXName | INAM | string | P | Name of index file when dashing MPEG-2 TS. Must be set on first packet belonging to new file    
EODS | EODS | boolean | P | End of DASH segment    
MaxFrameSize | MFRS | unsigned int | D | Max size of frame in stream - changes are signaled through pid_set_info (no reconfigure)    
AvgFrameSize | AFRS | unsigned int | D | Average size of frame in stream (isobmff only, static property)    
MaxTSDelta | MTSD | unsigned int | D | Maximum DTS delta between frames (isobmff only, static property)    
MaxCTSOffset | MCTO | unsigned int | D | Maximum absolute CTS offset (isobmff only, static property)    
ConstantDuration | SCTD | unsigned int | D | Constant duration of samples, 0 means variable duration (isobmff only, static property)    
TrackTemplate | ITKT | data | D | ISOBMFF serialized track box for this PID, without any sample info (empty stbl and empty dref) - used by isomuxer to reinject specific boxes of input ISOBMFF track    
MovieUserData | IMUD | data | D | ISOBMFF serialized moov UDTA and other moov-level boxes (list) for this PID - used by isomuxer to reinject specific boxes of input ISOBMFF moov    
TrackHandler | IHDL | string | D | ISOBMFF track handler name    
TrackFlags | ITKF | unsigned int | D | ISOBMFF track header flags    
TrackMatrix | ITKM | uint list | D | ISOBMFF track header matrix    
Period | PEID | string | D | ID of DASH period    
PStart | PEST | number | D | DASH Period start - cf dasher help    
PDur | PEDU | number | D | DASH Period duration - cf dasher help    
Representation | DRID | string | D | ID of DASH representation    
ASID | DAID | unsigned int | D | ID of parent DASH AS    
MuxSrc | MSRC | string | D | Name of mux source(s), set by dasher to direct its outputs    
DashMode | DMOD | unsigned int | D | DASH mode to be used by muxer if any, set by dasher. 0 is no DASH, 1 is regular DASH, 2 is VoD    
DashDur | DDUR | number | D | DASH target segment duration in seconds to muxer if any, set by dasher    
Role | ROLE | string list | D | List of roles for this pid    
PDesc | PDES | string list | D | List of descriptors for the DASH period containing this pid    
ASDesc | ACDS | string list | D | List of conditionnal descriptors for the DASH AdaptationSet containing this pid. If a pid with the same property type but different value is found, the pids will be in different AdaptationSets    
ASCDesc | AADS | string list | D | List of common descriptors for the DASH AdaptationSet containing this pid    
RDesc | RDES | string list | D | List of descriptors for the DASH Representation containing this pid    
BUrl | BURL | string list | D | List of base URLs for this pid    
Template | DTPL | string | D | Template to use for DASH generation for this pid    
StartNumber | DRSN | unsigned int | D | Start number to use for this pid - cf dasher help    
xlink | XLNK | string | D | Remote period URL for DASH - cf dasher help    
CDur | DCMD | number | D | Max media duration to process from pid in DASH mode    
HLSPL | HLVP | string | D | Name of the HLS variant playlist for this media    
DCue | DCUE | string | D | Name of a cue list file for this pid - see dasher help    
SingleScale | DSTS | boolean | D | Indicates the movie header should use the media timescale of the first track added    
RequireReorder | PUDP | boolean | D | Indicates the PID packets come from source with losses and reordering happening (UDP)    
Primary | PITM | boolean | D | Indicates this is a primary item in isobmf    

# Pixel formats  
  
Name | File extensions | Description    
 --- | --- | ---    
yuv420 | yuv | Planar YUV 420 8 bit    
yuv420_10 | yuvl | Planar YUV 420 10 bit    
yuv422 | yuv2 | Planar YUV 422 8 bit    
yuv422_10 | yp2l | Planar YUV 422 10 bit    
yuv444 | yuv4 | Planar YUV 444 8 bit    
yuv444_10 | yp4l | Planar YUV 444 10 bit    
uyvy | uyvy | Planar UYVY 422 8 bit    
vyuy | vyuy | Planar VYUV 422 8 bit    
yuyv | yuyv | Planar YUYV 422 8 bit    
yvyu | yvyu | Planar YVYU 422 8 bit    
nv12 | nv12 | Semi-planar YUV 420 8 bit, Y plane and UV plane    
nv21 | nv21 | Semi-planar YUV 420 8 bit, Y plane and VU plane    
nv1l | nv1l | Semi-planar YUV 420 10 bit, Y plane and UV plane    
nv2l | nv2l | Semi-planar YUV 420 8 bit, Y plane and VU plane    
yuva | yuva | Planar YUV+alpha 420 8 bit    
yuvd | yuvd | Planar YUV+depth  420 8 bit    
grey | grey | Greyscale 8 bit    
algr | algr | Alpha+Grey 8 bit    
gral | gral | Grey+Alpha 8 bit    
rgb4 | rgb4 | RGB 444, 12 bits (16 stored) / pixel    
rgb5 | rgb5 | RGB 555, 15 bits (16 stored) / pixel    
rgb6 | rgb6 | RGB 555, 16 bits / pixel    
rgba | rgba | RGBA 32 bits (8 bits / component)    
argb | argb | ARGB 32 bits (8 bits / component)    
bgra | bgra | BGRA 32 bits (8 bits / component)    
abgr | abgr | ABGR 32 bits (8 bits / component)    
rgb | rgb | RGB 24 bits (8 bits / component)    
bgr | bgr | BGR 24 bits (8 bits / component)    
xrgb | xrgb | xRGB 32 bits (8 bits / component)    
rgbx | rgbx | RGBx 32 bits (8 bits / component)    
xbgr | xbgr | xBGR 32 bits (8 bits / component)    
bgrx | bgrx | BGRx 32 bits (8 bits / component)    
rgbd | rgbd | RGB+depth 32 bits (8 bits / component)    
rgbds | rgbds | RGB+depth+bit shape (8 bits / RGB component, 7 bit depth (low bits) + 1 bit shape)    
rgbs | rgbs | RGB 24 bits stereo (side-by-side) - to be removed  <br/>    
rgbas | rgbas | RGBA 32 bits stereo (side-by-side) - to be removed  <br/>    

# Audio formats  
  
 Name | File extensions | Description    
 --- | --- | ---    
u8 | pc8 | 8 bit PCM    
s16 | pcm | 16 bit PCM Little Endian    
s24 | s24 | 24 bit PCM    
s32 | s32 | 32 bit PCM Little Endian    
flt | flt | 32-bit floating point PCM    
dbl | dbl | 64-bit floating point PCM    
u8p | pc8p | 8 bit PCM planar    
s16p | pcmp | 16 bit PCM Little Endian planar    
s24p | s24p | 24 bit PCM planar    
s32p | s32p | 32 bit PCM Little Endian planar    
fltp | fltp | 32-bit floating point PCM planar    
dblp | dblp | 64-bit floating point PCM planar    
