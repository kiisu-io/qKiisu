#!/usr/bin/env bash
set -euxo pipefail;

mkdir -p dist
cd dist
wget -N https://github.com/linuxdeploy/linuxdeploy/releases/download/continuous/linuxdeploy-x86_64.AppImage
wget -N https://github.com/linuxdeploy/linuxdeploy-plugin-qt/releases/download/continuous/linuxdeploy-plugin-qt-x86_64.AppImage
chmod +x linuxdeploy-x86_64.AppImage linuxdeploy-plugin-qt-x86_64.AppImage

export QML_SOURCES_PATHS="$PWD/../application"
# linuxdeploy's bundled strip is too old for binaries with .relr.dyn (Fedora Qt) and fails the qt plugin
export NO_STRIP=1

./linuxdeploy-x86_64.AppImage --appdir ../build/AppDir --output appimage --plugin qt \
    --custom-apprun="../installer-assets/appimage/AppRun" \
    --exclude-library="libwayland*" \
    --exclude-library="libxcb*" \
    --exclude-library="libxkb*" \
    --exclude-library="libX*"
