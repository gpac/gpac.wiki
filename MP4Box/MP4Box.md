[**HOME**](Home) » MP4Box Introduction

# Overview

The multimedia packager available in GPAC is called MP4Box. It can be used for performing various manipulations on multimedia files like AVI, MPG, MPEG-2 TS, but mostly on ISO media files (e.g. MP4, 3GP).

For detailed information on MP4Box options, check the _Command-line Help_ links.

In short, MP4Box can be used for:

*   manipulating ISO files like MP4, 3GP: adding, removing, multiplexing audio, video and presentation data (including subtitles) from different sources and in different formats,
*   encoding/decoding presentation languages like MPEG-4 XMT or W3C SVG into/from binary formats like MPEG-4 BIFS or LASeR,
*   performing encryption of streams
*   attaching metadata to individual streams or to the whole ISO file to produce MPEG-21 compliant or hybrid MPEG-4/MPEG-21 files
*   editing/packaging of HEIF image files
*   preparation of [[HTTP Adaptive Streaming|DASH Introduction]] content,
*   packaging and tagging the result for streaming, download and playback on different devices (e.g. phones, tablets) or for different software (e.g. iTunes).

The command-line documentation available in this subsection is based on GPAC 0.9.0; this documentation is automatically generated from the source tree on a daily basis.

This page only lists very basic but common usage of MP4Box. For more information, check:
* the command-line documentation
* the GPAC [test suite](https://github.com/gpac/testsuite)

# Content Packaging

MP4Box can be used to repackage existing content to compliant ISO Media Files (MP4, 3GP, 3G2, OMA DCF). Note however that MP4Box prior to 0.9.0 does NOT re-encode audio, video and still image content, external tools shall be used for this purpose. With MP4Box 0.9.0 or above, MP4Box can be used in combination with encoding filters to [transcode the content](mp4box-filters).

*   Remove specific track/streams from an MP4 file (this removes the third and fourth streams):

    <pre>MP4Box -rem 3 -rem 4 file.mp4</pre>

*   Transforming a DivX file to an MP4 file:

    <pre>MP4Box -add file.avi new_file.mp4</pre>

*   Adding a secondary audio track to the previous file:

    <pre>MP4Box -add audio2.mp3 new_file.mp4</pre>

*   MP4Box can import only parts or specific media from an existing container. To get the supported media that can be imported from a container:

    <pre>MP4Box -info file.avi
    MP4Box -info file.mpg
    MP4Box -info file.ts</pre>

*   To add a single media from a container:

    <pre>MP4Box -add file.mpg#audio new_file.mp4</pre>

*   To add a specific duration of a media from a container:

    <pre>MP4Box -add file.mpg#audio:dur=10 new_file.mp4</pre>

*   To adjust/correct a video stream with an incorrect aspect ratio (DAR = SAR x PAR):

    <pre>MP4Box -par 1=4:3 file.mp4</pre>

*   To replace the label on an audio or subtitle track (uses udta "name" atom, shown by players like vlc):

    <pre>MP4Box -udta 3:type=name -udta 3:type=name:str="Director Commentary" file.mp4</pre>

# Delivery Setup

MP4Box can be used to prepare files for different delivery protocols, mainly HTTP downloading or RTP streaming.

*   To prepare a file for simple progressive HTTP download, the following instruction will interleave file data by chunks of 500 milliseconds in order to enable playback while downloading the file (HTTP FastStart):

    <pre>MP4Box -inter 500 file.mp4</pre>

*   To prepare for RTP, the following instruction will create RTP hint tracks for the file. This enables classic streaming servers like DarwinStreamingServer or QuickTime Streaming Server to deliver the file through RTSP/RTP:

    <pre class="">MP4Box -hint file.mp4</pre>

*   To prepare for adaptive streaming (MPEG-DASH), the following instruction will create the DASH manifest and associated files. For more information on DASH see [[this page|DASH Support in MP4Box]]:

    <pre class="">MP4Box -dash 1000 file.mp4</pre>

# Scene Transcoding

MP4Box can be used to encode MPEG-4 scene descriptions BIFS and LASeR and to decode MPEG-4 scene descriptions BIFS and LASeR.

*   To encode an existing description:

    <pre>MP4Box -mp4 scene.bt
    MP4Box -mp4 scene.xmt
    MP4Box -mp4 scene.wrl
    MP4Box -mp4 file.svg</pre>

    Note that MP4Box will do its best to encode VRML/X3D to MPEG-4, but that not all tools from X3D or VRML extensions are supported in MPEG-4.

*   To decode an existing BIFS track to a BIFS Text format (VRML-like format)description:

    <pre>MP4Box -bt file.mp4</pre>

*   To decode an existing BIFS track to XMT-A format:

    <pre>MP4Box -xmt file.mp4</pre>

*   To decode an existing LASeR track to an XSR format (SAF+LASeR Markup Language) description:

    <pre>MP4Box -lsr file.mp4</pre>

*   To decode the first sample of an existing LASeR track to an SVG file:

    <pre>MP4Box -svg file.mp4</pre>
