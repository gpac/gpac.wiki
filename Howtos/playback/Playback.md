[**HOME**](Home) » [**HOWTOs**](howtos) » Playback



# Introduction
GPAC can playback content in two main ways:
- through a dedicated [player](MP4Client-Intro), providing a hardcoded media pipeline for decoding and rendering interactive content.
- through filter chains

This section of the wiki discusses various use cases for content playback with GPAC.

# Media player
The [GPAC player](MP4Client-Intro) being a simple wrapper around a filter session using the  [Compositor](compositor) filter as a sink, most of the operations done by the client can also be integrated in a filter chain.
 
The player can also be invoked using [gpac](gpac_general) application:

```gpac compositor:player=gui```

This is also provided as the default [alias](gpac_general#using-aliases) `-gui`:

```
#help on GUI options
gpac -gui -h

#launching the GUI
gpac -gui

#launching the GUI with a target URL
gpac -gui source_url
```

The main difference with launching the media player is that the above command line uses a single process with no extra thread to run the entire session, instead of two extra threads used by default by the player.

The default [alias](gpac_general#using-aliases) `-mp4c`  is equivalent to MP4Client with no GUI and a single thread:
```
#Playing the target URL through the compositor:
gpac -mp4c source_url
```
