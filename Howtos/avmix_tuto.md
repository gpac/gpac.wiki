[**HOME**](Home) » [**HOWTOs**](howtos) »  **AVMix** » AVMix Filter



# Overview

We discuss here how to use the AVMix filter filter to do offline or live video editing.
This filter is a [JS filter](jsf) and can be modified fairly simply.
The [AVMix scripts](https://github.com/gpac/testsuite/tree/master/media/avmix) in the gpac test suite are also a good source of examples.

Before reading any further, read the filter [documentation](avmix) !

The filter is playlist based, using a JSON format. We assume the name of your playlist is `avmix.json`, which is the default name for the filter.


The filter outputs raw (uncompressed) audio and video, which can be later used in a filter chain. 

To play the result:
```
#audio only
gpac avmix aout
#video only
gpac avmix vout
#audio-video
gpac -play avmix
gpac avmix aout vout
```

To encode the result:

`gpac avmix @ enc:c=avc:b=1m @1 enc:c=aac:b=128k @ @1 record.mp4`

By default, the filter will run in live mode, and will never stop. You can run in offline using [live=0](avmix#live) option, or using a `config` object in the playlist:
```
{"type": "config", "live": false}
```


# General concepts
## Declaring media

To declare media for the mixer, you need to use a sequence object along with your media source. Typically:
```
[
{"seq":
 [
  { "src": [{"in": "media.mp4"}]}
 ]
}
]
```

Your media can be any URL supported by GPAC, not simply local files.

The default behavior is to play once the media, from its beginning to its end.  To play a given time range:

```
[
{ "id": "seq1", "seq":
 [
  { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5}
 ]
}
]
```

_Note: Media cannot play in loop, only sequences can._

This basic playlist can now be played, it will result in a possible resizing of the video and/or resampling of the audio.

In case your media comes from several sources (e.g., video in one file, audio in the other), you will have to specify as many inputs as needed:

```
[
{ "id": "seq1", "seq":
 [
  { "src": [
	{"in": "media_video.mp4"}
	{"in": "media_audio.mp3"}
  ], "start": 1, "stop": 5}
 ]
}
]
```

The formats and protocols used by the different inputs do not have to be the same.
The synchronization is done by assuming that the first media frame received corresponds to the desired start time, this might be further improved in the future.

## Declaring a scene

In the previous example, a default scene was created when loading the playlist. We will now create our own scene to draw the video in a rounded rectangle, over a blue background:


```
[
{ "id": "seq1", "seq":
 [
  { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5}
 ]
},
{"id": "scene0", "js": "clear", "color": "cyan"}, 
{"id": "scene1", "sources": ["seq1"], "x": 20, "y": 20, "width": 60, "height": 60, "rx":10, "ry":-1} 
]
```

The dimensions are given in percent of the output size. 
_Note A sequence not attached with a scene will not be visible nor played, even if active._

Now let's add :
- a logo
- a bottom rectangle with a gradient
- some text

```
[
{ "id": "seq1", "seq":
 [
  { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5}
 ]
},
{"js": "clear", "color": "cyan"}, 
{"sources": ["seq1"], "x": 20, "y": 20, "width": 60, "height": 60, "rx":10, "ry":-1},
{"x": 75, "y": 15, "width": 10, "height": "width", "img":"logo.png", "alpha":0.5},
{"x": 0, "y": 90, "width": 100, "height": 10, "fill":"linear", "grad_p": [0, 0.5, 1], "grad_c": ["none", "white", "red"]},
{"x": 0, "y": 90, "width": 100, "height": 10, "text": ["Super Text"], "size": 50, "align": "center", "fill": "black"}
]
```

For more information on the default `shape` scene and its multiple capabilities, see [gpac -h avmix:shape](avmix#scene-shape).
 

## Animating a scene

Scenes can be animated through timer objects providing value interpolation instructions. A timer provides:
- a start time, stop time and a loop count
- a duration for the interpolation period
- a set of animation values and their targets

In order to use a timer with a scene, we need a scene ID.

Let's move our logo and blink our text !

```
[
{ "id": "seq1", "seq":
 [
  { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5}
 ]
},
{"js": "clear", "color": "cyan"}, 
{"sources": ["seq1"], "x": 20, "y": 20, "width": 60, "height": 60, "rx":10, "ry":-1},
{"id": "logo", "x": 75, "y": 15, "width": 10, "height": "width", "img":"logo.png", "alpha":0.5},
{"x": 0, "y": 90, "width": 100, "height": 10, "fill":"linear", "grad_p": [0, 0.5, 1], "grad_c": ["none", "white", "red"]},
{"id": "text", "x": 0, "y": 90, "width": 100, "height": 10, "text": ["Super Text"], "size": 50, "align": "center", "fill": "black"},

{"start": 0, "loop": true, "dur": 2, "keys": [0, 0.5, 1], "anims": [
    {"values": [true, false, true], "targets": ["text@active"], "mode": "discrete"},
    {"values": [75, 0, 75], "targets": ["logo@x"], "mode": "interp = interp*interp*interp;"}
 ]
}
]
```

We blink the text by simply activating or deactivating the associated scene, using discrete interpolation. This avoids invalidating the underlying vector graphics data.
We also use here a pre-interpolation custom function to modify the interpolation factor rather than the simpler `linear` mode. 
If you need to animate multiple targets with the same value, simply add more targets, e.g. `"targets": ["logo@x", "logo@y"]`.
 
## Media Sequences

You will at some point need to chain some videos. AVMix handles this through `sequence` objects descibing how sources are to be chained.
Sequences are designed to:
- take care of media prefetching to reduce loading times
- perform transitions between sources, activating / prefetching based on the desired transition duration

For example, to create a sequence repeated twice with two source and a cross-fade transition:

```
[
{ "id": "seq1", "loop": 1, "seq":
 [
  { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5},
  { "src": [{"in": "media2.mp4"}], "start": 600, "stop": 660}
 ],
 "transition": { "type": "mix", "dur": 2}
},
{"id": "scene0", "js": "clear", "color": "cyan"}, 
{"id": "scene1", "sources": ["seq1"], "x": 20, "y": 20, "width": 60, "height": 60, "rx":10, "ry":-1} 
]
```

## Sequence Mixing

There are many cases where one needs to mix videos running in parallel with a given amount of mix effect.
AVMix handles this by allowing scenes to use more than one sequence as input, and mix the videos from these sequences.

_Note: Currently, defined scenes only support 0, 1 or 2 input sequences_

This is done at scene declaration through:
- a `mix` object, describing a transition
- a `mix_ratio` property, describing the transition ratio

The `mix_ratio` property can of course be animated:  
```
[
{ "id": "seq1", "seq": [ { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5} ] },
{ "id": "seq2", "seq": [ { "src": [{"in": "s2.mp4"}], "start": 220, "stop": 230} ] },

{"id": "scene0", "js": "clear", "color": "cyan"}, 
{"id": "scene1", "sources": ["seq1", "seq2"], "x": 20, "y": 20, "width": 60, "height": 60, "rx":10, "ry":-1,
	"mix": { "type": "mix", "dur": 2}, 
	"mix_ratio": 0.5
},

{"start": 0, "loop": true, "dur": 2, "keys": [0, 0.5, 1], "anims":
 [
  {"values": [0, 1, 0], "targets": ["scene1@mix_ratio"]}
 ]
}
]
```

## Playlist updates

The playlist file will be updated whenever modified. This is mostly used for live mode, but can be used in offline mode.

When updating a playlist, you must assign IDs to root elements of the playlist in order to identify them across reloads.
For example, load:

```
[
{"seq": [ { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5} ] }
]
```
then load (updating `loop` parameter):
```
[
{"seq": [ { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5} ] , "loop": -1}
]
```

Upon reloading, the initial sequence won't be find in the new playlist, so associated sources will be stopped and new sequence will be evaluated.
Specifying an identifier on the sequence avoids that.

 
## Live mode

Live mode works like offline mode, with the following additions:
- detection and display of signal lost or no input sequences
- `sequence` and `timer` start and stop time can be expressed as UTC dates (absolute) or current UTC offset

Let's load the following

```
[
{ "id": "seq1", "start": -1, "seq": [ { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5} ] },
{ "id": "scene1", "sources": ["seq1"], "x": 0, "y": 0, "width": 100, "height": 100}
]}
]
```

You should now see "no input" message when playing. Without closing the player, reload playlist by modifying `start` to `"now"`:

```
[
{ "id": "seq1", "start": "now", "seq": [ { "src": [{"in": "media.mp4"}], "start": 1, "stop": 5} ] },
{ "id": "scene1", "sources": ["seq1"], "x": 0, "y": 0, "width": 100, "height": 100}
]
```
And the video sequence will start ! You can use for start and stop time values:
- "now": will resolve to current UTC time
- integer: will resolve to current UTC time plus the number of seconds specified by the integer
- date: will use the date as the start/stop time

 
# Some examples
## Transparent Logo insertion

Simplified version of above example, with a single source and logo

```
[
{ "id": "seq1", "seq": [ { "src": [{"in": "media.mp4"}] } ] },
{"sources": ["seq1"], "x": 0, "y": 0, "width": 100, "height": 100},
{"x": 90, "y": 2, "width": 10, "height": "width", "img":"logo.png", "alpha":0.5}
]
```

## Text insertion

Here we insert a text at the top of the video, with black fill color and white outline 
```
[
{ "id": "seq1", "seq": [ { "src": [{"in": "media.mp4"}] } ] },
{"sources": ["seq1"], "x": 0, "y": 0, "width": 100, "height": 100},
{"x": 0, "y": 10, "width": 100, "height": 10, "text": ["Some nice text !"], "size": 60, "fill": "black", "line_width": -2, "line_color": "white"}
]
```


## Dynamic text insertion

Here we insert a text read from file "input.txt". The text file can be modified while the filter runs to update the text. We only use the last 2 lines of the text file
```
[
{ "id": "seq1", "seq": [ { "src": [{"in": "media.mp4"}] } ] },
{"sources": ["seq1"], "x": 0, "y": 0, "width": 100, "height": 100},
{"x": 0, "y": 10, "width": 100, "height": 10, "text": ["input.txt", 2], "size": 60, "fill": "black", "line_width": -2, "line_color": "white"}
]
```

## Dynamic path

Here we use a dynamic path construction in JS, creating an ellipse with size varying from {0,0} to {width,height} based on the source timing, reloaded 10 times per seconds.

```
[
{ "id": "seq1", "seq": [ { "id": "s1", "src": [{"in": "media.mp4"}] } ] },
{"id": "scene0", "js": "clear", "color": "cyan"}, 
{"sources": ["seq1"], "x": 0, "y": 0, "width": 100, "height": 100, "shape":"let time_sec = ((100*get_media_time('s1')) % 100) / 100; this.path.ellipse(0, 0, this.width*time_sec, this.height*time_sec); this.reload=100; this.sw=this.width*time_sec; this.sh=this.height*time_sec;"}
]
```

## Mosaic

Here we construct a mosaic of 4 videos, all muted

```
[
{ "id": "seq1", "seq": [ {"src": [{"in": "media1.mp4"}] } ] },
{ "id": "seq2", "seq": [ {"src": [{"in": "media2.mp4"}] } ] },
{ "id": "seq3", "seq": [ {"src": [{"in": "media3.mp4"}] } ] },
{ "id": "seq4", "seq": [ {"src": [{"in": "media4.mp4"}] } ] },

{"sources": ["seq1"], "x": 0, "y": 0, "width": 50, "height": 50, "volume":0},
{"sources": ["seq2"], "x": 50, "y": 0, "width": 50, "height": 50, "volume":0},
{"sources": ["seq3"], "x": 0, "y": 50, "width": 50, "height": 50, "volume":0},
{"sources": ["seq4"], "x": 50, "y": 50, "width": 50, "height": 50, "volume":0}
]
```


# Advanced topics
## Source monitoring

If your sources are unreliable and lead to crashes or failures in the demultiplexing or decoding pipeline, this usually result to gpac crashing or exiting with failure.
This is problematic if you use AVMix to generate a live feed supposed to be up 24/7.

To prevent this, the filter allows launching the sources as dedicated child processes. When the child process exits unexpectedly, or when source data is no longer received, the filter can then kill and relaunch the child process.

There are three supported methods for this:
- running a gpac instance over a pipe
- running a gpac instance over TCP
- running any other process capable of communicating with gpac

The declaration is done at the `sourceURL` level through the port option.

For each of these mode, the `keep_alive` option is used to decide if the child process shall be restarted:
- if no more data is received after `rtimeout`.
- stream is in end of stream but child process exited with an error code greater than 2.

The default behavior for pipe and TCP modes is to use raw (uncompressed) data exchange, as usually unexpected issues come from a mix of demultiplexing/decoding.

### Pipe example

```
[
{ "id": "seq1", "seq": [ { "src": [{"in": "media.mp4", "port": "pipe"} ] } ] }
]
```

### TCP example
We use keep-alive and force the child gpac process to crash after 1s. We specify `seek` here to try to restart the source at the estimated elapsed time since our source is on demand.

```
[
{ "id": "seq1", "seq": [ { "src": [{"in": "media.mp4", "port": "tcp", "opts": "-runfors=1000"} ], "keep_alive":true, "seek":true } ] }
]
```

### Generic process example
In this example, the generic process is gpac, delivering over a pipe an MPEG-2 TS stream.

```
[
{ "id": "seq1", "seq": [ { "src": [{"in": "gpac -i media.mp4 -o pipe://gpipe:ext=ts", "port": "pipe://gpipe:mkp"} ] } ] }
]
```

## Playlist updates

A playlist can be modified through updates, in order to aavoid reloading a complete playlist for simple modifications.

To simplify the workflow, the playlist update is done through a dedicated files, so tha t you only update the playlist for consequent changes such as adding a new media or a new scene.

Updates file is specified by the `updates` option of the filter, and reloaded whenever modified.

To update a scene position:  
```
[
{ "replace": "scene1@x", "with": 100},
{ "replace": "scene1@y", "with": 100}
]
```

To start an inactive sequence and a timer 4s after
```
[
{ "replace": "seq1@start", "with": "now"},
{ "replace": "timer1@start", "with": 4}
]
```

To update a transition on a sequence:  
```
[
{ "replace": "seq1@transition", "with": {"type": "fade", "color": "white"}}
]
```
