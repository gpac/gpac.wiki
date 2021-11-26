[**HOME**](Home) » [**Filters**](Filters) » AVC/HEVC reframer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# AVC/HEVC reframer  
  
Register name used to load filter: __rfnalu__  
This filter may be automatically loaded during graph resolution.  
  
This filter parses AVC|H264 and HEVC files/data and outputs corresponding video PID and frames.  
This demuxer only produces ISOBMFF-compatible output: start codes are removed, NALU length field added and avcC/hvcC config created.  
_Note: The demux uses negative CTS offsets: CTS is corrrect, but some frames may have DTS greater than CTS._  
  

# Options    
  
<a id="fps">__fps__</a> (frac, default: _0/1000_): import frame rate (0 default to FPS from bitstream or 25 Hz)  
<a id="index">__index__</a> (dbl, default: _-1.0_): indexing window length. If 0, bitstream is not probed for duration. A negative value skips the indexing if the source file is larger than 100M (slows down importers) unless a play with start range > 0 is issued, otherwise uses the positive value  
<a id="explicit">__explicit__</a> (bool, default: _false_): use explicit layered (SVC/LHVC) import  
<a id="strict_poc">__strict_poc__</a> (enum, default: _off_): delay frame output of an entire GOP to ensure CTS info is correct when POC suddenly changes  
* off: disable GOP buffering  
* on: enable GOP buffering, assuming no error in POC  
* error: enable GOP buffering and try to detect lost frames  
  
<a id="nosei">__nosei__</a> (bool, default: _false_): remove all sei messages  
<a id="nosvc">__nosvc__</a> (bool, default: _false_): remove all SVC/MVC/LHVC data  
<a id="novpsext">__novpsext__</a> (bool, default: _false_): remove all VPS extensions  
<a id="importer">__importer__</a> (bool, default: _false_): compatibility with old importer, displays import results  
<a id="nal_length">__nal_length__</a> (uint, default: _4_): set number of bytes used to code length field: 1, 2 or 4  
<a id="subsamples">__subsamples__</a> (bool, default: _false_): import subsamples information  
<a id="deps">__deps__</a> (bool, default: _false_): import samples dependencies information  
<a id="seirw">__seirw__</a> (bool, default: _true_): rewrite AVC sei messages for ISOBMFF constraints  
<a id="audelim">__audelim__</a> (bool, default: _false_): keep Access Unit delimiter in payload  
<a id="notime">__notime__</a> (bool, default: _false_): ignore input timestamps, rebuild from 0  
<a id="bsdbg">__bsdbg__</a> (enum, default: _off_): debug NAL parsing in parser@debug logs  
* off: not enabled  
* on: enabled  
* full: enable with number of bits dumped  
  
  
