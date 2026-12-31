#!/bin/bash
# install openjpeg

archive=openjpeg-2.5.0

./download-and-extract.sh $archive https://raw.githubusercontent.com/python-pillow/pillow-depends/f4da4a59b0342dd732f67537b97423e4eb0ee91c/$archive.tar.gz

pushd $archive

cmake -DCMAKE_INSTALL_PREFIX=/usr . && make -j4 && sudo make -j4 install

popd
