FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install common Yocto/OpenEmbedded host dependencies (good baseline)
RUN apt-get update && apt-get install -y \
    gawk wget git diffstat unzip texinfo \
    gcc build-essential chrpath socat cpio \
    python3 python3-pip python3-pexpect \
    xz-utils debianutils iputils-ping \
    python3-git python3-jinja2 libegl1-mesa \
    libsdl1.2-dev pylint xterm python3-subunit \
    mesa-common-dev zstd liblz4-tool file \
    locales lz4 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Locale (prevents various build/tools locale warnings)
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create a non-root user for builds
RUN useradd -m -s /bin/bash yocto

USER yocto
WORKDIR /home/yocto

CMD ["/bin/bash"]
