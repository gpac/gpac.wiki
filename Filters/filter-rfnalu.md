[**HOME**](Home) » [**Filters**](Filters) » AVC/HEVC reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfnalu  
  
Description: AVC/HEVC reframer  
  
This filter parses AVC|H264 and HEVC files/data and outputs corresponding video PID and frames.  
This demuxer only produces ISOBMFF-compatible output: start codes are removed, NALU length field added and avcC/hvcC config created.  
_Note: The demux uses negative CTS offsets: CTS is corrrect, but some frames may have DTS > CTS._  
  

# Options    
  
__fps__ (fraction):                         import frame rate. Default 25000/1000.  
__autofps__ (boolean):                      detect FPS from bitstream, fallback to fps option if not possible. Default true.  
__index_dur__ (number):                     indexing window length. If 0, bitstream is not probed for duration. Default 1.0.  
__explicit__ (boolean):                     use explicit layered (SVC/LHVC) import. Default false.  
__strict_poc__ (boolean):                   delay frame output of an entire GOP to ensure CTS info is correct when POC suddenly changes. Default false.  
__nosei__ (boolean):                        remove all sei messages. Default false.  
__nosvc__ (boolean):                        remove all SVC/MVC/LHVC data. Default false.  
__novpsext__ (boolean):                     remove all VPS extensions. Default false.  
__importer__ (boolean):                     compatibility with old importer, displays import results. Default false.  
__nal_length__ (unsigned int):              set number of bytes used to code length field: 1, 2 or 4. Default 4.  
__subsamples__ (boolean):                   import subsamples information. Default false.  
__deps__ (boolean):                         import samples dependencies information. Default false.  
__seirw__ (boolean):                        rewrite AVC sei messages for ISOBMFF constraints. Default true.  
__audelim__ (boolean):                      keep Access Unit delimiter in payload. Default false.  
__analyze__ (boolean):                      skip reformat of decoder config and SEI and dispatch all NAL in input order - shall only be used with inspect filter analyze mode!. Default false.  
  
