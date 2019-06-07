[**HOME**](Home) » [**Filters**](Filters) » Built-in Properties
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->
# GPAC Built-in properties
Built-in properties for PIDs and packets "Name (4CC type FLAGS): description"  
FLAGS can be D (dropable - cf gsfm help), P (packet)  
  
__ID__ (PIDI unsigned int ):                Stream ID  
__ESID__ (ESID unsigned int D):             MPEG-4 ESID of pid - mandatory if MPEG-4 Systems used  
__ItemID__ (ITID unsigned int ):            ID of image item in HEIF, same value as ID  
__ServiceID__ (PSID unsigned int D):        ID of parent service  
__ClockID__ (CKID unsigned int D):          ID of clock reference pid  
__DependencyID__ (DPID unsigned int ):      ID of layer dependended on  
__SubLayer__ (DPSL boolean ):               pid is a sublayer of the stream depended on rather than an enhancement layer  
__PlaybackMode__ (PBKM unsigned int D):     Playback mode supported:  
- 0: no time control  
- 1: play/pause/seek,speed=1  
- 2: play/pause/seek,speed>=0  
- 3: play/pause/seek, reverse playback  
__Scalable__ (SCAL boolean ):               Scalable stream  
__TileBase__ (SABT boolean ):               Tile base stream  
__Language__ (LANG string ):                Language code: ISO639 2/3 character code or RFC 4646  
__ServiceName__ (SNAM string D):            Name of parent service  
__ServiceProvider__ (SPRO string D):        Provider of parent service  
__StreamType__ (PMST unsigned int ):        Media stream type  
__StreamSubtype__ (PSST unsigned int D):    Media subtype 4CC (auxiliary, pic sequence, etc ..)  
__ISOMSubtype__ (PIST unsigned int D):      ISOM media subtype 4CC (avc1 avc2...)  
__OrigStreamType__ (POST unsigned int ):    Original stream type before encryption  
__CodecID__ (POTI unsigned int ):           Codec ID (MPEG-4 OTI or ISOBMFF 4CC)  
__InitialObjectDescriptor__ (PIOD boolean ):Indicates if pid is declared in the IOD for MPEG-4  
__Unframed__ (PFRM boolean ):               Indicates that the media data is not framed, i.e. each packet is not a complete AU/frame or is not in internal format (eg annexB for avc/hevc, adts for aac)  
__UnframedAU__ (PFRF boolean ):             Indicates that the unframed media still has correct AU boundaries: one packet is one full AU, but the packet format might not be the internal one (eg annexB for avc/hevc, adts for aac)  
__LATM__ (LATM boolean ):                   Indicates media is unframed AAC in LATM format  
__Duration__ (PDUR fraction ):              Media duration  
__NumFrames__ (NFRM unsigned int D):        Number of frames in the stream  
__ConstantFrameSize__ (CFRS unsigned int ): Size of the frames for constant frame size streams  
__TimeshiftDepth__ (PTSD fraction D):       Depth of the timeshift buffer  
__TimeshiftTime__ (PTST number D):          Time in the timeshift buffer in seconds - changes are signaled through pid info (no reconfigure)  
__TimeshiftState__ (PTSS unsigned int D):   State of timeshift buffer: 0 is OK, 1 is underflow, 2 is overflow - changes are signaled through pid info (no reconfigure)  
__Timescale__ (TIMS unsigned int ):         Media timescale (a timestamp delta of N is N/timescale seconds)  
__ProfileLevel__ (PRPL unsigned int D):     MPEG-4 profile and level  
__DecoderConfig__ (DCFG data ):             Decoder configuration data  
__DecoderConfigEnhancement__ (ECFG data ):  Decoder configuration data of the enhancement layer(s). Also used by 3GPP/Apple text streams to give the full sample description table used in SDP.  
__DecoderConfigIndex__ (ICFG unsigned int ):1-based index of decoder config for ISO base media files  
__SampleRate__ (AUSR unsigned int ):        Audio sample rate  
__SamplesPerFrame__ (FRMS unsigned int ):   Number of audio sample in one coded frame  
__NumChannels__ (CHNB unsigned int ):       Number of audio channels  
__ChannelLayout__ (CHLO unsigned int ):     Channel Layout  
__AudioFormat__ (AFMT audio format ):       Audio sample format  
	Names: none,u8,s16,s24,s32,flt,dbl,u8p,s16p,s24p,s32p,fltp,dblp  
	File extensions: pc8|pcm|s24|s32|flt|dbl|pc8p|pcmp|s24p|s32p|fltp|dblp  
__AudioPlaybackSpeed__ (ASPD number D):     Audio playback speed, only used for audio output reconfiguration  
__Delay__ (MDLY int ):                      Delay of presentation compared to composition timestamps, in media timescale. Positive value imply holding (delaying) the stream. Negative value imply skipping the beginning of stream  
__CTSShift__ (MDTS unsigned int ):          CTS offset to apply in case of negative ctts  
__Width__ (WIDT unsigned int ):             Visual Width (video / text / graphics)  
__Height__ (HEIG unsigned int ):            Visual Height (video / text / graphics)  
__PixelFormat__ (PFMT pixel format ):       Pixel format  
	Names: none,yuv420,yuv420_10,yuv422,yuv422_10,yuv444,yuv444_10,uyvy,vyuy,yuyv,yvyu,nv12,nv21,nv1l,nv2l,yuva,yuvd,grey,algr,gral,rgb4,rgb5,rgb6,rgba,argb,bgra,abgr,rgb,bgr,xrgb,rgbx,xbgr,bgrx,rgbd,rgbds,rgbs,rgbas  
	File extensions: yuv|yuvl|yuv2|yp2l|yuv4|yp4l|uyvy|vyuy|yuyv|yvyu|nv12|nv21|nv1l|nv2l|yuva|yuvd|grey|algr|gral|rgb4|rgb5|rgb6|rgba|argb|bgra|abgr|rgb|bgr|xrgb|rgbx|xbgr|bgrx|rgbd|rgbds|rgbs|rgbas  
__Stride__ (VSTY unsigned int ):            Image or Y/alpha plane stride  
__StrideUV__ (VSTC unsigned int ):          UV plane or U/V planes stride  
__BitDepthLuma__ (YBPS unsigned int ):      Bit depth for luma components  
__BitDepthChroma__ (CBPS unsigned int ):    Bit depth for chroma components  
__FPS__ (VFPF fraction ):                   Video framerate  
__Interlaced__ (VILC boolean ):             Video interlaced flag  
__SAR__ (PSAR fraction ):                   Sample (ie pixel) aspect ratio  
__PAR__ (VPAR fraction D):                  Picture aspect ratio  
__MaxWidth__ (MWID unsigned int ):          Maximum width (video / text / graphics) of all enhancement layers  
__MaxHeight__ (MHEI unsigned int ):         Maximum height (video / text / graphics) of all enhancement layers  
__ZOrder__ (VZIX unsigned int ):            Z-order of the video, from 0 (first) to max int (last)  
__TransX__ (VTRX int ):                     Horizontal translation of the video  
__TransY__ (VTRY int ):                     Vertical translation of the video  
__Hidden__ (HIDE boolean ):                 Indicates the PID is hidden in visual/audio rendering  
__CropOrigin__ (VCXY vec2d int ):           Position in source window, X,Y indicates coord in source  
__OriginalSize__ (VOWH vec2d int ):         Original resolution of video  
__SRD__ (SRD  vec4d int ):                  Position and size of the video in the referential given by SRDRef  
__SRDRef__ (SRDR vec2d int ):               Width and Height of the SRD referential  
__Alpha__ (VALP boolean ):                  Indicates the video in this pid is an alpha map  
__Bitrate__ (RATE unsigned int ):           Bitrate in bps  
__Maxrate__ (MRAT unsigned int ):           Max bitrate in bps  
__DBSize__ (DBSZ unsigned int ):            Decode buffer size in bytes  
__MediaDataSize__ (MDSZ unsigned long int D):Size in bytes of media data  
__DataRef__ (DREF boolean D):               Data referencing is possible (each compressed frame is a continuous set of bytes in source, with no transformation)  
__URL__ (FURL string D):                    URL of source  
__RemoteURL__ (RURL string D):              Remote URL of source - used for MPEG-4 systems  
__RedirectURL__ (RELO string D):            Redirection URL of source  
__SourcePath__ (FSRC string D):             Path of source file on file system  
__MIME__ Type (MIME string D):              MIME type of source  
__Extension__ (FEXT string D):              File extension of source  
__Cached__ (CACH boolean D):                indicates the file is completely cached - changes are signaled through pid info (no reconfigure)  
__DownloadRate__ (DLBW unsigned int D):     Dowload rate of resource in bits per second - changes are signaled through pid info (no reconfigure)  
__DownloadSize__ (DLSZ unsigned long int D):Size of resource in bytes  
__DownBytes__ (DLBD unsigned long int D):   Number of bytes downloaded - changes are signaled through pid info (no reconfigure)  
__ByteRange__ (FBRA 64-bit fraction D):     Byte range of resource  
__DisableProgressive__ (NPRG boolean D):    stream/file cannot be progressivley uploaded because first blocks need patching upon closing  
__IsoAltBrands__ (ABRD uint list D):        indicates ISOBMFF brands associated with PID/file  
__IsoBrand__ (MBRD unsigned int D):         indicates ISOBMFF major brand associated with PID/file  
__ServiceWidth__ (DWDT unsigned int D):     Display width of service  
__ServiceHeight__ (DHGT unsigned int D):    Display height of service  
__CarouselRate__ (CARA unsigned int D):     Repeat rate in ms for systems carousel data  
__UTC__ (UTCD unsigned long int D):         UTC date and time of PID  
__UTCTimestamp__ (UTCT unsigned long int D):Timestamp corresponding to UTC date and time  
__AudioVolume__ (AVOL unsigned int D):      Volume of audio  
__AudioPan__ (APAN unsigned int D):         Balance/Pan of audio  
__AudioPriority__ (APRI unsigned int D):    Audio thread priority  
__ProtectionScheme__ (SCHT unsigned int ):  Protection scheme type (4CC) used  
__SchemeVersion__ (SCHV unsigned int ):     Protection scheme version used  
__SchemeURI__ (SCHU string ):               Protection scheme URI  
__KMS_URI__ (KMSU string ):                 URI for key management system  
__SelectiveEncryption__ (ISSE boolean ):    Indicates if ISAM/OMA selective encryption is used  
__IVLength__ (ISIV unsigned int ):          ISMA IV size  
__KILength__ (ISKI unsigned int ):          ISMA KeyIndication size  
__CryptType__ (OMCT unsigned int ):         OMA encryption type  
__ContentID__ (OMID string ):               OMA Content ID  
__TextualHeaders__ (OMTH string ):          OMA textual headers  
__PlaintextLen__ (OMPT unsigned long int ): OMA size of plaintext data  
__CryptInfo__ (ECRI string D):              URL (local file only) of crypt info file for this pid  
__DecryptInfo__ (EDRI string D):            URL (local file only) of crypt info file for this pid - see decrypter help  
__SenderNTP__ (NTPS unsigned long int DP):  Sender NTP time  
__Encrypted__ (EPCK boolean ):              Packets for the stream are by default encrypted (however the encryption state is carried in packet crypt flags) - changes are signaled through pid_set_info (no reconfigure)  
__OMAPreview__ (ODPR unsigned long int ):   OMA Preview range   
__CENC_PSSH__ (PSSH data ):                 PSSH blob for CENC, formatted as (u32)NbSystems [(bin128)SystemID(u32)version(u32)KID_count[(bin128)keyID](u32)priv_size(char*priv_size)priv_data]  
__CENC_SAI__ (SAIS data P):                 CENC SAI for the packet, formated as (char(IV_Size))IV(u16)NbSubSamples [(u16)ClearBytes(u32)CryptedBytes]  
__KID__ (SKID data ):                       Key ID for packets of the PID - changes are signaled through pid_set_info (no reconfigure)  
__IVSize__ (SAIV unsigned int ):            IV size for packets of the PID  
__ConstantIV__ (CBIV data ):                Constant IV for packets of the PID  
__CENCPattern__ (CPTR fraction ):           CENC crypt pattern, CENC pattern, skip as frac.num crypt as frac.den  
__CENCStore__ (CSTR unsigned int ):         Storage location 4CC of SAI data  
__AMRModeSet__ (AMST unsigned int ):        ModeSet for AMR and AMR-WideBand  
__SubSampleInfo__ (SUBS data ):             Binary blob describing N subsamples of the sample, formatted as N [(u32)flags(u32)size(u32)reserved(u8)priority(u8) discardable]  
__NALUMaxSize__ (NALS unsigned int ):       Max size of NAL units in stream - changes are signaled through pid_set_info (no reconfigure)  
__FileNumber__ (FNUM unsigned int P):       Index of file when dumping to files  
__FileName__ (FNAM string P):               Name of output file when dumping / dashing. Must be set on first packet belonging to new file  
__IDXName__ (INAM string P):                Name of index file when dashing MPEG-2 TS. Must be set on first packet belonging to new file  
__EODS__ (EODS boolean P):                  End of DASH segment  
__MaxFrameSize__ (MFRS unsigned int D):     Max size of frame in stream - changes are signaled through pid_set_info (no reconfigure)  
__AvgFrameSize__ (AFRS unsigned int D):     Average size of frame in stream (isobmff only, static property)  
__MaxTSDelta__ (MTSD unsigned int D):       Maximum DTS delta between frames (isobmff only, static property)  
__MaxCTSOffset__ (MCTO unsigned int D):     Maximum absolute CTS offset (isobmff only, static property)  
__ConstantDuration__ (SCTD unsigned int D): Constant duration of samples, 0 means variable duration (isobmff only, static property)  
__TrackTemplate__ (ITKT data D):            ISOBMFF serialized track box for this PID, without any sample info (empty stbl and empty dref) - used by isomuxer to reinject specific boxes of input ISOBMFF track  
__MovieUserData__ (IMUD data D):            ISOBMFF serialized moov UDTA and other moov-level boxes (list) for this PID - used by isomuxer to reinject specific boxes of input ISOBMFF moov  
__Period__ (PEID string D):                 ID of DASH period  
__PStart__ (PEST number D):                 DASH Period start - cf dasher help  
__PDur__ (PEDU number D):                   DASH Period duration - cf dasher help  
__Representation__ (DRID string D):         ID of DASH representation  
__ASID__ (DAID unsigned int D):             ID of parent DASH AS  
__MuxSrc__ (MSRC string D):                 Name of mux source(s), set by dasher to direct its outputs  
__DashMode__ (DMOD unsigned int D):         DASH mode to be used by muxer if any, set by dasher. 0 is no DASH, 1 is regular DASH, 2 is VoD  
__DashDur__ (DDUR number D):                DASH target segment duration in seconds to muxer if any, set by dasher  
__Role__ (ROLE string list D):              List of roles for this pid  
__PDesc__ (PDES string list D):             List of descriptors for the DASH period containing this pid  
__ASDesc__ (ACDS string list D):            List of conditionnal descriptors for the DASH AdaptationSet containing this pid. If a pid with the same property type but different value is found, the pids will be in different AdaptationSets  
__ASCDesc__ (AADS string list D):           List of common descriptors for the DASH AdaptationSet containing this pid  
__RDesc__ (RDES string list D):             List of descriptors for the DASH Representation containing this pid  
__BUrl__ (BURL string list D):              List of base URLs for this pid  
__Template__ (DTPL string D):               Template to use for DASH generation for this pid  
__StartNumber__ (DRSN unsigned int D):      Start number to use for this pid - cf dasher help  
__xlink__ (XLNK string D):                  Remote period URL for DASH - cf dasher help  
__CDur__ (DCMD number D):                   Max media duration to process from pid in DASH mode  
__HLSPL__ (HLVP string D):                  Name of the HLS variant playlist for this media  
__DCue__ (DCUE string D):                   Name of a cue list file for this pid - see dasher help  
__SingleScale__ (DSTS boolean D):           Indicates the movie header should use the media timescale of the first track added  
__RequireReorder__ (PUDP boolean D):        Indicates the PID packets come from source with losses and reordering happening (UDP)  
__Primary__ (PITM boolean D):               Indicates this is a primary item in isobmf  
