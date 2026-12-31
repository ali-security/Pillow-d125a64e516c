# Seal: multibuild's docker_build_wrap.sh sources /io/env_vars.sh inside the
# manylinux/musllinux build container before config.sh. seal-build.yml copies this
# file there. It only repairs what the 2022 images can no longer reach; the build
# itself is pillow-wheels@9.3.0's config.sh, unchanged.

# CentOS 7 (manylinux2014) is EOL: mirrorlist.centos.org is gone, point yum at the
# vault so multibuild's `yum install cmake` (get_modern_cmake) still resolves.
if ls /etc/yum.repos.d/CentOS-*.repo > /dev/null 2>&1; then
    sed -i 's/^mirrorlist/#mirrorlist/; s|^#\?baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|' /etc/yum.repos.d/CentOS-*.repo
    if [ "$(uname -m)" == "aarch64" ]; then
        # the vault has no aarch64 SCLo tree; devtoolset is already in the image
        for repo in /etc/yum.repos.d/CentOS-SCLo-*.repo; do
            if [ -f "$repo" ]; then sed -i 's/enabled=1/enabled=0/' "$repo"; fi
        done
    fi
fi

# AlmaLinux 8 (manylinux_2_28) rotated its RPM signing key in 2024; the 2022 image
# only trusts the old one, so yum refuses current packages without this.
if [ -f /etc/almalinux-release ]; then
    rpm --import https://repo.almalinux.org/almalinux/RPM-GPG-KEY-AlmaLinux
fi

# Resolve every pip install in the container (PyPy's pip/setuptools/wheel
# bootstrap, BUILD_DEPENDS) as of the release day.
export PIP_INDEX_URL="https://:2022-10-29T12:00:00Z@time-machines-pypi.sealsecurity.io/"

# libjpeg-turbo's CMake stamps its build date into the library ("build YYYYMMDD"),
# which changes its bytes and so auditwheel's hashed file name; CMake takes that
# date from SOURCE_DATE_EPOCH. The release wheels were built on 2022-10-29 (UTC).
export SOURCE_DATE_EPOCH=1667001600
