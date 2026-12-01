FROM ubuntu:24.04

# Avoid prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8

# Install system dependencies. libhidapi-dev / libusb-1.0-0-dev are needed to
# build the `hid` NIF that talks to the Loupedeck device. fontconfig and a
# font package are needed for button-label rendering (Image.Text uses the
# system default font; the base image ships none).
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
    libusb-1.0-0-dev \
    libudev-dev \
    fontconfig \
    fonts-dejavu-core \
    inotify-tools \
    sudo \
    && rm -rf /var/lib/apt/lists/*

RUN id ubuntu &>/dev/null || useradd -m -s /bin/bash ubuntu \
    && mkdir -p /workspaces && chown ubuntu:ubuntu /workspaces

USER ubuntu

# Install mise
RUN curl https://mise.run | sh
ENV PATH="/home/ubuntu/.local/bin:${PATH}"

RUN mise settings set experimental true

WORKDIR /workspaces
