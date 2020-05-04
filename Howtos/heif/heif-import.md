[**HOME**](Home) » [**HOWTOs**](howtos) » HEIF Image Extraction


# Overview

We discuss here how to import items to create HEIF file collections. For track import, use the regular tools from GPAC.


# Importing images

You can use MP4Box to manually import each item, see [MP4Box -h meta](mp4box-meta-opts): 

To import a single frame `src.hvc` source:
```
MP4Box -add-image src.hvc:primary -new image.heic
```

To import a frame at a given time from a source video:
```
MP4Box -add-image src.hvc:primary:time=11.5 -new image.heic
```

To import all key frames from a source video:
```
MP4Box -add-image src.hvc:primary:time=-1 -new image.heic
```

# Advanced importing
MP4Box can be used together with filters in gpac, as discussed [here](mp4box-filters). This section illustrates how this feature can be used in various use cases.

## Importing a subset of frames

The following example import frames 1, 12 and 15 from a source sequence using the reframer filter:
```
MP4Box -add-image src.hvc:primary@@reframer:frames=1,12,15 -new image.heic
```

## Importing and transcoding
  
The following example imports a JPG image and transcodes it to HEVC at 5 mbps:
```
MP4Box -add-image src.jpg:primary@@enc:c=avc:b=5m -new image.heic
```

