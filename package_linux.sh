#!/usr/bin/env sh
set -euxo pipefail;

mkdir -p dist
cd dist
wget -N https://github.com/linuxdeploy/linuxdeploy/releases/download/continuous/linuxdeploy-x86_64.AppImage
chmod +x linuxdeploy-x86_64.AppImage
./linuxdeploy-x86_64.AppImage --appdir ../build/AppDir --output appimage
