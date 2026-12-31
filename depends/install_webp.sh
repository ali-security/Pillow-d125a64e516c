#!/bin/bash
# install webp

archive=libwebp-1.2.4

./download-and-extract.sh $archive https://raw.githubusercontent.com/python-pillow/pillow-depends/f4da4a59b0342dd732f67537b97423e4eb0ee91c/$archive.tar.gz

pushd $archive

./configure --prefix=/usr --enable-libwebpmux --enable-libwebpdemux && make -j4 && sudo make -j4 install

popd
