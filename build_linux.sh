#!/bin/bash

set -euxo pipefail;

TARGET="qKiisu"
BUILDDIR="build"
APPDIR_PREFIX="$PWD/$BUILDDIR/AppDir/usr"

LIBWAYLAND_EXCLUDE="libwayland*"
LIBXCB_EXCLUDE="libxcb*"
LIBXKB_EXCLUDE="libxkb*"
LIBX11_EXCLUDE="libX*"

export OUTPUT="$TARGET-x86_64.AppImage"

mkdir -p "$BUILDDIR" && cd "$BUILDDIR"

qmake "../$TARGET.pro" -spec linux-g++ "CONFIG+=release qtquickcompiler" PREFIX="$APPDIR_PREFIX"
make qmake_all
make -j"$(nproc)"
make install

echo "Done building"

export QML_SOURCES_PATHS="$PWD/../application"
# linuxdeploy's bundled strip is too old for binaries with .relr.dyn (Fedora Qt) and fails the qt plugin
export NO_STRIP=1

linuxdeploy --appdir=AppDir -o appimage --plugin qt \
    --custom-apprun="../installer-assets/appimage/AppRun" \
    --exclude-library="$LIBWAYLAND_EXCLUDE" \
    --exclude-library="$LIBXCB_EXCLUDE" \
    --exclude-library="$LIBXKB_EXCLUDE" \
    --exclude-library="$LIBX11_EXCLUDE"
