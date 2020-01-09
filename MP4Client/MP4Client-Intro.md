[**HOME**](Home) » MP4Client Introduction


GPAC provides a highly configurable multimedia player called MP4Client or Osmo4 (name unification is pending ...).

This player is much more than a traditional audiovisual player because, in addition to its capabilities to play most video or audio formats and its support for most of the existing delivery protocols, it focuses on graphics, animations and interactivity technologies.

The player can playback audiovisual content mixed with 2D or 3D content in the following formats: MPEG-4 BIFS and LASeR, W3C SVG, W3D VRML and X3D. The player also supports 360 video (EQR projection only for now), and QTVR images (Cube Maps).

The core of the player uses:
- all input, demuxing and decoding filters defined in GPAC
- the [Compositor](compositor) filter for media composition and interactivity, acting as a video sink
- the [aout](aout) filter for audio output

The GPAC player is supported on all GPAC supported plateforms (Windows, Linux OSX, iOS and Android), and can easily be ported on any platforms providing GCC toolchain and SDL (1.2 or 2.0).
