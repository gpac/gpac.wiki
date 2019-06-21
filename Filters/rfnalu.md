[**HOME**](Home) » [**Filters**](Filters) » AVC/HEVC reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# AVC/HEVC reframer  
  
Registry name used to load filter: __rfnalu__  
  
This filter parses AVC|H264 and HEVC files/data and outputs corresponding video PID and frames.  
This demuxer only produces ISOBMFF-compatible output: start codes are removed, NALU length field added and avcC/hvcC config created.  
_Note: The demux uses negative CTS offsets: CTS is corrrect, but some frames may have DTS > CTS._  
  

# Options    
  
<a id="fps">__fps__</a> (fraction, default: _25000/1000_): import frame rate  
<a id="autofps">__autofps__</a> (boolean, default: _true_): detect FPS from bitstream, fallback to [fps](#fps) option if not possible  
<a id="index">__index__</a> (number, default: _-1.0_): indexing window length. If 0, bitstream is not probed for duration. A negative value skips the indexing if the source file is larger than 100M (slows down importers) unless a play with start range > 0 is issued, otherwise uses the positive value  
<a id="explicit">__explicit__</a> (boolean, default: _false_): use explicit layered (SVC/LHVC) import  
<a id="strict_poc">__strict_poc__</a> (boolean, default: _false_): delay frame output of an entire GOP to ensure CTS info is correct when POC suddenly changes  
<a id="nosei">__nosei__</a> (boolean, default: _false_): remove all sei messages  
<a id="nosvc">__nosvc__</a> (boolean, default: _false_): remove all SVC/MVC/LHVC data  
<a id="novpsext">__novpsext__</a> (boolean, default: _false_): remove all VPS extensions  
<a id="importer">__importer__</a> (boolean, default: _false_): compatibility with old importer, displays import results  
<a id="nal_length">__nal_length__</a> (unsigned int, default: _4_): set number of bytes used to code length field: 1, 2 or 4  
<a id="subsamples">__subsamples__</a> (boolean, default: _false_): import subsamples information  
<a id="deps">__deps__</a> (boolean, default: _false_): import samples dependencies information  
<a id="seirw">__seirw__</a> (boolean, default: _true_): rewrite AVC sei messages for ISOBMFF constraints  
<a id="audelim">__audelim__</a> (boolean, default: _false_): keep Access Unit delimiter in payload  
  
