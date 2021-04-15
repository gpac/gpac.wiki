[**HOME**](Home) » [**Filters**](Filters) » FFMPEG muxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# FFMPEG muxer  
  
Register name used to load filter: __ffmx__  
This filter may be automatically loaded during graph resolution.  
  
Mulitiplexes files and open output protocols using FFMPEG.  
See FFMPEG documentation (https://ffmpeg.org/documentation.html) for more details.  
To list all supported muxers for your GPAC build, use `gpac -h ffmx:*`.This will list both supported output formats and protocols.  
Output protocols are listed with `Description: Output protocol`, and the subclass name identitfes the protocol scheme.  
For example, if `ffmx:rtmp` is listed as output protocol, this means `rtmp://` destination URLs are supported.  
  
Some URL formats may not be sufficient to derive the multiplexing format, you must then use [ffmt](#ffmt) to specify the desired format.  
  
Unlike other multiplexing filters in GPAC, this filter is a sink filter and does not produce any PID to be redirected in the graph.  
The filter can however use template names for its output, using the first input PID to resolve the final name.  
The filter watches the property `FileNumber` on incoming packets to create new files.  
  
  

# Options    
  
<a id="dst">__dst__</a> (cstr): location of destination file or remote URL  
<a id="start">__start__</a> (dbl, default: _0.0_): set playback start offset. Negative value means percent of media duration with -1 equal to duration  
<a id="speed">__speed__</a> (dbl, default: _1.0_): set playback speed. If speed is negative and start is 0, start is set to -1  
<a id="interleave">__interleave__</a> (bool, default: _true_): write frame in interleave mode  
<a id="nodisc">__nodisc__</a> (bool, default: _false_): ignore stream configuration changes while muxing, may result in broken streams  
<a id="mime">__mime__</a> (cstr): set mime type for graph resolution  
<a id="ffiles">__ffiles__</a> (bool, default: _false_): force complete files to be created for each segment in DASH modes  
<a id="ffmt">__ffmt__</a> (str): force ffmpeg output format for the given URL  
<a id="block_size">__block_size__</a> (uint, default: _4096_): block size used to read file when using avio context  
<a id="*">__*__</a> (str):     any possible options defined for AVFormatContext and sub-classes. See `gpac -hx ffmx` and `gpac -hx ffmx:*`  
  
