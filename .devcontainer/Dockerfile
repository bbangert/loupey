FROM ubuntu:26.04

# Avoid prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8

# Install system dependencies
#   libhidapi-* / libusb-1.0-*: the `hid` NIF (Stream Deck driver) builds
#     against hidapi-hidraw via pkg-config
#   fontconfig / fonts-dejavu-core: text layers in Loupey.Graphics.Renderer
#   sqlite3: poke loupey_dev.db by hand
RUN apt-get update && apt-get install -y \
    build-essential \
    automake \
    autoconf \
    git \
    curl \
    wget \
    unzip \
    ca-certificates \
    pkg-config \
    libssl-dev \
    libncurses5-dev \
    libhidapi-dev \
    libhidapi-hidraw0 \
    libusb-1.0-0 \
    libusb-1.0-0-dev \
    fontconfig \
    fonts-dejavu-core \
    inotify-tools \
    sqlite3 \
    ripgrep \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# dialout owns the Loupedeck's /dev/ttyACM* inside the image; the host's own
# dialout GID is added at run time (see runArgs in devcontainer.json).
RUN id ubuntu &>/dev/null || useradd -m -s /bin/bash ubuntu \
    && usermod -aG dialout ubuntu \
    && mkdir -p /workspaces && chown ubuntu:ubuntu /workspaces

USER ubuntu

# Install mise
RUN curl https://mise.run | sh
ENV PATH="/home/ubuntu/.local/bin:${PATH}"

RUN mise settings set experimental true

WORKDIR /workspaces
