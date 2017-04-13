# v0.7.0

## Overview of the community activity:
 - ~XXXXXXXX commits since 0.6.0.
 - Launched new projects such as [Signals](https://github.com/gpac/Signals).
 - New test public infrastructure.

## General:
 - Fuzzing option while executing tests.
 - Security (https://github.com/gpac/gpac/commit/18e8ce2a19205b248c4d81572f2a0e0de947687c)
 - Colorized log.
 - Fix pkg-config Private.libs.
 - Changed default audio volume to 100% instead of 75%.
 - Expose more experimental options thru the [documentation](https://github.com/gpac/gpac/blob/master/doc/configuration.html).
 - Improvements on AVI dump.
 - SAT>IP modified RTSP client.
 - Simple MPEG-TS over UDP streamer (doesn't remux).

## Adaptive streaming:
 - HLS and DASH playback minor fixes.
 - APIs: gf_mpd_() functions.
 - Improved alternate groups.
 - Branch: Support for more PIFF PSEC and Smooth Streaming file format.
 - More Smooth Streaming muxing boxes.
 - The counter source from the DASH sequences added to the public content.
 - DASH client: pluggable algorithms + improvements with scalable contents.
 - Cleanup of DASH client logs.

## VR and 360:
 - More HEVC tiling => Added SRD+360 support for tiled HEVC streams?

## Codecs and File Formats
 - L-HEVC + File Format.
 - MPEG IFF (image File Format).
 - Range extension support for AVC and HEVC.
 - SHVC: SHM6 compatibility.
 - HW acceleration for 422 and 444 conversions.

Mobile:
 - Apple VideoToolBox decoding support for OSX and iOS.
 - Android decoding hardware acceleration for H264 and H265.
 - Android build is based on Android Studio.
 - Android: new File Manager.

## Subtitles:
 - Import of TTML via NHML according to MPEG-4 part 30 improved.