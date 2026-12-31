#!/usr/bin/env bash
# install raqm


archive=libraqm-0.9.0

./download-and-extract.sh $archive https://raw.githubusercontent.com/python-pillow/pillow-depends/f4da4a59b0342dd732f67537b97423e4eb0ee91c/$archive.tar.gz

pushd $archive

meson build --prefix=/usr && sudo ninja -C build install

popd

