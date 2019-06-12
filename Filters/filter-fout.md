[**HOME**](Home) » [**Filters**](Filters) » File output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# fout  
  
Description: File output  
  
The file output filter can work as a null sink when its destination is "null", dropping all input packets. In this case it accepts ANY type of input pid, not just file ones.  
In regular mode, the filter will dump to file incomming packets (stream type file), starting a new file for each packet having a start block set, unless operating in cat mode.  
The ouput file name can use gpac templating mechanism, see gpac help.  
  

# Options    
  
__dst__ (string                              No default. ):    
	location of destination file - see filter help   
__append__ (boolean                          Default false. ):    
	open in append mode  
__dynext__ (boolean                          Default false. ):    
	indicate the file extension is set by filter chain, not dst  
__start__ (number                            Default 0.0. ):    
	set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__speed__ (number                            Default 1.0. ):    
	set playback speed when vsync is on. If speed is negative and start is 0, start is set to -1  
__fext__ (string                             No default. ):    
	set extension for graph resolution, regardless of file extension  
__cat__ (boolean                             Default false. ):    
	cat each file of input pid rather than creating one file per filename  
__ow__ (boolean                              Default true. ):    
	overwrite output if existing  
  
