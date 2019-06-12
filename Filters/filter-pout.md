[**HOME**](Home) » [**Filters**](Filters) » pipe output
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# pout  
  
Description: pipe output  
  
This filter handles generic output pipes (mono-directionnal) in blocking mode only.  
Output pipes don't currently support non blocking mode  
The assoicated protocol scheme is pipe:// when loaded as a generic output (eg, -o pipe://URL where URL is a relative or absolute pipe name)  
Data format of the pipe must currently be specified using extension (either in filename or through ext option) or mime type  
The pipe name indicated in dst can use template mechanisms from gpac, e.g. dst=pipe_$ServiceID$  
  
On Windows hosts, the default pipe prefix is "\\.\pipe\gpac\" if no prefix is set   
Example
```
dst=mypipe resolves in \\.\pipe\gpac\mypipe
```  
Example
```
dst=\\.\pipe\myapp\mypipe resolves in \\.\pipe\myapp\mypipe
```  
Any destination name starting with \\ is used as is, with \ translated in /  
  
The pipe input can create the pipe if not found using mkp option. On windows hosts, this will create a pipe server.  
On non windows hosts, the created pipe will delete the pipe file upon filter destruction  
  

# Options    
  
__dst__ (string                              No default. ):    
	location of destination file  
__ext__ (string                              No default. ):    
	indicate file extension of pipe data  
__mime__ (string                             No default. ):    
	indicate mime type of pipe data  
__dynext__ (boolean                          Default false. ):    
	indicate the file extension is set by filter chain, not dst  
__start__ (number                            Default 0.0. ):    
	set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur  
__speed__ (number                            Default 1.0. ):    
	set playback speed. If speed is negative and start is 0, start is set to -1  
__mkp__ (boolean                             Default false. ):    
	create pipe if not found - see filter help  
__block_size__ (unsigned int                 Default 5000. ):    
	buffer size used to write to pipe, windows only  
  
