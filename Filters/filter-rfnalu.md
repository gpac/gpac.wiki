[**HOME**](Home) » [**Filters**](Filters) » AVC/HEVC reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfnalu  
  
Description: AVC/HEVC reframer  
  
This filter parses AVC|H264 and HEVC files/data and outputs corresponding video PID and frames.  
This demuxer only produces ISOBMFF-compatible output: start codes are removed, NALU length field added and avcC/hvcC config created.  
_Note: The demux uses negative CTS offsets: CTS is corrrect, but some frames may have DTS > CTS._  
  

# Options    
  
__fps__ (fraction, default: _25000/1000_): import frame rate  
__autofps__ (boolean, default: _true_):  detect FPS from bitstream, fallback to fps option if not possible  
__index_dur__ (number, default: _1.0_):  indexing window length. If 0, bitstream is not probed for duration  
__explicit__ (boolean, default: _false_): use explicit layered (SVC/LHVC) import  
__strict_poc__ (boolean, default: _false_): delay frame output of an entire GOP to ensure CTS info is correct when POC suddenly changes  
__nosei__ (boolean, default: _false_):   remove all sei messages  
__nosvc__ (boolean, default: _false_):   remove all SVC/MVC/LHVC data  
__novpsext__ (boolean, default: _false_): remove all VPS extensions  
__importer__ (boolean, default: _false_): compatibility with old importer, displays import results  
__nal_length__ (unsigned int, default: _4_): set number of bytes used to code length field: 1, 2 or 4  
__subsamples__ (boolean, default: _false_): import subsamples information  
__deps__ (boolean, default: _false_):    import samples dependencies information  
__seirw__ (boolean, default: _true_):    rewrite AVC sei messages for ISOBMFF constraints  
__audelim__ (boolean, default: _false_): keep Access Unit delimiter in payload  
  
