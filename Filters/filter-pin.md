[**HOME**](Home) » [**Filters**](Filters) » pipe input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# pin  
  
Description: pipe input  
  
This filter handles generic input pipes (mono-directionnal) in blocking or non blocking mode.  
Input pipes cannot seek  
The associated protocol scheme is pipe:// when loaded as a generic input (eg, -i pipe://URL where URL is a relative or absolute pipe name)  
It can be set to run forever (until the session is closed), ignoring any potential pipe close on the writing side  
Data format of the pipe should be specified using extension (either in file name or through ext option) or mime type.  
If neither is set, data format probing will be done  
  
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
  
Input pipes are created by default in non-blocking mode  
  
The pipe input can create the pipe if not found using mkp option. On windows hosts, this will create a pipe server.  
On non windows hosts, the created pipe will delete the pipe file upon filter destruction  
  
Input pipes can be setup to run forever using the ka option. In this case, end of stream will never be triggered  
This can be usefull to pipe raw streams from different process into gpac:  
Receiver side: gpac -i pipe://mypipe:ext=.264:mkp:ka  
Sender side: cat raw1.264 > mypipe && gpac -i raw2.264 -o pipe://mypipe:ext=.264  
The pipe input can be created in blocking mode or non-blocking mode. If the filter creates the pipe, blocking mode is always enabled.  
  
  

# Options    
  
__src__ (string                              No default. ):    
	location of source content  
__block_size__ (unsigned int                 Default 5000. ):    
	buffer size used to read pipe  
__ext__ (string                              No default. ):    
	indicate file extension of pipe data  
__mime__ (string                             No default. ):    
	indicate mime type of pipe data  
__blk__ (boolean                             Default false. ):    
	open pipe in block mode - see filter help  
__ka__ (boolean                              Default false. ):    
	keep-alive pipe when end of input is detected - see filter help  
__mkp__ (boolean                             Default false. ):    
	create pipe if not found - see filter help  
  
