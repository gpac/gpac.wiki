[**HOME**](Home) » [**Filters**](Filters) » MPEG-2 Transport Stream muxer
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# mxts  
  
Description: MPEG-2 Transport Stream muxer  
  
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
  
  
Options (expert):  
__breq__ (unsigned int):                    buffer requirements in ms for input pids. Default 100.  
__pmt_id__ (unsigned int):                  define the ID of the first PMT to use in the mux. Default 100.  
__rate__ (unsigned int):                    target rate in bps of the multiplex. If not set, variable rate is used. Default 0.  
__pmt_rate__ (unsigned int):                interval between PMT in ms. Default 200.  
__pat_rate__ (unsigned int):                interval between PAT in ms. Default 200.  
__pcr_offset__ (unsigned int):              offset all timestamps from PCR by V, in 90kHz. Default value is computed based on input media. Default -1.  
__mpeg4__ (unsigned int):                   force usage of MPEG-4 signaling (IOD and SL Config).  
- none: disables 4on2  
- full: sends AUs as SL packets over section for OD, section/pes for scene (cf bifs_pes)  
- scene: sends only scene streams as 4on2 but uses regular PES without SL for audio and video. Default none. Enum: none|full|scene  
__pmt_version__ (unsigned int):             set version number of the PMT. Default 200.  
__disc__ (boolean):                         set the discontinuity marker for the first packet of each stream. Default false.  
__repeat_rate__ (unsigned int):             interval in ms between two carousel send for MPEG-4 systems. Is overriden by carousel duration PID property if defined. Default 0.  
__repeat_img__ (unsigned int):              interval in ms between resending (as PES) of single-image streams. If 0, image data is sent once only. Default 0.  
__max_pcr__ (unsigned int):                 set max interval in ms between 2 PCR. Default 100.  
__nb_pack__ (unsigned int):                 pack N TS packets in output packets. Default 4.  
__pes_pack__ (unsigned int):                set AU to PES packing mode.  
- audio: will pack only multiple audio AUs in a PES  
- none: make exactly one AU per PES  
- all will pack multiple AUs per PES for all streams. Default audio. Enum: audio|none|all  
__rt__ (boolean):                           use real-time output. Default false.  
__bifs_pes__ (unsigned int):                select BIFS streams packetization (PES vs sections)  
- on: uses BIFS PES  
- off: uses BIFS sections  
- copy: uses BIFS PES but removes timestamps in BIFS SL and only carries PES timestamps. Default off. Enum: off|on|copy  
__flush_rap__ (boolean):                    force flushing mux program when RAP is found on video, and injects PAT and PMT before the next video PES begin. Default false.  
__pcr_only__ (boolean):                     enable PCR-only TS packets. Default false.  
__pcr_init__ (long int):                    set initial PCR value for the programs. Negative value implies random value is picked. Default -1.  
__sid__ (unsigned int):                     set service ID for the program - see filter help. Default 0.  
__name__ (string):                          set service name for the program - see filter help. No default.  
__provider__ (string):                      set service provider name for the program - see filter help. No default.  
__sdt_rate__ (unsigned int):                interval in ms between two DVB SDT tables. If 0, SDT is disabled. Default 0.  
__temi__ (string):                          insert TEMI time codes in adaptation field - see filter help. No default.  
__temi_delay__ (unsigned int):              set delay in ms between two TEMI url descriptors. Default 1000.  
__temi_offset__ (unsigned int):             set offset in ms  to add to TEMI timecodes. Default 0.  
__temi_ntp__ (boolean):                     insert NTP timestamp in TEMI timeline descriptor. Default false.  
__log_freq__ (unsigned int):                delay between logs for realtime mux. Default 500.  
__latm__ (boolean):                         use LATM AAC encapsulation instead of regular ADTS. Default false.  
__subs_sidx__ (int):                        number of subsegments per sidx. negative value disables sidx. Default -1.  
  
