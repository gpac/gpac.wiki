# v0.7.0

## Overview of the community activity:
 - ~1500 commits since 0.6.1.
 - Launched a few side projects - cf https://github.com/gpac/.
 - New test public infrastructure.

## General:
 - Security fixes through [fuzzing](https://github.com/gpac/gpac/commit/18e8ce2a19205b248c4d81572f2a0e0de947687c), always ongoing
 - Colorized log.
 - Fix pkg-config Private.libs.
 - Changed default audio volume to 100% instead of 75%.
 - Expose more experimental options through the [documentation](https://raw.githubusercontent.com/gpac/gpac/master/doc/configuration.html).
 - Improved GLES renderer on mobile platforms 
 - YUV422 and YUV444 8 and 10 bit support in GLES renderer 
 - Improvements on AVI dump.
 - SAT>IP modified RTSP client.

## Codecs and File Formats 
 - Added L-HEVC + File Format support.
 - Added MPEG IFF (image File Format) support.
 - Range extension support for AVC and HEVC.
 - SHVC and MV-HEVC: moved to final spec version (SHM6+).

## Adaptive streaming:
 - HLS and DASH playback minor fixes.
 - APIs: gf_mpd_() functions and new segmenter API.
 - Improved alternate groups.
 - More support for PIFF PSEC and Smooth Streaming ( file format & playback).
 - DASH client: pluggable algorithms + improvements with scalable contents.
 - The counter source from the DASH sequences added to the public content.
 - Cleanup of DASH client logs.

## VR and 360:
 - Added support for DASH SRD in 360 for independent videos videos (NxM partial spheres)
 - Added support for DASH SRD in 360 for HEV Ctiled videos (NxM tiles on one sphere)

## Mobile:
 - Apple VideoToolBox hardware decoding support for OSX and iOS for AVC.
 - Android hardware decoding hardware acceleration for H264 (HEVC on its way).
 - Android build is based on Android Studio.
 - Android: new File Manager.

## Subtitles:
 - Import of TTML via NHML according to MPEG-4 part 30 improved.