[**HOME**](Home) » [**Filters**](Filters) » AVC/HEVC reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# rfnalu  
  
Description: AVC/HEVC reframer  
  
This filter parses AVC|H264 and HEVC files/data and outputs corresponding video PID and frames.  
This demuxer only produces ISOBMFF-compatible output: start codes are removed, NALU length field added and avcC/hvcC config created.  
_Note: The demux uses negative CTS offsets: CTS is corrrect, but some frames may have DTS > CTS._  
  

# Options    
  
__fps__ (fraction                           , default 25000/1000): import frame rate  
__autofps__ (boolean                        , default true): detect FPS from bitstream, fallback to fps option if not possible  
__index_dur__ (number                       , default 1.0): indexing window length. If 0, bitstream is not probed for duration  
__explicit__ (boolean                       , default false): use explicit layered (SVC/LHVC) import  
__strict_poc__ (boolean                     , default false): delay frame output of an entire GOP to ensure CTS info is correct when POC suddenly changes  
__nosei__ (boolean                          , default false): remove all sei messages  
__nosvc__ (boolean                          , default false): remove all SVC/MVC/LHVC data  
__novpsext__ (boolean                       , default false): remove all VPS extensions  
__importer__ (boolean                       , default false): compatibility with old importer, displays import results  
__nal_length__ (unsigned int                , default 4): set number of bytes used to code length field: 1, 2 or 4  
__subsamples__ (boolean                     , default false): import subsamples information  
__deps__ (boolean                           , default false): import samples dependencies information  
__seirw__ (boolean                          , default true): rewrite AVC sei messages for ISOBMFF constraints  
__audelim__ (boolean                        , default false): keep Access Unit delimiter in payload  
__analyze__ (boolean                        , default false): skip reformat of decoder config and SEI and dispatch all NAL in input order - shall only be used with inspect filter analyze mode!  
  
