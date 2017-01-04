# v0.7.0

## Roadmap

## Overview of the community activity:
 - ~XXXXXXXX commits since 0.6.0.
 - Launched new projects such as [Signals](https://github.com/gpac/Signals).
 - New test public infrastructure.
 - Fuzzing option while executing tests.
 - Security (https://github.com/gpac/gpac/commit/18e8ce2a19205b248c4d81572f2a0e0de947687c)
 - Colorized log.
 - Fix pkg-config Private.libs.
 - Changed default audio volume to 100% instead of 75%.
 - Expose more experimental options thru the [documentation](https://github.com/gpac/gpac/blob/master/doc/configuration.html).
 - Improvements on AVI dump.
 - HLS and DASH playback minor fixes.
 - More HEVC tiling => Added SRD+360 support for tiled HEVC streams?
 - L-HEVC + FF.
 - MPEG IFF (image File Format).
 - Range extension support for AVC and HEVC.
 - APIs: gf_mpd_() ...
 - Improved alternate groups.
 - Branch: Support for more PIFF and Smooth Streaming file format.
 - Branch: add encryption hardware acceleration.
 - SHVC: SHM6 compatibility.
 - HW acceleration for 422 and 444 conversions.
 - Apple VideoToolBox decoding support for OSX and iOS.
 - Android decoding hardware acceleration for H264 and H265
 - Android build is based on Android Studio
 - Android: new File Manager.
 - SAT>IP modified RTSP client.
 - Simple MPEG-TS over UDP streamer (doesn't remux).
 - More Smooth Streaming muxing boxes
 - The counter source from the DASH sequences added to the public content.
 - Import of TTML via NHML according to MPEG-4 part 30 improved.
 - DASH client more algos??
 - Cleanup of DASH client logs.

Roadmap:
 - improve build and provide MP4Box static builds #629 #242 #308

### Improve usability

 - more doxygen
 - fix pkg-config
 - auto bump on abi/api breakage
 - do not require external defines on the command-line when building: it prevents .h inclusion in external projects
 - see https://github.com/gpac/gpac/issues?q=is%3Aopen+is%3Aissue+label%3Abuild