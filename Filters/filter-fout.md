[**HOME**](Home) » [**Filters**](Filters) » Generic file output
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# fout  
  
Description: Generic file output  
  
The file output filter can work as a null sink when its destination is "null", dropping all input packets. In this case it accepts ANY type of input pid, not just file ones.  
In regular mode, the filter will dump to file incomming packets (stream type file), starting a new file for each packet having a start block set, unless operating in cat mode.  
The ouput file name can use gpac templating mechanism, see gpac help.  
  
Options (expert):  
__dst__ (string):                           location of destination file - see filter help . No default.  
__append__ (boolean):                       open in append mode. Default false.  
__dynext__ (boolean):                       indicate the file extension is set by filter chain, not dst. Default false.  
__start__ (number):                         set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur. Default 0.0.  
__speed__ (number):                         set playback speed when vsync is on. If speed is negative and start is 0, start is set to -1. Default 1.0.  
__fext__ (string):                          set extension for graph resolution, regardless of file extension. No default.  
__cat__ (boolean):                          cat each file of input pid rather than creating one file per filename. Default false.  
__ow__ (boolean):                           overwrite output if existing. Default true.  
  
