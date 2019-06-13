[**HOME**](Home) » [**Filters**](Filters) » File output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# fout  
  
Description: File output  
  
The file output filter can work as a null sink when its destination is "null", dropping all input packets. In this case it accepts ANY type of input pid, not just file ones.  
In regular mode, the filter will dump to file incomming packets (stream type file), starting a new file for each packet having a start block set, unless operating in cat mode.  
The ouput file name can use gpac templating mechanism, see gpac help.  
  

# Options    
  
__dst__ (string, no default):            location of destination file - see filter help   
__append__ (boolean, default: _false_):  open in append mode  
__dynext__ (boolean, default: _false_):  indicate the file extension is set by filter chain, not dst  
__start__ (number, default: _0.0_):      set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__speed__ (number, default: _1.0_):      set playback speed when vsync is on. If speed is negative and start is 0, start is set to -1  
__fext__ (string, no default):           set extension for graph resolution, regardless of file extension  
__cat__ (boolean, default: _false_):     cat each file of input pid rather than creating one file per filename  
__ow__ (boolean, default: _true_):       overwrite output if existing  
  
