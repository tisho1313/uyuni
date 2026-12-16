FROM ubuntu:24.04
### Begin: Required by Uyuni to inject the activation key's repos and SSL cert
ARG repo
ARG cert
# Mount Uyuni CA cert, GPG keys, and channels.sources temporarily for apt
# Trust the Uyuni server SSL certificate
RUN mkdir -p /usr/local/share/ca-certificates/
RUN echo "$cert" > /usr/local/share/ca-certificates/RHN-ORG-TRUSTED-SSL-CERT.pem
RUN echo "$cert"
# Add the software repositories linked to your Activation Key
RUN echo "$repo" > /etc/apt/sources.list.d/susemanager:channels.sources
RUN echo "$repo"
### End: Uyuni requirements
RUN  apt-get update \
&& apt-get install -y --no-install-recommends ca-certificates
RUN update-ca-certificates \
&& rm -rf /var/lib/apt/lists/*
