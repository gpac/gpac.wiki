[**HOME**](Home) » [**HOWTOs**](howtos) » Filters Quickstarter


# Overview

This page is a just quick help on GPAC filters architecture. 
For a more detailed information, it is highly recommended that you read:
- the [general concepts](filters_general) page 
- the [gpac application](gpac_general)  help

We will only use the gpac application in these examples. Combined usage of filters and MP4Box is [discussed here](mp4box-filters).

# Understanding options

Let's start with a basic example formating as MPEG-DASH a source content `source.mp4`, a single-track HEVC file for example. 

The command line is:
```
gpac -i source.mp4 -o output/file.mpd
```

Quite simple, `-i` for input, `-o` for output. If you have multiple source files, you can simply specify multiple `-i` options, eg `gpac -i quality1.mp4  -i quality2.mp4  -i quality3.mp4 -o output/file.mpd`

What happens when running this command is a filter graph resolution to connect a source file to a destination file of a different type, the resolved chain being in charge of producing the transformation. Adding `-graph` will show you the graph:

```
gpac -i source.mp4 -o output/file.mpd -graph

Filters connected:
fin (src=source.mp4) (ptr=0x7f9066c18350)
-(PID source.mp4) mp4dmx (ptr=0x7f9066c189d0)
--(PID source.mp4) dasher (ID=_0x7f9066c1cdf0_)
---(PID manifest_mpd) fout (dst=output/file.mpd) (ptr=0x7f9066c18650)
---(PID source.mp4) mp4mx (ptr=0x7f9066c1f900)
----(PID source.mp4) fout (dst=output/source_dashinit.mp4:gfopt:frag:xps_inband=no:psshs=moov:mime=video/mp4) (ptr=0x7f9066c1edc0)
```

We can see here that several output filters have been created: one for the DASH manifest, one for the media content. The destination file for the media content was not described on the command line because the format, the number of media files to generate and the options for the media muxer(s) depend on the configuration of an intermediate filter in the chain, here the dasher.

So how can we set options to configure all this ?
- either set options globally, eg `--title="MPD Super Title"`, and this will apply to every filter loaded in the session with a `title` option
- or set the option locally on the destination:  `-o output/file.mpd:title="MPD Super Title" `, and this will only apply to filters loaded to solve the source to destination connection.

This is called [argument inheriting](filters_general#arguments-inheriting) in GPAC.  This means that options are specified on one destination but do not apply only to the destination, they may target any filters dynamically loaded to solve the graph.

In our example, the output filter was `fout`. But checking all possible options of the filter (`gpac -hx fout`) show no such `title` option.

An easy way to get info on the option is simply:
```
gpac -h title

No such filter "title" but found filters with matching options:
dasher.title: MPD title
```

So that option is used by the dasher !


The help will also try to give you a list of possible options if none matched:

```
% gpac -h wdi 
No such filter "wdi"
Closest matching filter option:
nhmlw.dims 
vout.disp 
m2tsmx.disc 
httpout.wdir 
```

Now let's say we want to enforce the MP4 muxer to produce files using a movie header timescale of 1000000 rather than the default value. A quick look at the [mp4mx option](mp4mx) tell us that we need to specify `moovts`.

```
gpac -i source.mp4 -o output/file.mpd:moovts=1000000 -graph

Filters connected:
fin (src=source.mp4) (ptr=0x7fd165705310)
-(PID source.mp4) mp4dmx (ptr=0x7fd165706050)
--(PID source.mp4) dasher (ID=_0x7fd16570a490_)
---(PID manifest_mpd) fout (dst=output/file.mpd:moovts=1000000) (ptr=0x7fd165705610)
---(PID source.mp4) mp4mx (ptr=0x7fd165415a30)
----(PID source.mp4) fout (dst=output/source_dashinit.mp4:gfopt:moovts=1000000:frag:xps_inband=no:psshs=moov:mime=video/mp4) (ptr=0x7fd165414ef0)
```

As you can see, the option `moovts` has been forwarded by the dasher filter to the muxer.

If we specify an option of the demuxer (for example exposing all tracks of the file):
```
gpac -i source.mp4:allt -o output/file.mpd -graph          

Filters connected:
fin (src=source.mp4:allt) (ptr=0x7fb7b250b1f0)
-(PID source.mp4) mp4dmx (ptr=0x7fb7b250c310)
--(PID source.mp4) dasher (ID=_0x7fb7b2510740_)
---(PID manifest_mpd) fout (dst=output/file.mpd) (ptr=0x7fb7b250b4f0)
---(PID source.mp4) mp4mx (ptr=0x7fb7b2413690)
----(PID source.mp4) fout (dst=output/source_dashinit.mp4:gfopt:frag:xps_inband=no:psshs=moov:mime=video/mp4) (ptr=0x7fb7b2412880)
```

As you can see, the option is not forwarded to the destination media file, because the dasher filter only forwards arguments assigned to the destination and ignores all arguments on sources.


As said before, the options of a filter can be globally set using `--` syntax. So why bother with this inheritance thing ? Assume you want to create two input files from a raw HEVC, one fragmented and the other regular. Using global options:
```
gpac -i counter.hvc -o t1.mp4 -o t2.mp4 --store=frag
```

Both `t1.mp4` and `t2.mp4`will be fragmented in this case ! This is not the case when using argument inheritance:
```
gpac -i counter.hvc -o t1.mp4:store=frag -o t2.mp4
```

In this case, only `t1.mp4` will be fragmented.

 
# To be continued

