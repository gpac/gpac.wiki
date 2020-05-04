[**HOME**](Home) » [**HOWTOs**](howtos) » Playback



GPAC can playback content in two main ways:
- through a dedicated [player](MP4Client-Intro), providing a hardcoded media pipeline for decoding and rendering interactive content.
- through filter chains

The client being a simple wrapper around a filter session, most of the operations done by the client can be integrated in a filter chain thanks to the [Compositor](compositor) filter.

This section of the wiki discusses various use cases for content playback with GPAC.

