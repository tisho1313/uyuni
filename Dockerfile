FROM ubuntu:24.04
# Mount Uyuni CA cert, GPG keys, and channels.sources temporarily for apt
RUN  apt-get update \
&& apt-get install -y --no-install-recommends ca-certificates curl \
&& update-ca-certificates \
&& rm -rf /var/lib/apt/lists/*
