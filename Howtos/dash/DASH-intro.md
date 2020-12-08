[**HOME**](Home) » [**HOWTOs**](howtos) » [**DASH & HLS**](DASH-intro)

## Foreword

GPAC has extended support for MPEG-DASH and HLS content generation and playback. 

For more information on content generation:
- read MP4Box [DASH options](mp4box-dash-opts)
- read the [dasher](dasher) filter help
- check the dash and HLS scripts in the GPAC [test suite](https://github.com/gpac/testsuite/tree/filters/scripts)

For more information on content playback, read the  [dashin](dashin) filter help, used whenever a DASH or HLS session is read.


## Content Generation
If you generate your content with an third-party application such as ffmpeg, make sure all your video qualities use closed GOP and have the same positions for their IDR frames.
When using GPAC, this is usually ensure by using the `fintra` option.

GPAC can be used to generate both static and live DASH/HLS content. For live cases, GPAC can expose the created files:
- directly through disk
- through its own HTTP server
- by pushing them to a remote HTTP server

We recommend reading the [HTTP server](httpout) filter help, and looking at the [DASH](dash_low_latency) and [HLS](llhls) low latency HowTos.


