#!/bin/bash

set -e

brew install libtiff libjpeg openjpeg libimagequant webp little-cms2 freetype openblas libraqm

# Seal: setup-python's bundled pip (26.x) dropped `pip install --global-option`,
# which the Makefile's install-coverage uses; use the release-day pip
python3 -m pip install pip==22.3
PYTHONOPTIMIZE=0 python3 -m pip install cffi
python3 -m pip install coverage
python3 -m pip install defusedxml
python3 -m pip install olefile
python3 -m pip install -U pytest
python3 -m pip install -U pytest-cov
python3 -m pip install -U pytest-timeout
python3 -m pip install pyroma

# Seal: Homebrew lives in /opt/homebrew on the arm64 runner
echo -e "[openblas]\nlibraries = openblas\nlibrary_dirs = $(brew --prefix openblas)/lib" >> ~/.numpy-site.cfg
python3 -m pip install numpy

# extra test images
pushd depends && ./install_extra_test_images.sh && popd
