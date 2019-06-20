#!/bin/sh

cd Filters
gpac -genmd
cd ../MP4Box
MP4Box -genmd
cd ../MP4Client
MP4Client -genmd
cd ..

