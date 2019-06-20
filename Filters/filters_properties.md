[**HOME**](Home) » [**Filters**](Filters) » Built-in Properties
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# GPAC Built-in properties  
  
Built-in properties for PIDs and packets, pixel formats and audio formats. See [GSF mux](gsfmx) filter help for more info on dropable.  
    
  Name | 4CC | type | Dropable | Packet| Description    
--- | --- | --- | --- | --- | ---    
ID | PIDI | unsigned int | no | no | Stream ID    
ESID | ESID | unsigned int | yes | no | MPEG-4 ESID of pid    
ItemID | ITID | unsigned int | no | no | ID of image item in HEIF, same value as ID    
ServiceID | PSID | unsigned int | yes | no | ID of parent service    
ClockID | CKID | unsigned int | yes | no | ID of clock reference pid    
DependencyID | DPID | unsigned int | no | no | ID of layer dependended on    
SubLayer | DPSL | boolean | no | no | pid is a sublayer of the stream depended on rather than an enhancement layer    
PlaybackMode | PBKM | unsigned int | yes | no | Playback mode supported:  <br/>* 0: no time control  <br/>* 1: play/pause/seek,speed=1  <br/>* 2: play/pause/seek,speed>=0  <br/>* 3: play/pause/seek, reverse playback    
Scalable | SCAL | boolean | no | no | Scalable stream    
TileBase | SABT | boolean | no | no | Tile base stream    
Language | LANG | string | no | no | Language code: ISO639 2/3 character code or RFC 4646    
ServiceName | SNAM | string | yes | no | Name of parent service    
ServiceProvider | SPRO | string | yes | no | Provider of parent service    
StreamType | PMST | unsigned int | no | no | Media stream type    
StreamSubtype | PSST | unsigned int | yes | no | Media subtype 4CC (auxiliary, pic sequence, etc ..)    
ISOMSubtype | PIST | unsigned int | yes | no | ISOM media subtype 4CC (avc1 avc2...)    
OrigStreamType | POST | unsigned int | no | no | Original stream type before encryption    
CodecID | POTI | unsigned int | no | no | Codec ID (MPEG-4 OTI or ISOBMFF 4CC)    
InitialObjectDescriptor | PIOD | boolean | no | no | Indicates if pid is declared in the IOD for MPEG-4    
Unframed | PFRM | boolean | no | no | Indicates that the media data is not framed, i.e. each packet is not a complete AU/frame or is not in internal format (eg annexB for avc/hevc, adts for aac)    
UnframedAU | PFRF | boolean | no | no | Indicates that the unframed media still has correct AU boundaries: one packet is one full AU, but the packet format might not be the internal one (eg annexB for avc/hevc, adts for aac)    
LATM | LATM | boolean | no | no | Indicates media is unframed AAC in LATM format    
Duration | PDUR | fraction | no | no | Media duration    
NumFrames | NFRM | unsigned int | yes | no | Number of frames in the stream    
ConstantFrameSize | CFRS | unsigned int | no | no | Size of the frames for constant frame size streams    
TimeshiftDepth | PTSD | fraction | yes | no | Depth of the timeshift buffer    
TimeshiftTime | PTST | number | yes | no | Time in the timeshift buffer in seconds - changes are signaled through pid info (no reconfigure)    
TimeshiftState | PTSS | unsigned int | yes | no | State of timeshift buffer: 0 is OK, 1 is underflow, 2 is overflow - changes are signaled through pid info (no reconfigure)    
Timescale | TIMS | unsigned int | no | no | Media timescale (a timestamp delta of N is N/timescale seconds)    
ProfileLevel | PRPL | unsigned int | yes | no | MPEG-4 profile and level    
DecoderConfig | DCFG | data | no | no | Decoder configuration data    
DecoderConfigEnhancement | ECFG | data | no | no | Decoder configuration data of the enhancement layer(s). Also used by 3GPP/Apple text streams to give the full sample description table used in SDP.    
DecoderConfigIndex | ICFG | unsigned int | no | no | 1-based index of decoder config for ISO base media files    
SampleRate | AUSR | unsigned int | no | no | Audio sample rate    
SamplesPerFrame | FRMS | unsigned int | no | no | Number of audio sample in one coded frame    
NumChannels | CHNB | unsigned int | no | no | Number of audio channels    
ChannelLayout | CHLO | unsigned int | no | no | Channel Layout    
AudioFormat | AFMT | audio format | no | no | Audio sample format    
AudioPlaybackSpeed | ASPD | number | yes | no | Audio playback speed, only used for audio output reconfiguration    
Delay | MDLY | int | no | no | Delay of presentation compared to composition timestamps, in media timescale. Positive value imply holding (delaying) the stream. Negative value imply skipping the beginning of stream    
CTSShift | MDTS | unsigned int | no | no | CTS offset to apply in case of negative ctts    
Width | WIDT | unsigned int | no | no | Visual Width (video / text / graphics)    
Height | HEIG | unsigned int | no | no | Visual Height (video / text / graphics)    
PixelFormat | PFMT | pixel format | no | no | Pixel format    
Stride | VSTY | unsigned int | no | no | Image or Y/alpha plane stride    
StrideUV | VSTC | unsigned int | no | no | UV plane or U/V planes stride    
BitDepthLuma | YBPS | unsigned int | no | no | Bit depth for luma components    
BitDepthChroma | CBPS | unsigned int | no | no | Bit depth for chroma components    
FPS | VFPF | fraction | no | no | Video framerate    
Interlaced | VILC | boolean | no | no | Video interlaced flag    
SAR | PSAR | fraction | no | no | Sample (ie pixel) aspect ratio    
PAR | VPAR | fraction | yes | no | Picture aspect ratio    
MaxWidth | MWID | unsigned int | no | no | Maximum width (video / text / graphics) of all enhancement layers    
MaxHeight | MHEI | unsigned int | no | no | Maximum height (video / text / graphics) of all enhancement layers    
ZOrder | VZIX | unsigned int | no | no | Z-order of the video, from 0 (first) to max int (last)    
TransX | VTRX | int | no | no | Horizontal translation of the video    
TransY | VTRY | int | no | no | Vertical translation of the video    
Hidden | HIDE | boolean | no | no | Indicates the PID is hidden in visual/audio rendering    
CropOrigin | VCXY | vec2d int | no | no | Position in source window, X,Y indicates coord in source    
OriginalSize | VOWH | vec2d int | no | no | Original resolution of video    
SRD | SRD  | vec4d int | no | no | Position and size of the video in the referential given by SRDRef    
SRDRef | SRDR | vec2d int | no | no | Width and Height of the SRD referential    
Alpha | VALP | boolean | no | no | Indicates the video in this pid is an alpha map    
Bitrate | RATE | unsigned int | no | no | Bitrate in bps    
Maxrate | MRAT | unsigned int | no | no | Max bitrate in bps    
DBSize | DBSZ | unsigned int | no | no | Decode buffer size in bytes    
MediaDataSize | MDSZ | unsigned long int | yes | no | Size in bytes of media data    
DataRef | DREF | boolean | yes | no | Data referencing is possible (each compressed frame is a continuous set of bytes in source, with no transformation)    
URL | FURL | string | yes | no | URL of source    
RemoteURL | RURL | string | yes | no | Remote URL of source - used for MPEG-4 systems    
RedirectURL | RELO | string | yes | no | Redirection URL of source    
SourcePath | FSRC | string | yes | no | Path of source file on file system    
MIME Type | MIME | string | yes | no | MIME type of source    
Extension | FEXT | string | yes | no | File extension of source    
Cached | CACH | boolean | yes | no | indicates the file is completely cached    
DownloadRate | DLBW | unsigned int | yes | no | Dowload rate of resource in bits per second - changes are signaled through pid info (no reconfigure)    
DownloadSize | DLSZ | unsigned long int | yes | no | Size of resource in bytes    
DownBytes | DLBD | unsigned long int | yes | no | Number of bytes downloaded - changes are signaled through pid info (no reconfigure)    
ByteRange | FBRA | 64-bit fraction | yes | no | Byte range of resource    
DisableProgressive | NPRG | boolean | yes | no | stream/file cannot be progressivley uploaded because first blocks need patching upon closing    
IsoAltBrands | ABRD | uint list | yes | no | indicates ISOBMFF brands associated with PID/file    
IsoBrand | MBRD | unsigned int | yes | no | indicates ISOBMFF major brand associated with PID/file    
ServiceWidth | DWDT | unsigned int | yes | no | Display width of service    
ServiceHeight | DHGT | unsigned int | yes | no | Display height of service    
CarouselRate | CARA | unsigned int | yes | no | Repeat rate in ms for systems carousel data    
UTC | UTCD | unsigned long int | yes | no | UTC date and time of PID    
UTCTimestamp | UTCT | unsigned long int | yes | no | Timestamp corresponding to UTC date and time    
AudioVolume | AVOL | unsigned int | yes | no | Volume of audio    
AudioPan | APAN | unsigned int | yes | no | Balance/Pan of audio    
AudioPriority | APRI | unsigned int | yes | no | Audio thread priority    
ProtectionScheme | SCHT | unsigned int | no | no | Protection scheme type (4CC) used    
SchemeVersion | SCHV | unsigned int | no | no | Protection scheme version used    
SchemeURI | SCHU | string | no | no | Protection scheme URI    
KMS_URI | KMSU | string | no | no | URI for key management system    
SelectiveEncryption | ISSE | boolean | no | no | Indicates if ISAM/OMA selective encryption is used    
IVLength | ISIV | unsigned int | no | no | ISMA IV size    
KILength | ISKI | unsigned int | no | no | ISMA KeyIndication size    
CryptType | OMCT | unsigned int | no | no | OMA encryption type    
ContentID | OMID | string | no | no | OMA Content ID    
TextualHeaders | OMTH | string | no | no | OMA textual headers    
PlaintextLen | OMPT | unsigned long int | no | no | OMA size of plaintext data    
CryptInfo | ECRI | string | yes | no | URL (local file only) of crypt info file for this pid    
DecryptInfo | EDRI | string | yes | no | URL (local file only) of crypt info file for this pid - see decrypter help    
SenderNTP | NTPS | unsigned long int | yes | yes | Sender NTP time    
Encrypted | EPCK | boolean | no | no | Packets for the stream are by default encrypted (however the encryption state is carried in packet crypt flags) - changes are signaled through pid_set_info (no reconfigure)    
OMAPreview | ODPR | unsigned long int | no | no | OMA Preview range     
CENC_PSSH | PSSH | data | no | no | PSSH blob for CENC, formatted as (u32)NbSystems [ (bin128)SystemID(u32)version(u32)KID_count[ (bin128)keyID ] (u32)priv_size(char*priv_size)priv_data]    
CENC_SAI | SAIS | data | no | yes | CENC SAI for the packet, formated as (char(IV_Size))IV(u16)NbSubSamples [(u16)ClearBytes(u32)CryptedBytes]    
KID | SKID | data | no | no | Key ID for packets of the PID - changes are signaled through pid_set_info (no reconfigure)    
IVSize | SAIV | unsigned int | no | no | IV size for packets of the PID    
ConstantIV | CBIV | data | no | no | Constant IV for packets of the PID    
CENCPattern | CPTR | fraction | no | no | CENC crypt pattern, CENC pattern, skip as frac.num crypt as frac.den    
CENCStore | CSTR | unsigned int | no | no | Storage location 4CC of SAI data    
AMRModeSet | AMST | unsigned int | no | no | ModeSet for AMR and AMR-WideBand    
SubSampleInfo | SUBS | data | no | no | Binary blob describing N subsamples of the sample, formatted as N [(u32)flags(u32)size(u32)reserved(u8)priority(u8) discardable]    
NALUMaxSize | NALS | unsigned int | no | no | Max size of NAL units in stream - changes are signaled through pid_set_info (no reconfigure)    
FileNumber | FNUM | unsigned int | no | yes | Index of file when dumping to files    
FileName | FNAM | string | no | yes | Name of output file when dumping / dashing. Must be set on first packet belonging to new file    
IDXName | INAM | string | no | yes | Name of index file when dashing MPEG-2 TS. Must be set on first packet belonging to new file    
EODS | EODS | boolean | no | yes | End of DASH segment    
MaxFrameSize | MFRS | unsigned int | yes | no | Max size of frame in stream - changes are signaled through pid_set_info (no reconfigure)    
AvgFrameSize | AFRS | unsigned int | yes | no | Average size of frame in stream (isobmff only, static property)    
MaxTSDelta | MTSD | unsigned int | yes | no | Maximum DTS delta between frames (isobmff only, static property)    
MaxCTSOffset | MCTO | unsigned int | yes | no | Maximum absolute CTS offset (isobmff only, static property)    
ConstantDuration | SCTD | unsigned int | yes | no | Constant duration of samples, 0 means variable duration (isobmff only, static property)    
TrackTemplate | ITKT | data | yes | no | ISOBMFF serialized track box for this PID, without any sample info (empty stbl and empty dref) - used by isomuxer to reinject specific boxes of input ISOBMFF track    
MovieUserData | IMUD | data | yes | no | ISOBMFF serialized moov UDTA and other moov-level boxes (list) for this PID - used by isomuxer to reinject specific boxes of input ISOBMFF moov    
TrackHandler | IHDL | string | yes | no | ISOBMFF track handler name    
TrackFlags | ITKF | unsigned int | yes | no | ISOBMFF track header flags    
TrackMatrix | ITKM | uint list | yes | no | ISOBMFF track header matrix    
Period | PEID | string | yes | no | ID of DASH period    
PStart | PEST | number | yes | no | DASH Period start - cf dasher help    
PDur | PEDU | number | yes | no | DASH Period duration - cf dasher help    
Representation | DRID | string | yes | no | ID of DASH representation    
ASID | DAID | unsigned int | yes | no | ID of parent DASH AS    
MuxSrc | MSRC | string | yes | no | Name of mux source(s), set by dasher to direct its outputs    
DashMode | DMOD | unsigned int | yes | no | DASH mode to be used by muxer if any, set by dasher. 0 is no DASH, 1 is regular DASH, 2 is VoD    
DashDur | DDUR | number | yes | no | DASH target segment duration in seconds to muxer if any, set by dasher    
Role | ROLE | string list | yes | no | List of roles for this pid    
PDesc | PDES | string list | yes | no | List of descriptors for the DASH period containing this pid    
ASDesc | ACDS | string list | yes | no | List of conditionnal descriptors for the DASH AdaptationSet containing this pid. If a pid with the same property type but different value is found, the pids will be in different AdaptationSets    
ASCDesc | AADS | string list | yes | no | List of common descriptors for the DASH AdaptationSet containing this pid    
RDesc | RDES | string list | yes | no | List of descriptors for the DASH Representation containing this pid    
BUrl | BURL | string list | yes | no | List of base URLs for this pid    
Template | DTPL | string | yes | no | Template to use for DASH generation for this pid    
StartNumber | DRSN | unsigned int | yes | no | Start number to use for this pid - cf dasher help    
xlink | XLNK | string | yes | no | Remote period URL for DASH - cf dasher help    
CDur | DCMD | number | yes | no | Max media duration to process from pid in DASH mode    
HLSPL | HLVP | string | yes | no | Name of the HLS variant playlist for this media    
DCue | DCUE | string | yes | no | Name of a cue list file for this pid - see dasher help    
SingleScale | DSTS | boolean | yes | no | Indicates the movie header should use the media timescale of the first track added    
RequireReorder | PUDP | boolean | yes | no | Indicates the PID packets come from source with losses and reordering happening (UDP)    
Primary | PITM | boolean | yes | no | Indicates this is a primary item in isobmf    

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
