[**HOME**](Home) » [**Filters**](Filters) » ISOBMFF/QT demuxer
<!-- automatically generated - do not edit, patch gpac/applications/gpac/main.c -->

# mp4dmx  
  
Description: ISOBMFF/QT demuxer  
  
When scalable tracks are present in a file, the reader can operate in 3 modes using smode option:  
	* smode=single: resolves all extractors to extract a single bitstream from a scalable set. The highest level is used  
In this mode, there is no enhancement decoder config, only a base one resulting from the merge of the configs  
	* smode=split: all extractors are removed and every track of the scalable set is declared. In this mode, each enhancement track has no base decoder config  
and an enhancement decoder config.  
	* smode=splitx: extractors are kept in the bitstream, and every track of the scalable set is declared. In this mode, each enhancement track has a base decoder config  
 (copied from base) and an enhancement decoder config. This is mostly used for DASHing content.  

__Warning: smode=splitx will result in extractor NAL units still present in the output bitstream, which shall only be true if the output is ISOBMFF based__  
  
  
  

# Options    
  
__src__ (string, no default):            location of source content  
__allt__ (boolean, default: _false_):    load all tracks even if unknown  
	  
__noedit__ (boolean, default: _false_):  do not use edit lists  
__itt__ (boolean, default: _false_):     convert all items of root meta into a single PID  
__itemid__ (boolean, default: _true_):   keep item IDs in PID properties  
__smode__ (enum, default: _split_):      load mode for scalable/tile tracks  
	* split: each track is declared, extractors are removed  
	* splitx: each track is declared, extractors are kept  
	* single: a single track is declared (highest level for scalable, tile base for tiling)  
  
__alltk__ (boolean, default: _false_):   declare all tracks even disabled ones  
__frame_size__ (unsigned int, default: _1024_): frame size for raw audio samples (dispatches frame_size samples per packet)  
__expart__ (boolean, default: _true_):   expose cover art as a dedicated video pid  
__stsd__ (unsigned int, default: _0_):   only extract sample mapped to the given sample desciption index. 0 means no filter  
  
