[**HOME**](Home) » [**MP4Box**](MP4Box) » Meta and HEIF/IFF<!-- automatically generated - do not edit, patch gpac/applications/mp4box/main.c -->

# Extracting Options  
  
MP4Box can be used to extract media tracks from MP4 files. If you need to convert these tracks however, please check the [filters doc](Filters).  
    
Options:  
<a id="raw">__-raw__</a> (string):       extract given track in raw format when supported. Use `ID:output=FileName` to set output file name  
<a id="raws">__-raws__</a> (string):     extract each sample of the given track to a file. Use `ID:N`to extract the Nth sample  
<a id="nhnt">__-nhnt__</a> (int):        extract given track to [NHNT](nhntr) format  
<a id="nhml">__-nhml__</a> (string):     extract given track to [NHML](nhmlr) format. Use `ID:full` for full NHML dump  
<a id="webvtt-raw">__-webvtt-raw__</a> (string): extract given track as raw media in WebVTT as metadata. Use `ID:embedded` to include media data in the WebVTT file  
<a id="single">__-single__</a> (int):    extract given track to a new mp4 file  
<a id="six">__-six__</a> (int):          extract given track as raw media in __experimental__ XML streaming instructions  
<a id="avi">__-avi__</a> (int):          extract given track to an avi file  
<a id="avi">__-avi__</a> (int):          same as [-raw](#raw) but defaults to QCP file for EVRC/SMV  
<a id="aviraw">__-aviraw__</a> (string, values: _video|audio_): extract AVI track in raw format; parameter can be `video`, `audio`or `audioN`  
<a id="saf">__-saf__</a> (boolean):      remux file to SAF multiplex  
<a id="dvbhdemux">__-dvbhdemux__</a> (boolean): demux DVB-H file into IP Datagrams sent on the network  
<a id="raw-layer">__-raw-layer__</a> (int): same as [-raw](#raw) but skips SVC/MVC/LHVC extractors when extracting  
<a id="diod">__-diod__</a> (boolean):    extract file IOD in raw format  

# Meta and HEIF Options  
  
IsoMedia files can be used as generic meta-data containers, for examples storing XML information and sample images for a movie. The resulting file may not always contain a movie as is the case with some HEIF files or MPEG-21 files.  
    
These information can be stored at the file root level, as is the case for MPEG-21 file format, or at the moovie or track level for a regular movie.<a id="set-meta">__-set-meta__</a>  `ABCD[:tk=ID]` (string): set meta box type, with `ABCD` the four char meta type (NULL or 0 to remove meta)  
* tk not set: use root (file) meta  
* ID == 0: use moov meta  
* ID != 0: use meta of given track  
  
<a id="add-items">__-add-items__</a> (string): add resource to meta, with parameter syntax `file_path[:opt1:optN]`  
* file_path `this` or `self`: item is the file itself  
* tk=ID: meta location (file, moov, track)  
* name=str: item name  
* type=itype: item 4cc type (not needed if mime is provided)  
* mime=mtype: item mime type  
* encoding=enctype: item content-encoding type  
* id=ID: item ID  
* ref=4cc,id: reference of type 4cc to an other item  
  
<a id="add-image">__-add-image__</a> (string): add the given file (with parameters) as HEIF image item. Same syntax as [-add-item](#add-item)  
* name=str: see [-add-item](#add-item)  
* id=id: see [-add-item](#add-item)  
* ref=4cc, id: see [-add-item](#add-item)  
* primary: indicate that this item should be the primary item.  
* time=t: use the next sync sample after time t (float, in sec, default 0)  
* split_tiles: for an HEVC tiled image, each tile is stored as a separate item  
* rotation=a: set the rotation angle for this image to 90*a degrees anti-clockwise.  
* hidden: indicate that this image item should be hidden.  
* icc_path: path to icc to add as colr.  
* alpha: indicate that the image is an alpha image (should use ref=auxl also)  
  
<a id="rem-item">__-rem-item__</a>  `item_ID[:tk=ID]` (string): remove resource from meta  
<a id="set-primary">__-set-primary__</a>  `item_ID[:tk=ID]` (string): set item as primary for meta  
<a id="set-xml">__-set-xml__</a>  `xml_file_path[:tk=ID][:binary]` (string): set meta XML data  
<a id="rem-xml">__-rem-xml__</a>  `[tk=ID]` (string): remove meta XML data  
<a id="dump-xml">__-dump-xml__</a>  `file_path[:tk=ID]` (string): dump meta XML to file  
<a id="dump-item">__-dump-item__</a>  `item_ID[:tk=ID][:path=fileName]` (string): dump item to file  
<a id="package">__-package__</a> (string): package input XML file into an ISO container, all media referenced except hyperlinks are added to file  
<a id="package">__-package__</a> (string): package input XML file into an MPEG-U widget with ISO container, all files contained in the current folder are added to the widget package  
