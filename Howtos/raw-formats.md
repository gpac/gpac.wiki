[**HOME**](Home) » [**Howtos**](howtos) » RAW Formats


# Overview

We discuss here how to work with RAW, uncompressed audio and video data in GPAC.  


# RAW Video

## Extracting raw video from a file

```gpac -i source.mp4 -o test.yuv```

The above command will dump the video content from `source.mp4` into a YUV420 8-bits `test.yuv`.
__Discussion__  
In GPAC, file extension are used to infer the type of data being produced. Note that unless data probing is disabled, this is not the case for input files. 
For most supported media types, this association is given by the [writegen](writegen) filter, in charge of forwarding media streams of type `audio`, `video`, ... into data streams of type `file`. For more information on codec <-> file extension associations, check the writegen filter capabilities using `gpac -hh writegen`.

For raw formats, the writegen filter performs a pid capability negotiation to enforce a pixel format (or an audio format) to match the type indicated by the file extension. 
- The association between pixel format and file extension is [given here](filters_properties#pixel-formats).    
- The association between audio format and file extension is [given here](filters_properties#audio-formats).    


You can enforce the format even when using a different extension. 

```gpac -i source.mp4 -o test.foo:ext=yuv```


You are obviously not limited to physical file ouput, this works as well with pipes and sockets:

```
gpac -i source.mp4 -o pipe://mypipe:ext=yuv
gpac -i source.mp4 -o tcp://127.0.0.1:1234:ext=yuv
gpac -i source.mp4 -o udp://127.0.0.1:1234:ext=yuv
```

Note that in case of pipes or socket, the `ext` option shall be set to the desired format to solve the chain. See [pipes](pipes) and [sockets](sockets).
 
