[**HOME**](Home) » [**Filters**](Filters) » pipe output
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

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
  
Options (expert):  
__dst__ (string):                           location of destination file. No default.  
__ext__ (string):                           indicate file extension of pipe data. No default.  
__mime__ (string):                          indicate mime type of pipe data. No default.  
__dynext__ (boolean):                       indicate the file extension is set by filter chain, not dst. Default false.  
__start__ (number):                         set playback start offset, [-1, 0] means percent of media dur, eg -1 == dur. Default 0.0.  
__speed__ (number):                         set playback speed. If speed is negative and start is 0, start is set to -1. Default 1.0.  
__mkp__ (boolean):                          create pipe if not found - see filter help. Default false.  
__block_size__ (unsigned int):              buffer size used to write to pipe, windows only. Default 5000.  
  
