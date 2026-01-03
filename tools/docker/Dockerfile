FROM ubuntu:22.04

ARG GODOT_VERSION=4.2.2
ARG GODOT_FLAVOR=stable

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    ca-certificates curl unzip \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /opt

RUN curl -L -o godot.zip \
    "https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}-${GODOT_FLAVOR}/Godot_v${GODOT_VERSION}-${GODOT_FLAVOR}_linux.x86_64.zip" \
  && unzip godot.zip -d /opt/godot \
  && rm godot.zip \
  && chmod +x /opt/godot/Godot_v${GODOT_VERSION}-${GODOT_FLAVOR}_linux.x86_64

RUN ln -s /opt/godot/Godot_v${GODOT_VERSION}-${GODOT_FLAVOR}_linux.x86_64 /usr/local/bin/godot

WORKDIR /workspace

ENTRYPOINT ["godot"]
