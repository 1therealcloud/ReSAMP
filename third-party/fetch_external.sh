#!/bin/sh
# fetches the audio libraries' sources into third-party/external (git-ignored), which ogg.vcxproj, vorbis.vcxproj and
# miniaudio.vcxproj build from
set -e
cd "$(dirname "$0")"
mkdir -p external/miniaudio external/dr_libs
cd external

MINIAUDIO=https://raw.githubusercontent.com/mackron/miniaudio/0.11.26
DR_LIBS=https://raw.githubusercontent.com/mackron/dr_libs/master
for f in miniaudio.h miniaudio.c LICENSE; do curl -sfL -o miniaudio/$f $MINIAUDIO/$f; done
for f in dr_mp3.h dr_flac.h dr_wav.h LICENSE; do curl -sfL -o dr_libs/$f $DR_LIBS/$f; done

curl -sfLO https://downloads.xiph.org/releases/ogg/libogg-1.3.5.tar.gz
curl -sfLO https://downloads.xiph.org/releases/vorbis/libvorbis-1.3.7.tar.gz
tar xzf libogg-1.3.5.tar.gz
tar xzf libvorbis-1.3.7.tar.gz

curl -sfLO https://github.com/libsdl-org/SDL/releases/download/release-3.2.30/SDL3-3.2.30.tar.gz
tar xzf SDL3-3.2.30.tar.gz
rm -rf SDL3
mv SDL3-3.2.30 SDL3

# iconv.vcxproj takes its msvc config.h, iconv.h and localcharset.h from third-party/iconv_msvc
curl -sfLO https://ftp.gnu.org/pub/gnu/libiconv/libiconv-1.18.tar.gz
tar xzf libiconv-1.18.tar.gz
