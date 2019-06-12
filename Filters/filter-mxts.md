[**HOME**](Home) » [**Filters**](Filters) » MPEG-2 TS muxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# mxts  
  
Description: MPEG-2 TS muxer  
  
GPAC TS multiplexer selects M2TS PID for media streams using the PID of the PMT plus the stream index.  
For example, default config creates the first program with a PMT PID 100, the first stream will have a PID of 101.  
Streams are grouped in programs based on input PID property ServiceID if present. If absent, stream will go in the program with service ID as indicated by sid option  
name option is overriden by input PID property ServiceName  
provider option is overriden by input PID property ServiceProvider  
  
The temi option allows specifying a list of URLs or timeline IDs to insert in the program.  
Only a single TEMI timeline can be specified per PID.  
The syntax is a comma-separated list of one or more TEMI description, each of them separated by '#'  
Each TEMI description is formated as #ServiceID#ID_OR_URL, with:  
- ServiceID: optional, number indicating the target serviceID  
- ID_OR_URL: If numbern indicates the TEMI ID to use for external timeline. Otherwise, gives the URL to insert  
Each comma-separated description designs a stream index in the target service. Ex:  
temi="url": inserts a temi URL+timecode in the first stream of all programs  
temi="url,4": inserts a temi URL+timecode in the first stream of all programs and an external temi with ID 4 in the second stream of all programs  
temi="#20#4,#10#URL": inserts an external temi with ID 4 in the first stream of program with ServiceID 20 and a temi URL to the second stream of program with ServiceID 10  
temi="#20#4,,#10#URL": inserts an external temi with ID 4 in the first stream of program with ServiceID 20 and a temi URL to the third stream of program with ServiceID 10 (and nothing on second stream)  
  
In DASH mode, the PCR is always initialized at 0, and flush_rap is automatically set.  
  
  

# Options    
  
__breq__ (unsigned int                       Default 100. ):    
	buffer requirements in ms for input pids  
__pmt_id__ (unsigned int                     Default 100. ):    
	define the ID of the first PMT to use in the mux  
__rate__ (unsigned int                       Default 0. ):    
	target rate in bps of the multiplex. If not set, variable rate is used  
__pmt_rate__ (unsigned int                   Default 200. ):    
	interval between PMT in ms  
__pat_rate__ (unsigned int                   Default 200. ):    
	interval between PAT in ms  
__pcr_offset__ (unsigned int                 Default -1. ):    
	offset all timestamps from PCR by V, in 90kHz. Default value is computed based on input media  
__mpeg4__ (unsigned int                      Default none.  Enum: none|full|scene.):    
	force usage of MPEG-4 signaling (IOD and SL Config).  
- none: disables 4on2  
- full: sends AUs as SL packets over section for OD, section/pes for scene (cf bifs_pes)  
- scene: sends only scene streams as 4on2 but uses regular PES without SL for audio and video  
  
__pmt_version__ (unsigned int                Default 200. ):    
	set version number of the PMT  
__disc__ (boolean                            Default false. ):    
	set the discontinuity marker for the first packet of each stream  
__repeat_rate__ (unsigned int                Default 0. ):    
	interval in ms between two carousel send for MPEG-4 systems. Is overriden by carousel duration PID property if defined  
__repeat_img__ (unsigned int                 Default 0. ):    
	interval in ms between resending (as PES) of single-image streams. If 0, image data is sent once only  
__max_pcr__ (unsigned int                    Default 100. ):    
	set max interval in ms between 2 PCR  
__nb_pack__ (unsigned int                    Default 4. ):    
	pack N TS packets in output packets  
__pes_pack__ (unsigned int                   Default audio.  Enum: audio|none|all.):    
	set AU to PES packing mode.  
- audio: will pack only multiple audio AUs in a PES  
- none: make exactly one AU per PES  
- all: will pack multiple AUs per PES for all streams  
  
__rt__ (boolean                              Default false. ):    
	use real-time output  
__bifs_pes__ (unsigned int                   Default off.  Enum: off|on|copy.):    
	select BIFS streams packetization (PES vs sections)  
- on: uses BIFS PES  
- off: uses BIFS sections  
- copy: uses BIFS PES but removes timestamps in BIFS SL and only carries PES timestamps  
  
__flush_rap__ (boolean                       Default false. ):    
	force flushing mux program when RAP is found on video, and injects PAT and PMT before the next video PES begin  
__pcr_only__ (boolean                        Default false. ):    
	enable PCR-only TS packets  
__pcr_init__ (long int                       Default -1. ):    
	set initial PCR value for the programs. Negative value implies random value is picked  
__sid__ (unsigned int                        Default 0. ):    
	set service ID for the program - see filter help  
__name__ (string                             No default. ):    
	set service name for the program - see filter help  
__provider__ (string                         No default. ):    
	set service provider name for the program - see filter help  
__sdt_rate__ (unsigned int                   Default 0. ):    
	interval in ms between two DVB SDT tables. If 0, SDT is disabled  
__temi__ (string                             No default. ):    
	insert TEMI time codes in adaptation field - see filter help  
__temi_delay__ (unsigned int                 Default 1000. ):    
	set delay in ms between two TEMI url descriptors  
__temi_offset__ (unsigned int                Default 0. ):    
	set offset in ms  to add to TEMI timecodes  
__temi_ntp__ (boolean                        Default false. ):    
	insert NTP timestamp in TEMI timeline descriptor  
__log_freq__ (unsigned int                   Default 500. ):    
	delay between logs for realtime mux  
__latm__ (boolean                            Default false. ):    
	use LATM AAC encapsulation instead of regular ADTS  
__subs_sidx__ (int                           Default -1. ):    
	number of subsegments per sidx. negative value disables sidx  
  
