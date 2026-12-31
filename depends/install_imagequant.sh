#!/bin/bash
# install libimagequant

archive=libimagequant-4.0.4

./download-and-extract.sh $archive https://raw.githubusercontent.com/python-pillow/pillow-depends/f4da4a59b0342dd732f67537b97423e4eb0ee91c/$archive.tar.gz

pushd $archive/imagequant-sys

cargo install cargo-c
cargo cinstall --prefix=/usr --destdir=.
sudo cp usr/lib/libimagequant.so* /usr/lib/
sudo cp usr/include/libimagequant.h /usr/include/

popd
