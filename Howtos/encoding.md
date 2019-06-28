[**HOME**](Home) » [**Howtos**](howtos) » RAW Formats


# Overview

We discuss here how to use encoders in GPAC.  

GPAC filter graph resolution always targets the shortest possible path between two filters to link them. This implies that for a given source, encoders may or may not be triggered depending on the destination.  
For example, if the source is an AAC file and the destination is an ISOBMFF file, since ISOBMFF accepts AAC data inputs, no encoder will be used. But if the source is an AAC file and the destination is an MP3 file, the graph resolver will load a decoder and an MP3 encoder to move source data from AAC to MP3.


# RAW Video

## Encoding from a raw video file

```gpac -i source.yuv:size=1280x720 -o test.avc```

The above command will encode the `source.yuv`  YUV420 8-bits into AVC|H264 using default encoding parameters of the encoder used.

```gpac -i source.yuv:size=1280x720 enc:c=avc @ -o test.mp4```

The above command will encode the `source.yuv`  YUV420 8-bits into AVC|H264 using default encoding parameters of the encoder used and mux this into MP4. 


__Discussion__  
The link directive `@` is used here to prevent the raw YUV/RGB data PID to link against the `test.mp4` destination which would accept it. When a PID can directly connect to a filter without any adaptation chain, the graph resolver will not try to connect it to any other filters unless sourceIDs are explicitly set, as described in the [general documentation](filters_general#expliciting-links-between-filters-link). 

The `enc` filter is an internal reserved filter class used by GPAC to load an encoder satisfying the format given by `c=`. This means that if several encoders provide this format, the first one with the highest priority will be used.

You can directly call your prefered encoder rather than letting the link resolver pick it for you:

```gpac -i source.yuv:size=1280x720 ffenc:c=avc @ -o test.mp4```

This will explicetly load the FFMPEG encoder to do the job.

Note that for `ffenc`, since the filter provides all encoders supported by your FFMPEG build, you may have several choices within FFMPEG itself. To specify the true desired codec rather than the format, use the [-ffc](ffenc) option:

```
gpac -i source.yuv:size=1280x720 ffenc:ffc=libx264 @ -o test.mp4
gpac -i source.yuv:size=1280x720 ffenc:ffc=h264_videotoolbox @ -o test.mp4
```
 
## Transcoding from a non raw video file

```gpac -i source.mp4 enc:c=avc @ -o test.avc```

The above command will encode the video track in  `source.mp4`  into AVC|H264 using default encoding parameters of the encoder used and dump this as Annex B format (start codes).  

__Discussion__  
As explained previously, the link directive `@` ensures that we do the transcoding. If we ommit this directive and the `source.mp4` file has an AVC|H264 track in it, this track will simply be dumped to `test.avc`with no transcoding used. However, if we omit this and the file has video track __NOT__ in AVC|H264 format, the video will be transcoded.

## Setting encoder parameters

Currently, all encoders audio and video in GPAC are using FFMPEG. We therefore only illustrate encoder parameters with the [ffenc](ffenc) filter.

```gpac -i source.mp4 ffenc:c=avc:fintra=2 @ -o test.avc```

The above command will encode the video track in  `source.mp4`  into AVC|H264 and enforce intra frames every 2 seconds. This doesn't prevent the encoder to produce intra frames within this period (eg scene cut), but ensures you always have IDRs at the right period. This is obviously designed for HTTP Adaptive Streaming.


```gpac -i source.mp4 ffenc:c=avc::x264-params=no-mbtree:sync-lookahead=0::profile=baseline @ -o test.avc```

The above command will encode the video track in  `source.mp4`  into AVC|H264 and pass two options to ffmpeg encoder:
-  `x264-params`, with value `no-mbtree:sync-lookahead=0`
-  `profile`, with value `baseline`

__Discussion__  
Note the usage of double colon in the command line. As explained [here](filters_general#specifying-encoders-and-decoders), this prevents the filter resolver to interpret arguments of `x264-params` as arguments of the ffenc filter; this is needed here since both gpac and libx264 use `:`seperated list of `key=value` pairs. Another possibility would be to change the set of separators used by GPAC using [-seps](gpac_general#seps). 
