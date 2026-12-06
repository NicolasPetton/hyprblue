ARG FEDORA_VERSION=45

# Allow build scripts to be referenced without being copied into the final image
FROM scratch AS ctx
COPY build_files /
COPY system_files /system_files

# Prebuilt, signed NVIDIA open kernel modules from ublue
FROM ghcr.io/ublue-os/akmods-nvidia-open:main-${FEDORA_VERSION} AS nvidia-akmods

# For v4l2loopback for Android connect
FROM ghcr.io/ublue-os/akmods:main-${FEDORA_VERSION} AS common-akmods

# Base Image: ublue's desktop-less Fedora Atomic base
FROM ghcr.io/ublue-os/base-main:${FEDORA_VERSION}

### MODIFICATIONS
## Packages and configuration live in build_files/*.sh, orchestrated by build.sh.

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=bind,from=nvidia-akmods,source=/rpms,target=/tmp/akmods-rpms \
    --mount=type=bind,from=common-akmods,source=/rpms,target=/tmp/akmods-common \
    /ctx/build.sh

### LINTING
## Verify final image and contents are correct.
RUN bootc container lint
