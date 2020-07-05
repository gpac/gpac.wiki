[**HOME**](Home) » [**HOWTOs**](howtos) » Filters One-liners


# Foreword

This page contains one-liners illustarting the many possibilities of GPAC filters architecture. For a more detailed information, it is highly recommended that you read:
- the [general concepts](filters_general) page 
- the [gpac application](gpac_general)  help

To get a better understanding of each command illustraed in this case, it is recomended
- run the same command with `-graph` specified to see the filter graph associated
- read the help of the diffferent filters in this graph using `gpac -h filter_name`

Whenever an option is specified, eg `dest.mp4:foo`, you can get more info and locate the parent filter of this option  using `gpac -h foo`.

The filter session is by default quiet, except for warnings and error reporting. To get information on the session while running, use [-r](gpac_general#r) option. To get more runtime information, use the [log system](core_logs).


_Reminder_
Most filters are never specified at the prompt, they are dynamically loaded during the graph resolution.
GPAC filters can use either:
- global options, eg `--foo`, applying to each instance of any filter defining the `foo` option,
- local options to a given filter and any filters dynamically loaded, eg `:foo`. This is called [argument inheriting](filters_general#arguments-inheriting).  


# Source Inspection

Check if a file is supported and get quick information on the file - _see [filter](inspect), [howto](inspecting)_  
 `gpac -i source inspect`

Check if a file is supported and get all possible media stream states in the file (codec change & co)  - _see [filter](inspect), [howto](inspecting)_  
`gpac -i source inspect:allp`

Dump all packets info of a file from 60 to 80 seconds, listing one stream after the other  - _see_ [inspect](inspect)  
`gpac -i source inspect:deep:start=60:dur=20:interleave=false`

Dump CTS, DTS, random access and size of packets of a file to a log file - _see [filter](inspect), [howto](inspecting)_  
 `gpac -i source inspect:deep:fmt="%dts% %dts% %sap% %size%%lf":log=mylogs.txt`

Analyze packets of a file - _see [filter](inspect), [howto](inspecting)_  
`gpac -i source.264 inspect:deep:analyze`

_Note_ This is similar to (but more complete than) MP4Box [-dnal](mp4box-dump-opts#dnal) option



