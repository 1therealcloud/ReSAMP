#!/bin/bash
# the linux build, on the runner for x64 and in a 32-bit debian container for x86 (see workflows/build.yml).
# takes RENDERER, CONFIG, ARCH and OUT, the binaries' folder
set -e

if [ "$ARCH" = x86 ]; then
    CPU=x86-64
    # without sse floats go through the x87, which rounds otherwise
    MACHINE="-m32 -msse2 -mfpmath=sse"
    LAUNCHER="--build-mode=Release --cpu=i386"
    LAUNCHER_DIR=tools/exgui/release/win32
else
    # gl runs on sse4.2 cpus, vulkan wants avx2
    if [ "$RENDERER" = VULKAN ]; then CPU=x86-64-v3; else CPU=x86-64-v2; fi
    MACHINE=
    LAUNCHER="--build-mode=Release64 --cpu=x86_64"
    LAUNCHER_DIR=tools/exgui/release/win64
fi

LTO=ON
case "$CONFIG" in
    Debug) FLAGS="-O0 -g"; LTO=OFF ;;
    Release) FLAGS="-O3 -fno-semantic-interposition -DNDEBUG" ;;
    RelWithDebInfo) FLAGS="-O3 -fno-semantic-interposition -g -DNDEBUG" ;;
    MinSizeRel) FLAGS="-Os -fno-semantic-interposition -DNDEBUG" ;;
esac
FLAGS="$FLAGS $MACHINE -march=$CPU"
NAME=${CONFIG^^}

SUDO=
[ "$(id -u)" = 0 ] || SUDO=sudo
export DEBIAN_FRONTEND=noninteractive
$SUDO apt-get update
$SUDO apt-get install -y g++ cmake git pkg-config ninja-build ccache \
    libcurl4-openssl-dev libfreetype-dev libfontconfig-dev libvorbis-dev \
    libx11-dev libxext-dev libxrandr-dev libxcursor-dev libxi-dev libxss-dev libxtst-dev libxfixes-dev \
    libwayland-dev wayland-protocols libxkbcommon-dev libdecor-0-dev libegl-dev libgl-dev libdrm-dev libgbm-dev \
    libpulse-dev libasound2-dev libpipewire-0.3-dev libdbus-1-dev libibus-1.0-dev libudev-dev \
    lazarus

# in the container the sources are another user's
[ -n "$SUDO" ] || git config --global --add safe.directory '*'

# the distributions have no sdl3 package: the submodule's, static, so the binary needs no libSDL3
cmake -S third-party/SDL -B build/sdl -G Ninja -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_C_FLAGS_RELEASE="-O3 $MACHINE -march=$CPU -DNDEBUG" \
    -DCMAKE_C_COMPILER_LAUNCHER=ccache -DSDL_SHARED=OFF -DSDL_STATIC=ON -DSDL_TEST_LIBRARY=OFF \
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON -DCMAKE_INSTALL_PREFIX="$PWD/build/sdl-install"
cmake --build build/sdl --target install

LINK="-Wl,-O1 -Wl,--gc-sections -Wl,--as-needed"
cmake -S . -B build/ci -G Ninja \
    -DCMAKE_BUILD_TYPE="$CONFIG" \
    -DGTA_RENDERER="$RENDERER" \
    -DCMAKE_C_COMPILER_LAUNCHER=ccache \
    -DCMAKE_CXX_COMPILER_LAUNCHER=ccache \
    -DCMAKE_PREFIX_PATH="$PWD/build/sdl-install" \
    -DCMAKE_INTERPROCEDURAL_OPTIMIZATION=$LTO \
    "-DCMAKE_C_FLAGS_$NAME=$FLAGS" \
    "-DCMAKE_CXX_FLAGS_$NAME=$FLAGS" \
    "-DCMAKE_EXE_LINKER_FLAGS_$NAME=$LINK" \
    "-DCMAKE_MODULE_LINKER_FLAGS_$NAME=$LINK"

# moonloader is x64 only
TARGETS=gta_sa
[ "$ARCH" = x86 ] || TARGETS="gta_sa moonloader"
cmake --build build/ci --target $TARGETS

# setup-lazarus' sourceforge debs don't install on ubuntu, its own lazarus does
mkdir -p $LAUNCHER_DIR
lazbuild $LAUNCHER --os=linux --ws=gtk2 tools/exgui/samp.lpi
cp $LAUNCHER_DIR/samp "$OUT/"

# the symbols go to a .debug next to each binary, which gdb finds through its debuglink
split_symbols()
{
    objcopy --only-keep-debug --compress-debug-sections=zlib "$1" "$2"
    objcopy --strip-debug --add-gnu-debuglink="$2" "$1"
}
cd "$OUT"
case "$CONFIG" in
    Debug | RelWithDebInfo)
        split_symbols gta_sa gta_sa.debug
        [ "$ARCH" = x86 ] || (cd plugins && split_symbols moonloader.so2 moonloader.debug)
        ;;
esac
chmod +x gta_sa
