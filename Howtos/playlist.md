[**HOME**](Home) » [**HOWTOs**](howtos) » Playlist


# Overview

We discuss here how to use the [flist](flist) filter to deal with playlists in GPAC.  

The filter is designed to concatenate media streams coming from a sequence of sources into a continuous timeline.
It can operate in file list mode or as a processor for playlists files with extension `txt` or `m3u`.

In both modes, when switching sources, the filter will match streams (PIDs) based on their stream type values. If no PID exists, a new output PID is created. If the new source has less PIDs than the previous source, the extra PIDs are kept but marked as being in end of tream state.

The filter will move to the next item once all PIDs are done playing. It will then adjust the timeline of the following source by repositioning the new source smallest initial timestamp to the greatest time ( timestamp+duration) of the last source. 


# File list mode
 
```
gpac flist=srcs=file.mp4:floop=-1 vout
```
The above command will play  `file.mp4`, looping it forever. The source may have any number of streams

```
gpac flist=srcs=f1.mp4,f2.mp4 vout
```
The above command will play  `f1.mp4` then `f2.mp4`. 

```
gpac flist=srcs=images/*.png:fdur=1/25 vout
```
The above command will play all files with extension `png` in directory `images`, each image lasting for 40 milliseconds.

```
gpac flist=srcs=images/*.png:fdur=1:fsort=date -o slide.mp4
```
The above command will gather all files with extension `png` in directory `images` ordered by their file creation date, each image lasting for 1 second, and output as a PNG track in MP4 format.

# Playlist mode

## General usage
The playlist mode allows you to build complex source sequences. Think of it as piping the output of several sequential `gpac` executions into a consuming `gpac` instance.

 
```
//begin pl.m3u
s1.mp4
s2.mp4
s3.mp4
s4.mp4
//end playlist

gpac -i pl.m3u -o dash/live.mpd
```

The above command will play sources in sequence and feed them to the [dasher](dasher) for DASH/HLS generation.

If the sources are isobmff fragments, concatenation will be done automatically at the input side (in terms of internal filters logic, we issue a source switch event rather than loading a new source)

Each source specified is a regular GPAC source, and can be a local file, a remote http(s) resource, a broadcast session, a DASH session, a source generator filter, another `flist` instance, etc ...

The syntax is the same the one used by `gpac`.
```
//begin mixed.m3u
http://somehost/vod.mpd
localfile.mp4
//end playlist
```

Playlist can specify options applying to the source(s) listed in the next line.
- Options are listed on a single line starting with `#`.
- A line starting with `##` is ignored.
- Each line in the playlist not starting with `#` is a source entry for the playlist. 

```
//begin mixed.m3u
#repeat=1
file.aac
file.mp3
```
This will play twice `file.aac` then once `file.mp3`. 


## Multi-sources entries
A source entry may contain more than one source, for example if you want to open in parallel audio, video and subtitles:

```
//begin mixed.m3u
vid.mp4 && audio.mp4 && audio_fr.mp4 && subs.mp4
vid2.mp4 && audio2.mp4 && audio2_fr.mp4 && subs2.mp4
//end playlist
```

In this case, the filter will move to the next item in the playlist only once all PIDs from all sources are done playing.

A source entry may also contain filter directives, just like `gpac` command line. These can be used to apply processing only for the current sources, such as transcoding if you know the source is not in the right format:

```
//begin mixed.m3u
file.aac
file.mp3 @ enc:c=aac:b=64k
file2.aac
```
This will only activate the AAC encoder for the `file.mp3` source. When `file2.aac` is queued for playback, the transcoding chain used for `file.mp3` will be unloaded. 

The following describes a sequence of sources to be used as input to a DASH multi-period session:  
```
//begin mixed.m3u
#props=#Period=1
vid1.mp4

#props=#Period=2
vid2.mp4 && audio2.mp4:#Language=en && audio2_fr.mp4:#Language=fr

#props=#Period=1
vid3.mp4
//end playlist
```
This will result in a DASH MPD with three periods, the first (resp. third) period containing media from `vid1.mp4` (resp. `vid3.mp4`) and the second period containing media from `vid2.mp4`, `audio2.mp4` and `audio2_fr.mp4`.
 
Note that audio sources override their language definitions. We also use here the `props` option to signal the DASH period ID of each source globally, rather than copying it for each source. 

__Warning The set of separators is the default one of gpac, and cannot be modified__


The playlist mode can also be used to generate DASH/HLS segmentation cues, instructing the dasher to generate segments matching the boundaries of the source files. This can be useful when your encoder performs some optimized scene cut and generates segments with variable duration.
 
```

//begin playlist.m3u
v1.264 && a1.aac
v2.264 && a2.aac
v3.264 && a3.aac
//end playlist

gpac -i playlist.m3u:sigcues -o dash.mpd
```
The DASH session will in that case only have 3 segments containing v1/a1,  v2/a2 and v3/a3 (obviously, make sure vX and aX have the same duration ...).


## Live playlists
The playlist can be reloaded at run time, waiting for new sources to be pushed. You need to specify the [ka](flist#ka) option to keep the playlist alive. Until a `end` instruction is seen, the filter session will be kept alive even when no new source is available.

  
`gpac -i pl.m3u:ka -o dash/live.mpd`

Then after some time generate a new playlist:
```
//begin pl.m3u
s3.mp4
s4.mp4
s5.mp4
s6.mp4
//end playlist
```

The filter will look for its active source in the new playlist and load the following sources at the end of the current source. If no source is  found, it will restart from the beginning of the playlist.

Finaly use a terminating playlist:
```
//begin pl.m3u
s6.mp4
s7.mp4
s8.mp4
#end
//end playlist
```

You can use a playlist with only a single line containing the next file to play, but you must however ensure that you produce this playlist only once the incoming file is written to disk.

You can also instruct the filter to delete each source once processed, either for the entire playlist using [fdel](flist#fdel), or per source using `del` option:

```
//begin pl.m3u
#del
s1.mp4
#del
s2.mp4
s3.mp4
s4.mp4
//end playlist
```
In this example, only `s1.mp4` and `s2.mp4` will be deleted.


## Live splicing playlists

Comming soon :)

