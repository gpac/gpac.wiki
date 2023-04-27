<!-- automatically generated - do not edit, patch gpac/applications/gpac/gpac.c -->

# GHI demultiplexer  
  
Register name used to load filter: __ghidmx__  
This filter may be automatically loaded during graph resolution.  
  
This filter handles pre-indexed content for just-in-time processing of HAS manifest, init segment and segments  
  
# Generating indexes  
  
Indexes are constructed using the dasher filter and a given segment duration.  
Example
```
gpac -i SRC [... -i SRCn] -o index.ghi:segdur=2
```  
This constructs a binary index for the DASH session.  
Example
```
gpac -i SRC -o index.ghix:segdur=2
```  
This constructs an XML index for the DASH session.  
  
__Warning: XML indexes should only be used for debug purposes as they can take a significant amount of time to be parsed.__  
  
# Using indexes  
  
To generate manifest(s) and init segment(s) from the index, use:  
Example
```
gpac -i index.ghi:genman -o dash/vod.mpd
```  
  
To generate the 10th segment of representation with ID `FOO`, use:  
Example
```
gpac -i index.ghi:rep=FOO:sn=10 -o dash/vod.mpd
```  
_Note: The manifest file(s) and init segment(s) are not written when generating a segment. The manifest target (mpd or m3u8) is only used to setup the filter chain and target output path._  
  
The filter outputs are PIDs using framed packets marked with segment boundaries and can be chained to other filters before entering the dasher (e.g. for encryption, transcode...).  
  
If representation IDs are not assigned during index creation, they default to the 1-based index of the source. You can check them using:  
EX: gpac -i src.ghi:genman inspect:full  
  
# Muxed Representations  
  
The filter can be used to generate muxed representations, either at manifest generation time or when generating a segment.  
To generate a manifest muxing representations `A` with representations `V1` and `V2` use:  
Example
```
gpac -i index.ghi:genman:mux=A-V1-V2 -o dash/vod.mpd
```  
  
To generate a manifest muxing representations `A` and `T` with representations `V1` and `V2` use:  
Example
```
gpac -i index.ghi:genman:mux=A-V1-V2,T-V1-V2 -o dash/vod.mpd
```  
  
To generate the 5th segment containing representations `A` and `V2` use:  
Example
```
gpac -i index.ghi:rep=V2:sn=5:mux=A-V2 -o dash/vod.mpd
```  
  
The filter does not store any state, it is the user responsability to use consistent informations across calls:  
- do not change segment templates  
- do not change muxed representations to configurations not advertised in the generated manifests  
  
# Recommandations  
  
Indexing currently supports as sources fragmented and non-fragmented MP4 inputs.  
It is recommended to use fragmented MP4 as input format since this greatly reduces file loading times.  
If non-fragmented MP4 are used, it is recommended to use single-track files to decrease the movie box size and speedup parsing.  
  

# Options    
  
<a id="genman">__genman__</a> (bool, default: _false_): manifest generation mode  
<a id="force">__force__</a> (bool, default: _false_): force loading sources in manifest generation  
<a id="rep">__rep__</a> (str): representation to generate  
<a id="sn">__sn__</a> (uint):  segment number to generate  
<a id="mux">__mux__</a> (strl): representation to mux - cf filter help  
  
