# Foreword

For version 0.9.0, GPAC has undergone a major rearchitecture of its core, the first one in 15 years !
The rearchitecture was done with the following goals:
- keep [MP4Client](MP4Client) and [MP4Box](MP4Box-Introduction) unchanged: old command line will behave the same
- keep MP4Box outputs unchanged: old command line will provide the same binary output when activating the `-for-test` option.
- get rid of all duplicated functionalities in MP4Box and MP4Client (code duplication of most MP4Box importers / MP4Client input plugin)
- be generic enough so that new applications can be build directly from command line rather than developing new applications using libgpac.
- better handling of the documentation, which was not unified between MP4Client and MP4Box  


This was a long process (almost 2 years) resulting in 
- addition of a filter-base architecture, used by MP4Client and MP4Box.
- moving all decoders and demuxer plugins of MP4Client and most of MP4Box import/export code as filters for this new architecture, 
- removal of MP42TS and DashCast apps
- addition of a new application [gpac](gpac_general) whose only purpose is to create filter chains
- removal of MP42TS and DashCast apps
- additions of a bunch of filters, __including encoders !__
- deprecation of some features (widget management, MSE draft implementation for SVG media, UPnP, TEMI player support). Some of these features might find their way back in on day. 


Our long history of interacting with MP4Box users has shown us that people always find unexpected ways to use MP4Box, and sometimes cannot achieve their goal only because of some hardcoded code path in GPAC. From this observation, we decided to move to a filter-base architecture and give users the possibility to build filter chains using any of the filters in GPAC: we no longer want to provide you with out-of-the box applications for a given set of tasks, but rather give you all the tools to assemble your own application.

# Filter Design Principles 
 



   