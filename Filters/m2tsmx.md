[**HOME**](Home) » [**Filters**](Filters) » MPEG-2 TS muxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# MPEG-2 TS muxer  
  
Register name used to load filter: __m2tsmx__  
This filter may be automatically loaded during graph resolution.  
  
GPAC TS multiplexer selects M2TS PID for media streams using the PID of the PMT plus the stream index.  
For example, default config creates the first program with a PMT PID 100, the first stream will have a PID of 101.  
Streams are grouped in programs based on input PID property ServiceID if present. If absent, stream will go in the program with service ID as indicated by [sid](#sid) option.  
[name](#name) option is overriden by input PID property `ServiceName`.  
[provider](#provider) option is overriden by input PID property `ServiceProvider`.  
  

# Time and External Media Information (TEMI)  
  
The [temi](#temi) option allows specifying a list of URLs or timeline IDs to insert in the program.  
Only a single TEMI timeline can be specified per PID.  
The syntax is a comma-separated list of one or more TEMI description, each of them separated by '#'  
Each TEMI description is formated as #ServiceID#ID_OR_URL, with:  
* ServiceID: optional, number indicating the target serviceID  
* ID_OR_URL: If numbern indicates the TEMI ID to use for external timeline. Otherwise, gives the URL to insert  
Each comma-separated description designs a stream index in the target service.  
Example
```
temi="url"
```  
Iinserts a TEMI URL+timecode in the first stream of all programs.  
Example
```
temi="url,4"
```  
Inserts a TEMI URL+timecode in the first stream of all programs and an external TEMI with ID 4 in the second stream of all programs.  
Example
```
temi="#20#4,#10#URL"
```  
Inserts an external TEMI with ID 4 in the first stream of program with ServiceID 20 and a TEMI URL to the second stream of program with ServiceID 10.  
Example
```
temi="#20#4,,#10#URL"
```  
Inserts an external TEMI with ID 4 in the first stream of program with ServiceID 20 and a TEMI URL to the third stream of program with ServiceID 10 (and nothing on second stream).  
  

# Notes  
  
In DASH mode, the PCR is always initialized at 0, and [flush_rap](#flush_rap) is automatically set.  
The filter  watches the property `FileNumber` on incoming packets to create new files or new segments in DASH mode.  
  
  

# Options    
  
<a id="breq">__breq__</a> (uint, default: _100_): buffer requirements in ms for input pids  
<a id="pmt_id">__pmt_id__</a> (uint, default: _100_): define the ID of the first PMT to use in the mux  
<a id="rate">__rate__</a> (uint, default: _0_): target rate in bps of the multiplex. If not set, variable rate is used  
<a id="pmt_rate">__pmt_rate__</a> (uint, default: _200_): interval between PMT in ms  
<a id="pat_rate">__pat_rate__</a> (uint, default: _200_): interval between PAT in ms  
<a id="pcr_offset">__pcr_offset__</a> (uint, default: _-1_): offset all timestamps from PCR by V, in 90kHz. Default value is computed based on input media  
<a id="mpeg4">__mpeg4__</a> (enum, default: _none_): force usage of MPEG-4 signaling (IOD and SL Config).  
* none: disables 4on2  
* full: sends AUs as SL packets over section for OD, section/pes for scene (cf bifs_pes)  
* scene: sends only scene streams as 4on2 but uses regular PES without SL for audio and video  
  
<a id="pmt_version">__pmt_version__</a> (uint, default: _200_): set version number of the PMT  
<a id="disc">__disc__</a> (bool, default: _false_): set the discontinuity marker for the first packet of each stream  
<a id="repeat_rate">__repeat_rate__</a> (uint, default: _0_): interval in ms between two carousel send for MPEG-4 systems. Is overriden by carousel duration PID property if defined  
<a id="repeat_img">__repeat_img__</a> (uint, default: _0_): interval in ms between resending (as PES) of single-image streams. If 0, image data is sent once only  
<a id="max_pcr">__max_pcr__</a> (uint, default: _100_): set max interval in ms between 2 PCR  
<a id="nb_pack">__nb_pack__</a> (uint, default: _4_): pack N TS packets in output packets  
<a id="pes_pack">__pes_pack__</a> (enum, default: _audio_): set AU to PES packing mode.  
* audio: will pack only multiple audio AUs in a PES  
* none: make exactly one AU per PES  
* all: will pack multiple AUs per PES for all streams  
  
<a id="realtime">__realtime__</a> (bool, default: _false_): use real-time output  
<a id="bifs_pes">__bifs_pes__</a> (enum, default: _off_): select BIFS streams packetization (PES vs sections)  
* on: uses BIFS PES  
* off: uses BIFS sections  
* copy: uses BIFS PES but removes timestamps in BIFS SL and only carries PES timestamps  
  
<a id="flush_rap">__flush_rap__</a> (bool, default: _false_): force flushing mux program when RAP is found on video, and injects PAT and PMT before the next video PES begin  
<a id="pcr_only">__pcr_only__</a> (bool, default: _false_): enable PCR-only TS packets  
<a id="pcr_init">__pcr_init__</a> (lsint, default: _-1_): set initial PCR value for the programs. Negative value implies random value is picked  
<a id="sid">__sid__</a> (uint, default: _0_): set service ID for the program - see filter help  
<a id="name">__name__</a> (str): set service name for the program - see filter help  
<a id="provider">__provider__</a> (str): set service provider name for the program - see filter help  
<a id="sdt_rate">__sdt_rate__</a> (uint, default: _0_): interval in ms between two DVB SDT tables. If 0, SDT is disabled  
<a id="temi">__temi__</a> (str): insert TEMI time codes in adaptation field - see filter help  
<a id="temi_delay">__temi_delay__</a> (uint, default: _1000_): set delay in ms between two TEMI url descriptors  
<a id="temi_offset">__temi_offset__</a> (uint, default: _0_): set offset in ms  to add to TEMI timecodes  
<a id="temi_ntp">__temi_ntp__</a> (bool, default: _false_): insert NTP timestamp in TEMI timeline descriptor  
<a id="log_freq">__log_freq__</a> (uint, default: _500_): delay between logs for realtime mux  
<a id="latm">__latm__</a> (bool, default: _false_): use LATM AAC encapsulation instead of regular ADTS  
<a id="subs_sidx">__subs_sidx__</a> (sint, default: _-1_): number of subsegments per sidx. negative value disables sidx  
  
