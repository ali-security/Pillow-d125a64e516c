#!/bin/bash
# install extra test images

# Seal: GitHub retired its Subversion bridge (svn export of .../trunk/test_images
# no longer works); fetch the same directory from a pillow-depends archive pinned
# to the commit that was main at the 9.3.0 release.
set -e
commit=f4da4a59b0342dd732f67537b97423e4eb0ee91c
curl -fsSL --retry 5 -o pillow-depends.tar.gz https://github.com/python-pillow/pillow-depends/archive/$commit.tar.gz
tar -xzf pillow-depends.tar.gz pillow-depends-$commit/test_images
cp -r pillow-depends-$commit/test_images/* ../Tests/images
rm -rf pillow-depends.tar.gz pillow-depends-$commit
