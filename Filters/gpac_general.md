[**HOME**](Home) » [**Filters**](Filters) » Usage
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->
# General Usage of gpac
Usage: gpac [options] FILTER [LINK] FILTER [...]   
gpac is GPAC's command line tool for setting up and running filter chains. Options do not require any specific order, and may be present anywhere, including between link statements or filter declarations.  
boolean values don't need any value specified. Other types shall be formatted as `opt=val`, except `-i`, `-src`, `-o`, `-dst` and `-h` options.  
  
__-mem-track__ (boolean):                enable memory tracker  
__-mem-track-stack__ (boolean):          enable memory tracker with stack dumping  
__-ltf__ (boolean):                      load test-unit filters (used for for unit tests only)  
__-loop__ (int):                         loop execution of session, creating a session at each loop, mainly used for testing. If no value is given, loops forever  
__-runfor__ (int):                       run for the given amount of milliseconds  
__-stats__ (boolean):                    print stats after execution  
__-graph__ (boolean):                    print graph after execution  
__-k__ (boolean):                        enable keyboard interaction from command line  
__-r__ (boolean):                        enable reports  
__-seps__ (string, default: __:=#,!@__): set the default character sets used to seperate various arguments  
- the first char is used to seperate argument names  
- the second char, if present, is used to seperate names and values  
- the third char, if present, is used to seperate fragments for pid sources  
- the fourth char, if present, is used for list separators (sourceIDs, gfreg, ...)  
- the fifth char, if present, is used for boolean negation  
- the sixth char, if present, is used for LINK directives (cf -h doc)  
  
__-i__ __-src__ (string):                specify an input file - see filters help -h doc  
  
__-o__ __-dst__ (string):                specify an output file - see filters help -h doc  
  
__-h__ __-help__ -ha -hx -hh (string):   print help. Use help/-h for basic options, -ha for advanced options, -hx for expert options and -hh for all. String parameter can be:  
	* empty: prints command line options help  
	* doc: prints the general filter info  
	* alias: prints the gpac alias syntax  
	* log: prints the log system help  
	* core: prints the supported libgpac core options. Use -ha/-hx/-hh for advanced/expert options  
	* cfg: prints the GPAC configuration help  
	* modules: prints available modules  
	* filters: prints name of all available filters  
	* filters:*: prints name of all available filters, including meta filters  
	* codecs: prints the supported builtin codecs  
	* props: prints the supported builtin pid properties  
	* links: prints possible connections between each supported filters.  
	* links FNAME: prints sources and sinks for filter `FNAME`  
	* FNAME: prints filter FNAME info (multiple FNAME can be given). For meta-filters, use FNAME:INST, eg ffavin:avfoundation. Use * to print info on all filters (warning, big output!), *:* to print info on all filters including meta filter instances (warning, big big output!). By default only basic filter options and description are shown. Use -ha to show advanced options and filter IO capabilities, -hx for expert options, -hh for all options and filter capbilities  
  
__-p__ (string):                         use indicated profile for the global GPAC config. If not found, config file is created. If a file path is indicated, tries to load profile from that file. Otherwise, create a directory of the specified name and store new config there  
__-alias__ (string):                     assign a new alias or remove an alias. Can be specified several times. See gpac -h alias  
__-aliasdoc__ (string):                  assign documentation for a given alias (optionnal). Can be specified several times  
__-uncache__ (boolean):                  revert all items in GPAC cache directory to their original name and server path  
__-wc__ (boolean):                       write all core options in the config file unless already set  
__-we__ (boolean):                       write all file extensions in the config file unless already set (usefull to change some default file extensions)  
__-wf__ (boolean):                       write all filter options in the config file unless already set  
__-wfx__ (boolean):                      write all filter options and all meta filter arguments in the config file unless already set (large config file !)  
__-dbg-edges__ (boolean):                log edges status in filter graph before dijkstra resolution (for debug). Edges are logged as edge_source(status, weight, src_cap_idx, dst_cap_idx)  
__-no-block__ (boolean):                 disable blocking mode of filters  
__-no-reg__ (boolean):                   disable regulation (no sleep) in session  
__-no-reassign__ (boolean):              disable source filter reassignment in pid graph resolution  
__-sched__ (string, default: __free__, values: _free|lock|flock|freex|direct_): set scheduler mode. Possible modes are:  
	* free: lock-free queues except for task list (default)  
	* lock: mutexes for queues when several threads  
	* freex: lock-free queues including for task lists (experimental)  
	* flock: mutexes for queues even when no thread (debug mode)  
	* direct: no threads and direct dispatch of tasks whenever possible (debug mode)  
  
__-max-chain__ (int, default: __6__):    set maximum chain length when resolving filter links.Default value covers for ([in ->] demux -> reframe -> decode -> encode -> reframe -> mux [-> out]. Filter chains loaded for adaptation (eg pixel format change) are loaded after the link resolution. Setting the value to 0 disables dynamic link resolution. You will have to specify the entire chain manually  
__-max-sleep__ (int, default: __50__):   set maximum sleep time slot in milliseconds when regulation is enabled  
__-threads__ (int):                      set N extra thread for the session. -1 means use all available cores  
__-no-probe__ (boolean):                 disable data probing on sources and relies on extension (faster load but more error-prone)  
__-blacklist__ (string):                 blacklist the filters listed in the given string (comma-seperated list)  
__-no-graph-cache__ (boolean):           disable internal caching of filter graph connections. If disabled, the graph will be recomputed at each link resolution (less memory ungry but slower)  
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
  
