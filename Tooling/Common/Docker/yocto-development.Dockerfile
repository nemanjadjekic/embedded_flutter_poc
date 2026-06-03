FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install common Yocto/OpenEmbedded host dependencies (good baseline)
RUN apt-get update -y && \
        apt-get install -qqy --no-install-recommends \
        bc \
        build-essential \
        bzip2 \
        ca-certificates \
        chrpath \
        clang \
        cmake \
        cpio \
        curl \
        debianutils \
        diffstat \
        file \
        gawk \
        gcc \
        git \
        iputils-ping \
        libegl1-mesa \
        libgtk-3-dev \
        libelf-dev \
        liblz4-tool \
        libsdl1.2-dev \
        libssl-dev \
        locales \
        lz4 \
        mesa-common-dev \
        ninja-build \
        openssh-server \
        pkg-config \
        python3 \
        python3-git \
        python3-jinja2 \
        python3-pexpect \
        python3-pip \
        rsync \
        socat \
        sudo \
        texinfo \
        unzip \
        vim \
        wget \
        xterm \
        xz-utils \
        zstd 

# Locale (prevents various build/tools locale warnings)
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

RUN groupadd teampoc && \
    useradd -m -g teampoc -s /bin/bash teampoc

RUN apt-get update && apt-get install -y sudo && \
    echo "teampoc ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

# -----------------------------
# Flutter SDK in /opt (root-owned install phase)
# -----------------------------
ENV FLUTTER_HOME=/opt/flutter
ENV PUB_CACHE=/opt/pub-cache
ENV PATH=$FLUTTER_HOME/bin:$PATH

RUN mkdir -p /opt/flutter /opt/pub-cache

RUN git clone --depth 1 -b stable https://github.com/flutter/flutter.git /opt/flutter

# Fix ownership so builder can use it
RUN chown -R teampoc:teampoc /opt/flutter /opt/pub-cache

USER teampoc

CMD ["/bin/bash"]
