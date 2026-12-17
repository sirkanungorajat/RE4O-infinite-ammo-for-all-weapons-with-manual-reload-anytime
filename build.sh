#!/usr/bin/env sh
# Builds X3DAudio1_7.dll (32-bit) and the Vortex-ready zip.
# Needs the MinGW-w64 i686 cross compiler:
#   Ubuntu/Debian/WSL:  sudo apt install gcc-mingw-w64-i686 zip
#   Windows (MSYS2):    pacman -S mingw-w64-i686-gcc zip   (run from the "MSYS2 MINGW32" shell, set CC=gcc)
set -e
CC="${CC:-i686-w64-mingw32-gcc}"
VERSION=1.2.0
mkdir -p build
"$CC" -O2 -Wall -Wextra -shared -static-libgcc -s \
    -o build/X3DAudio1_7.dll src/infinite_reserve.c src/exports.def
cp dist/InfiniteReserveAmmo.ini dist/README_InfiniteReserveAmmo.txt build/
(cd build && rm -f "InfiniteReserveAmmo-$VERSION.zip" && \
    zip -q -X "InfiniteReserveAmmo-$VERSION.zip" X3DAudio1_7.dll InfiniteReserveAmmo.ini README_InfiniteReserveAmmo.txt)
echo "Built build/X3DAudio1_7.dll and build/InfiniteReserveAmmo-$VERSION.zip"
