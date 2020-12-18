[**HOME**](Home) » [**MP4Box**](MP4Box) » Meta and HEIF/IFF<!-- automatically generated - do not edit, patch gpac/applications/mp4box/main.c -->

# Meta and HEIF Options  
  
IsoMedia files can be used as generic meta-data containers, for examples storing XML information and sample images for a movie. The resulting file may not always contain a movie as is the case with some HEIF files or MPEG-21 files.  
    
These information can be stored at the file root level, as is the case for HEIF/IFF and MPEG-21 file formats, or at the moovie or track level for a regular movie.    
    
<a id="set-meta">__-set-meta__</a>  `ABCD[:tk=tkID]` (string): set meta box type, with `ABCD` the four char meta type (NULL or 0 to remove meta)  
* tk not set: use root (file) meta  
* tkID == 0: use moov meta  
* tkID != 0: use meta of given track  
  
<a id="add-item">__-add-item__</a> (string): add resource to meta, with parameter syntax `file_path[:opt1:optN]`  
* file_path `this` or `self`: item is the file itself  
* tk=tkID: meta location (file, moov, track)  
* name=str: item name  
* type=itype: item 4cc type (not needed if mime is provided)  
* mime=mtype: item mime type  
* encoding=enctype: item content-encoding type  
* id=ID: item ID  
* ref=4cc,id: reference of type 4cc to an other item (can be set multiple times)  
* group=id,type: indicate the id and type of an alternate group for this item  
  
<a id="add-image">__-add-image__</a> (string): add the given file as HEIF image item, with parameter syntax `file_path[:opt1:optN]`. If `filepath` is omitted, source is the input MP4 file  
* name, id, ref: see [-add-item](#add-item)  
* primary: indicate that this item should be the primary item  
* time=t[-e][/i]: use the next sync sample after time t (float, in sec, default 0). A negative time imports ALL intra frames as items  
 - If `e` is set (float, in sec), import all sync samples between `t`and `e`  
 - If `i` is set (float, in sec), sets time increment between samples to import  
* split_tiles: for an HEVC tiled image, each tile is stored as a separate item  
* image-size=wxh: force setting the image size and ignoring the bitstream info, used for grid images also  
* rotation=a: set the rotation angle for this image to 90*a degrees anti-clockwise  
* mirror-axis=axis: set the mirror axis: vertical, horizontal  
* clap=Wn,Wd,Hn,Hd,HOn,HOd,VOn,VOd: see track clap  
* hidden: indicate that this image item should be hidden  
* icc_path: path to icc data to add as color info  
* alpha: indicate that the image is an alpha image (should use ref=auxl also)  
* tk=tkID: indicate the track ID of the source sample. If 0, uses the first video track in the file  
* samp=N: indicate the sample number of the source sample  
* ref: do not copy the data but refer to the final sample location  
* agrid[=AR]: creates an automatic grid from the image items present in the file, in their declaration order. The grid will __try to__ have `AR` aspect ratio if specified (float), or the aspect ratio of the source otherwise. The grid will be the primary item and all other images will be hidden  
- any other options will be passed as options to the media importer, see [-add](#add)  
  
<a id="add-image-grid">__-add-image-grid__</a> (string): create an image grid item, with parameter syntax `grid[:opt1:optN]`  
* image-grid-size=rxc: set the number of rows and colums of the grid  
- any other options from [-add-image](#add-image) can be used  
  
  
<a id="rem-item">__-rem-item__</a>  `item_ID[:tk=tkID]` (string): remove resource from meta  
<a id="set-primary">__-set-primary__</a>  `item_ID[:tk=tkID]` (string): set item as primary for meta  
<a id="set-xml">__-set-xml__</a>  `xml_file_path[:tk=tkID][:binary]` (string): set meta XML data  
<a id="rem-xml">__-rem-xml__</a>  `[tk=tkID]` (string): remove meta XML data  
<a id="dump-xml">__-dump-xml__</a>  `file_path[:tk=tkID]` (string): dump meta XML to file  
<a id="dump-item">__-dump-item__</a>  `item_ID[:tk=tkID][:path=fileName]` (string): dump item to file  
<a id="package">__-package__</a> (string): package input XML file into an ISO container, all media referenced except hyperlinks are added to file  
<a id="package">__-package__</a> (string): package input XML file into an MPEG-U widget with ISO container, all files contained in the current folder are added to the widget package  
