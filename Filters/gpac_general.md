[**HOME**](Home) » [**Filters**](Filters) » Usage
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->
# General Usage of gpac
Usage: gpac [options] FILTER [LINK] FILTER [...]   
gpac is GPAC's command line tool for setting up and running filter chains. Options do not require any specific order, and may be present anywhere, including between link statements or filter declarations.  
boolean values don't need any value specified. Other types shall be formatted as `opt=val`, except `-i`, `-src`, `-o`, `-dst` and `-h` options.  
  
<a id="mem-track">__-mem-track__</a> (boolean)  
<a id="mem-track-stack">__-mem-track-stack__</a> (boolean)  
<a id="ltf">__-ltf__</a> (boolean)  
<a id="loop">__-loop__</a> (int)  
<a id="runfor">__-runfor__</a> (int)  
<a id="stats">__-stats__</a> (boolean)  
<a id="graph">__-graph__</a> (boolean)  
<a id="k">__-k__</a> (boolean)  
<a id="r">__-r__</a> (boolean)  
<a id="seps">__-seps__</a> (string, default: __:=#,!@__)  
  
<a id="i">__-i__</a> __-src__ (string)  
  
<a id="o">__-o__</a> __-dst__ (string)  
  
<a id="h">__-h__</a> __-help__ -ha -hx -hh (string)  
  
<a id="p">__-p__</a> (string)  
<a id="alias">__-alias__</a> (string)  
<a id="aliasdoc">__-aliasdoc__</a> (string)  
<a id="uncache">__-uncache__</a> (boolean)  
<a id="wc">__-wc__</a> (boolean)  
<a id="we">__-we__</a> (boolean)  
<a id="wf">__-wf__</a> (boolean)  
<a id="wfx">__-wfx__</a> (boolean)  
<a id="dbg-edges">__-dbg-edges__</a> (boolean)  
<a id="no-block">__-no-block__</a> (boolean)  
<a id="no-reg">__-no-reg__</a> (boolean)  
<a id="no-reassign">__-no-reassign__</a> (boolean)  
<a id="sched">__-sched__</a> (Enum, default: __free__)  
  
<a id="max-chain">__-max-chain__</a> (int, default: __6__)  
<a id="max-sleep">__-max-sleep__</a> (int, default: __50__)  
<a id="threads">__-threads__</a> (int)  
<a id="no-probe">__-no-probe__</a> (boolean)  
<a id="blacklist">__-blacklist__</a> (string)  
<a id="no-graph-cache">__-no-graph-cache__</a> (boolean)  
# Using Aliases
The gpac command line can become quite complex when many sources or filters are used. In order to simplify this, an alias system is provided.  
  
To assign an alias, use the syntax 'gpac -alias="NAME VALUE"'.  
* `NAME`: shall be a single string, with no space.  
* `VALUE`: the list of argument this alias replaces. If not set, the alias is destroyed  
  
When parsing arguments, the alias will be replace by its value.  
Example
```
gpac -alias="output aout vout"
```  
This allows later playback using 'gpac -i src.mp4 output'  
  
Aliases can use arguments from the command line. The allowed syntaxes are:  
* `@{a}`: replaced by the value of the argument with index `a` after the alias  
* `@{a,b}`: replaced by the value of the arguments with index `a` and `b`  
* `@{-a,b}`: replaced by the value of the arguments with index `a` and `b`, inserting a list separator (comma by default) between them  
* `@{+a,b}`: clones the alias for each value listed, replacing in each clone with the corresponding argument  
  
The specified index can be:  
* forward index: a strictly positive integer, 1 being the first argument after the alias  
* backward index: the value 'n' (or 'N') to indicate the last argument on the command line. This can be followed by -x to rewind arguments (eg @{n-1} is the before last argument)  
  
Arguments not used by any aliases are kept on the command line, other ones are removed  
  
Example
```
-alias="foo src=@{N} dst=test.mp4"
```  
The command 'gpac foo f1 f2' expands to 'gpac src=f2 dst=test.mp4 f1'  
Example
```
-alias="list: inspect src=@{+:N}"
```  
The command 'gpac list f1 f2 f3' expands to 'gpac inspect src=f1 src=f2 src=f3'  
Example
```
-alias="list inspect src=@{+2:N}'"
```  
The command 'gpac list f1 f2 f3' expands to 'gpac inspect src=f2 src=f3 f1'  
Example
```
-alias="plist aout vout flist:in=@{-:N}'"
```  
The command 'gpac plist f1 f2 f3' expands to 'gpac aout vout plist:in="f1,f2,f3"'    
  
Alias documentation can be set using 'gpac -aliasdoc="NAME VALUE"', with `NAME` the alias name and `VALUE` the documentation.  
Alias documentation will then appear in gpac help.  
  
