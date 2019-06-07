[**HOME**](Home) » [**Filters**](Filters) » ISOBMFF and QT demuxer
<!-- automatically generated - do not edit, patch gpac/application/gpac/main.c -->

# mp4dmx  
  
Description: ISOBMFF and QT demuxer  
  
When scalable tracks are present in a file, the reader can operate in 3 modes using smode option:  
- smode=single: resolves all extractors to extract a single bitstream from a scalable set. The highest level is used  
In this mode, there is no enhancement decoder config, only a base one resulting from the merge of the configs  
- smode=split: all extractors are removed and every track of the scalable set is declared. In this mode, each enhancement track has no base decoder config  
and an enhancement decoder config.  
- smode=splitx: extractors are kept in the bitstream, and every track of the scalable set is declared. In this mode, each enhancement track has a base decoder config  
 (copied from base) and an enhancement decoder config. This is mostly used for DASHing content.  

__Warning: smode=splitx will result in extractor NAL units still present in the output bitstream, which shall only be true if the output is ISOBMFF based__  
  
  
  
Options (expert):  
__src__ (string):                           location of source content. No default.  
__allt__ (boolean):                         load all tracks even if unknown  
	. Default false.  
__noedit__ (boolean):                       do not use edit lists. Default false.  
__itt__ (boolean):                          (items-to-track) converts all items of root meta into a single PID. Default false.  
__itemid__ (boolean):                       keep item IDs in PID properties. Default true.  
__smode__ (unsigned int):                   load mode for scalable/tile tracks  
- split: each track is declared, extractors are removed  
- splitx: each track is declared, extractors are kept  
- single: a single track is declared (highest level for scalable, tile base for tiling). Default split. Enum: split|splitx|single  
__alltk__ (boolean):                        declare all tracks even disabled ones. Default false.  
__frame_size__ (unsigned int):              frame size for raw audio samples (dispatches frame_size samples per packet). Default 1024.  
__expart__ (boolean):                       expose cover art as a dedicated video pid. Default true.  
__stsd__ (unsigned int):                    only extract sample mapped to the given sample desciption index. 0 means no filter. Default 0.  
__mov__ (pointer):                          pointer to a read/edit ISOBMF file used internally by importers and exporters. No default.  
  
