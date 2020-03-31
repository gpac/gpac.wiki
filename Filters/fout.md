[**HOME**](Home) » [**Filters**](Filters) » File output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# File output  
  
Register name used to load filter: __fout__  
This filter may be automatically loaded during graph resolution.  
  
The file output filter can work as a null sink when its destination is `null`, dropping all input packets. In this case it accepts ANY type of input pid, not just file ones.  
In regular mode, the filter will dump to file incomming packets (stream type file), starting a new file for each packet having a _frame_start_ flag set, unless operating in [cat](#cat) mode.  
The ouput file name can use gpac templating mechanism, see gpac help.  
  

# Options    
  
<a id="dst">__dst__</a> (cstr): location of destination file - see filter help   
<a id="append">__append__</a> (bool, default: _false_): open in append mode  
<a id="dynext">__dynext__</a> (bool, default: _false_): indicate the file extension is set by filter chain, not dst  
<a id="start">__start__</a> (dbl, default: _0.0_): set playback start offset. Negative value means percent of media dur with -1 <=> dur  
<a id="speed">__speed__</a> (dbl, default: _1.0_): set playback speed when vsync is on. If speed is negative and start is 0, start is set to -1  
<a id="ext">__ext__</a> (cstr): set extension for graph resolution, regardless of file extension  
<a id="mime">__mime__</a> (cstr): set mime type for graph resolution  
<a id="cat">__cat__</a> (bool, default: _false_): cat each file of input pid rather than creating one file per filename  
<a id="ow">__ow__</a> (bool, default: _true_): overwrite output if existing  
<a id="mvbk">__mvbk__</a> (uint, default: _8192_): block size used when moving parts of the file around in patch mode  
<a id="redund">__redund__</a> (bool, default: _false_): keep redundant packet in output file  
  
