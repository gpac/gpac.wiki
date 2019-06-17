[**HOME**](Home) » [**Filters**](Filters) » Usage
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->
# General Usage of gpac
Usage: gpac [options] FILTER [LINK] FILTER [...]   
gpac is GPAC's command line tool for setting up and running filter chains. Options do not require any specific order, and may be present anywhere, including between link statements or filter declarations.  
boolean values do not need any value specified. Other types shall be formatted as `opt=val`, except [-i](#i), `src`, [-o](#o), `dst` and [-h](#h) options.  
  
[32m-mem-track[0m (boolean):                    enable memory tracker
[32m-mem-track-stack[0m (boolean):              enable memory tracker with stack dumping
[32m-ltf[0m (boolean):                          load test-unit filters (used for for unit tests only)
[32m-loop[0m (int):                             loop execution of session, creating a session at each loop, mainly used for testing. If no value is given, loops forever
[32m-runfor[0m (int):                           run for the given amount of milliseconds
[32m-stats[0m (boolean):                        print stats after execution
[32m-graph[0m (boolean):                        print graph after execution
[32m-k[0m (boolean):                            enable keyboard interaction from command line
[32m-r[0m (boolean):                            enable reports
[32m-seps[0m (string, default: [1m:=#,!@[0m):         set the default character sets used to seperate various arguments
- the first char is used to seperate argument names
- the second char, if present, is used to seperate names and values
- the third char, if present, is used to seperate fragments for pid sources
- the fourth char, if present, is used for list separators ([3msourceIDs[0m, [3mgfreg[0m, ...)
- the fifth char, if present, is used for boolean negation
- the sixth char, if present, is used for LINK directives (see [filters help (-h doc)](filters_general))
[32m-i[0m [32m-src[0m (string):                        specify an input file - see [filters help (-h doc)](filters_general)
[32m-o[0m [32m-dst[0m (string):                        specify an output file - see [filters help (-h doc)](filters_general)
[32m-h[0m [32m-help[0m -ha -hx -hh (string):           print help. Use [33m[3mhelp[0m/[33m[3m-h[0m for basic options, [33m[3m-ha[0m for advanced options, [33m[3m-hx[0m for expert options and [33m[3m-hh[0m for all. String parameter can be:
	* [33mempty[0m: prints command line options help
	* [33mdoc[0m: prints the general filter info
	* [33malias[0m: prints the gpac alias syntax
	* [33mlog[0m: prints the log system help
	* [33mcore[0m: prints the supported libgpac core options. Use -ha/-hx/-hh for advanced/expert options
	* [33mcfg[0m: prints the GPAC configuration help
	* [33mmodules[0m: prints available modules
	* [33mfilters[0m: prints name of all available filters
	* [33mfilters:*[0m: prints name of all available filters, including meta filters
	* [33mcodecs[0m: prints the supported builtin codecs
	* [33mprops[0m: prints the supported builtin pid properties
	* [33mlinks[0m: prints possible connections between each supported filters.
	* [33mlinks FNAME[0m: prints sources and sinks for filter [33m[3mFNAME[0m
	* [33mFNAME[0m: prints filter FNAME info (multiple FNAME can be given). For meta-filters, use FNAME:INST, eg ffavin:avfoundation. Use * to print info on all filters (warning, big output!), *:* to print info on all filters including meta filter instances (warning, big big output!). By default only basic filter options and description are shown. Use -ha to show advanced options and filter IO capabilities, -hx for expert options, -hh for all options and filter capbilities
[32m-p[0m (string):                             use indicated profile for the global GPAC config. If not found, config file is created. If a file path is indicated, tries to load profile from that file. Otherwise, create a directory of the specified name and store new config there
[32m-alias[0m (string):                         assign a new alias or remove an alias. Can be specified several times. See [alias usage (-h alias)](#using-aliases)
[32m-aliasdoc[0m (string):                      assign documentation for a given alias (optionnal). Can be specified several times
[32m-uncache[0m (boolean):                      revert all items in GPAC cache directory to their original name and server path
[32m-wc[0m (boolean):                           write all core options in the config file unless already set
[32m-we[0m (boolean):                           write all file extensions in the config file unless already set (usefull to change some default file extensions)
[32m-wf[0m (boolean):                           write all filter options in the config file unless already set
[32m-wfx[0m (boolean):                          write all filter options and all meta filter arguments in the config file unless already set (large config file !)
[32m-dbg-edges[0m (boolean):                    log edges status in filter graph before dijkstra resolution (for debug). Edges are logged as edge_source(status, weight, src_cap_idx, dst_cap_idx)
[32m-no-block[0m (boolean):                     disable blocking mode of filters
[32m-no-reg[0m (boolean):                       disable regulation (no sleep) in session
[32m-no-reassign[0m (boolean):                  disable source filter reassignment in pid graph resolution
[32m-sched[0m (Enum, default: [1mfree[0m):            set scheduler mode
	* [33mfree[0m: lock-free queues except for task list (default)
	* [33mlock[0m: mutexes for queues when several threads
	* [33mfreex[0m: lock-free queues including for task lists (experimental)
	* [33mflock[0m: mutexes for queues even when no thread (debug mode)
	* [33mdirect[0m: no threads and direct dispatch of tasks whenever possible (debug mode)
[32m-max-chain[0m (int, default: [1m6[0m):            set maximum chain length when resolving filter links. Default value covers for [3m[ in -> ] demux -> reframe -> decode -> encode -> reframe -> mux [ -> out][0m. Filter chains loaded for adaptation (eg pixel format change) are loaded after the link resolution. Setting the value to 0 disables dynamic link resolution. You will have to specify the entire chain manually
[32m-max-sleep[0m (int, default: [1m50[0m):           set maximum sleep time slot in milliseconds when regulation is enabled
[32m-threads[0m (int):                          set N extra thread for the session. -1 means use all available cores
[32m-no-probe[0m (boolean):                     disable data probing on sources and relies on extension (faster load but more error-prone)
[32m-blacklist[0m (string):                     blacklist the filters listed in the given string (comma-seperated list)
[32m-no-graph-cache[0m (boolean):               disable internal caching of filter graph connections. If disabled, the graph will be recomputed at each link resolution (less memory ungry but slower)
# Using Aliases
The gpac command line can become quite complex when many sources or filters are used. In order to simplify this, an alias system is provided.  
  
To assign an alias, use the syntax `gpac -alias="NAME VALUE"`.  
* `NAME`: shall be a single string, with no space.  
* `VALUE`: the list of argument this alias replaces. If not set, the alias is destroyed  
  
When parsing arguments, the alias will be replace by its value.  
Example
```
gpac -alias="output aout vout"
```  
This allows later playback using `gpac -i src.mp4 output`  
  
Aliases can use arguments from the command line. The allowed syntaxes are:  
* `@{a}`: replaced by the value of the argument with index `a` after the alias  
* `@{a,b}`: replaced by the value of the arguments with index `a` and `b`  
* `@{a:b}`: replaced by the value of the arguments between index `a` and `b`  
* `@{-a,b}`: replaced by the value of the arguments with index `a` and `b`, inserting a list separator (comma by default) between them  
* `@{-a:b}`: replaced by the value of the arguments between index `a` and `b`, inserting a list separator (comma by default) between them  
* `@{+a,b}`: clones the alias for each value listed, replacing in each clone with the corresponding argument  
* `@{+a:b}`: clones the alias for each value listed, replacing in each clone with the corresponding argument  
  
The specified index can be:  
* forward index: a strictly positive integer, 1 being the first argument after the alias  
* backward index: the value 'n' (or 'N') to indicate the last argument on the command line. This can be followed by `-x` to rewind arguments (eg `@{n-1}` is the before last argument)  
  
Arguments not used by any aliases are kept on the command line, other ones are removed  
  
Example
```
-alias="foo src=@{N} dst=test.mp4"
```  
The command `gpac foo f1 f2` expands to `gpac src=f2 dst=test.mp4 f1`  
Example
```
-alias="list: inspect src=@{+:N}"
```  
The command `gpac list f1 f2 f3` expands to `gpac inspect src=f1 src=f2 src=f3`  
Example
```
-alias="list inspect src=@{+2:N}"
```  
The command `gpac list f1 f2 f3` expands to `gpac inspect src=f2 src=f3 f1`  
Example
```
-alias="plist aout vout flist:srcs=@{-:N}"
```  
The command `gpac plist f1 f2 f3` expands to `gpac aout vout plist:srcs="f1,f2,f3"`    
  
Alias documentation can be set using `gpac -aliasdoc="NAME VALUE"`, with `NAME` the alias name and `VALUE` the documentation.  
Alias documentation will then appear in gpac help.  
  
