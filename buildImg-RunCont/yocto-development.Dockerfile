FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install common Yocto/OpenEmbedded host dependencies (good baseline)
RUN     apt-get update -y && \
        apt-get install -qqy --no-install-recommends \
        build-essential \
        chrpath \
        cpio \
        debianutils \
        diffstat \
        file \
        gawk \
        gcc \
        git \
        iputils-ping \
        libegl1-mesa \
        liblz4-tool \
        libsdl1.2-dev \
        locales \
        lz4 \
        mesa-common-dev \
        python3 \
        python3-git \
        python3-jinja2 \
        python3-pexpect \
        python3-pip \
        socat \
        texinfo \
        unzip \
        wget \
        xterm \
        xz-utils \
        zstd 

# Locale (prevents various build/tools locale warnings)
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Create a non-root user for builds
RUN useradd -m -s /bin/bash yocto

USER yocto

CMD ["/bin/bash"]
