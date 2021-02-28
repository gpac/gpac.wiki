[**HOME**](Home) » [**Filters**](Filters) » Sources concatenator
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# Sources concatenator  
  
Register name used to load filter: __flist__  
This filter may be automatically loaded during graph resolution.  
This filter requires the graph resolver to be activated.  
  
This filter can be used to play playlist files or a list of sources.  
  
The filter loads any source supported by GPAC: remote or local files or streaming sessions (TS, RTP, DASH or other).  
The filter forces input demultiplex and recomputes the input timestamps into a continuous timeline.  
At each new source, the filter tries to remap input PIDs to already declared output PIDs of the same type, if any, or declares new output PIDs otherwise. If no input PID matches the type of an output, no packets are send for that PID.  
  

# Source list mode  
  
The source list mode is activated by using `flist:srcs=f1[,f2]`, where f1 can be a file or a directory to enumerate.  
The syntax for directory enumeration is:  
* dir/*: enumerates everything in dir  
* foo/*.png: enumerates all files with extension png in foo  
* foo/*.png;*.jpg: enumerates all files with extension png or jpg in foo  
  
The resulting file list can be sorted using [fsort](#fsort).  
If the sort mode is `datex` and source files are images or single frame files, the following applies:  
- options [floop](#floop), [revert](#revert) and [dur](#dur) are ignored  
- the files are sorted by modification time  
- the first frame is assigned a timestamp of 0  
- each frame (coming from each file) is assigned a duration equal to the difference of modification time between the file and the next file  
- the last frame is assigned the same duration as the previous one  

# Playlist mode  
  
The playlist mode is activated when opening a playlist file (m3u format, utf-8 encoding, default extensions `m3u`, `txt` or `pl`).  
In this mode, directives can be given in a comment line, i.e. a line starting with '#' before the line with the file name.  
Lines stating with `##` are ignored.  
  
The playlist file is refreshed whenever the next source has to be reloaded in order to allow for dynamic pushing of sources in the playlist.  
If the last URL played cannot be found in the playlist, the first URL in the playlist file will be loaded.  
  
When [ka](#ka) is used to keep refreshing the playlist on regular basis, the playlist must end with a new line.  
Playlist refreshing will abort:  
- if the input playlist has a line not ending with a LF `(\n)` character, in order to avoid asynchronous issues when reading the playlist.  
- if the input playlist has not been modified for 60 times the refresh rate (based on file system modification time info).  

## Playlist directives  
A playlist directive line can contain zero or more directives, separated with space. The following directives are supported:  
* repeat=N: repeats N times the content (hence played N+1).  
* start=T: tries to play the file from start time T seconds (double format only). This may not work with some files/formats not supporting seeking.  
* stop=T: stops source playback after T seconds (double format only). This works on any source (implemented independently from seek support).  
* cat: specifies that the following entry should be concatenated to the previous source rather than opening a new source. This can optionally specify a byte range if desired, otherwise the full file is concatenated.  
_Note: When sources are ISOBMFF files or segments on local storage or GF_FileIO objects, the concatenation will be automatically detected._  
* srange=T: when cat is set, indicates the start T (64 bit decimal, default 0) of the byte range from the next entry to concatenate.  
* send=T: when cat is set, indicates the end T (64 bit decimal, default 0) of the byte range from the next entry to concatenate.  
* props=STR: assigns properties described in `STR` to all pids coming from the listed sources on next line. `STR` is formatted according to `gpac -h doc` using the default parameter set.  
* del: specifies that the source file(s) must be deleted once processed, true by default is [fdel](#fdel) is set.  
  
The following global options (applying to the filter, not the sources) may also be set in the playlist:  
* ka=N: force [ka](#ka) option to `N` millisecond refresh.  
* floop=N: set [floop](#floop) option from within playlist.  

## Source syntax  
The source lines follow the usual source syntax, see `gpac -h`.  
Additional pid properties can be added per source (see `gpac -h doc`), but are valid only for the current source, and reset at next source.  
  
The URL given can either be a single URL, or a list of URLs separated by " && " to load several sources for the active entry.  

__Warning: There shall not be any other space/tab characters between sources.__  
  
Example
```
audio.mp4 && video.mp4
```  

## Source with filter chains  
Each URL can be followed by a chain of one or more filters, using the `@` link directive as used in gpac (see `gpac -h doc`).  
A negative link index (e.g. `@-1`) can be used to setup a new filter chain starting from the last specified source in the line.  

__Warning: There shall be a single character, with value space (' '), before and after each link directive.__  
  
  
Example
```
src.mp4 @ reframer:rt=on
```  
This will inject a refamer with real-time regulation between source and `flist` filter.  
Example
```
src.mp4 @ reframer:saps=1 @1 reframer:saps=0,2,3  
src.mp4 @ reframer:saps=1 @-1 reframer:saps=0,2,3
```  
This will inject a refamer filtering only SAP1 frames and a reframer filtering only non-SAP1 frames between source and `flist` filter  
  
Link options can be specified (see `gpac -h doc`).  
Example
```
src.mp4 @#video reframer:rt=on
```  
This will inject a refamer with real-time regulation between video pid of source and `flist` filter.  
  
When using filter chains, the `flist` filter will only accept PIDs from the last declared filter in the chain.  
In order to accept other PIDs from the source, you must specify a final link directive with no following filter.  
Example
```
src.mp4 @#video reframer:rt=on @-1#audio
```  
This will inject a refamer with real-time regulation between video pid of source and `flist` filter, and will also allow audio pids from source to connect to `flist` filter.  
  
The empty link directive can also be used on the last declared filter  
Example
```
src.mp4 @ reframer:rt=on @#audio
```  
This will inject a refamer with real-time regulation between source and `flist` filter and only connect audio pids to `flist` filter.  
  
  

# Options    
  
<a id="floop">__floop__</a> (sint, default: _0_): loop playlist/list of files, `0` for one time, `n` for n+1 times, `-1` for indefinitely  
<a id="srcs">__srcs__</a> (strl): list of files to play - see filter help  
<a id="fdur">__fdur__</a> (frac, default: _1/25_): for source files with a single frame, sets frame duration. 0/NaN fraction means reuse source timing which is usually not set!  
<a id="revert">__revert__</a> (bool, default: _false_): revert list of files (not playlist)  
<a id="timescale">__timescale__</a> (uint, default: _0_): force output timescale on all pids. 0 uses the timescale of the first pid found  
<a id="ka">__ka__</a> (uint, default: _0_): keep playlist alive (disable loop), waiting the for a new input to be added or `#end` to end playlist. The value specify the refresh rate in ms  
<a id="fsort">__fsort__</a> (enum, default: _no_): sort list of files  
* no: no sorting, use default directory enumeration of OS  
* name: sort by alphabetical name  
* size: sort by increasing size  
* date: sort by increasing modification time  
* datex: sort by increasing modification time - see filter help  
  
<a id="sigcues">__sigcues__</a> (bool, default: _false_): inject CueStart property at each source begin (new or repeated) for DASHing  
<a id="fdel">__fdel__</a> (bool, default: _false_): delete source files after processing in playlist mode (does not delete the playlist)  
  
