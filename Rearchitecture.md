# Foreword

For version 0.9.0, GPAC has undergone a major rearchitecture of its core, the first one in 15 years !
The rearchitecture was done with the following goals:
- keep [MP4Client](MP4Client) and [MP4Box](MP4Box-Introduction) unchanged: old command line will behave the same
- keep MP4Box outputs unchanged: old command line will provide the same binary output when activating the `-for-test` option.
- get rid of all duplicated functionalities in MP4Box and MP4Client (code duplication of most MP4Box importers / MP4Client input plugin), deprecate unused code paths.
- be generic enough so that new applications can be build directly from command line rather than developing new applications using libgpac.
- better handling of the documentation, which was not unified between MP4Client and MP4Box  


This was a long process (almost 2 years) resulting in 
- addition of a filter-base architecture, used by MP4Client and MP4Box.
- moving all decoders and demuxer plugins of MP4Client and most of MP4Box import/export code as filters for this new architecture, 
- removal of MP42TS and DashCast apps
- addition of a new application [gpac](gpac_general) whose only purpose is to create filter chains
- removal of MP42TS and DashCast apps
- additions of a bunch of filters, _including encoders !_

