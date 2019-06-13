[**HOME**](Home) » [**Filters**](Filters) » pipe input
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# pipe input  
  
Registry name used to load filter: __pin__  
  
This filter handles generic input pipes (mono-directionnal) in blocking or non blocking mode.  
Input pipes cannot seek  
The associated protocol scheme is pipe:// when loaded as a generic input (eg, -i pipe://URL where URL is a relative or absolute pipe name)  
It can be set to run forever (until the session is closed), ignoring any potential pipe close on the writing side  
Data format of the pipe should be specified using extension (either in file name or through [ext](#ext)) or MIME type through [mime](#mime).  
Unless disabled at session level (see [-no-probe](core_options/#no-probe) ), MIME and file extensions are usually ignored and format probing is done on the first data block.  
  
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
  
The pipe input can create the pipe if not found using [mkp](#mkp). On windows hosts, this will create a pipe server.  
On non windows hosts, the created pipe will delete the pipe file upon filter destruction  
  
Input pipes can be setup to run forever using [ka](#ka). In this case, end of stream will never be triggered  
This can be usefull to pipe raw streams from different process into gpac:  
Receiver side: `gpac -i pipe://mypipe:ext=.264:mkp:ka`  
Sender side: `cat raw1.264 > mypipe && gpac -i raw2.264 -o pipe://mypipe:ext=.264`  
The pipe input can be created in blocking mode or non-blocking mode. If the filter creates the pipe, blocking mode is always enabled.  
  
  

# Options    
  
<a id="src">__src__</a> (string, no default): location of source content  
<a id="block_size">__block_size__</a> (unsigned int, default: _5000_): buffer size used to read pipe  
<a id="ext">__ext__</a> (string, no default): indicate file extension of pipe data  
<a id="mime">__mime__</a> (string, no default): indicate mime type of pipe data  
<a id="blk">__blk__</a> (boolean, default: _false_): open pipe in block mode - see filter help  
<a id="ka">__ka__</a> (boolean, default: _false_): keep-alive pipe when end of input is detected - see filter help  
<a id="mkp">__mkp__</a> (boolean, default: _false_): create pipe if not found - see filter help  
  
