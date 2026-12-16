FROM ubuntu:24.04
### Begin: Required by Uyuni to inject the activation key's repos and SSL cert
ARG repo
ARG cert

# Trust the Uyuni server SSL certificate
RUN echo "$cert" > /etc/ssl/certs/RHN-ORG-TRUSTED-SSL-CERT.pem
# Add the software repositories linked to your Activation Key
RUN echo "$repo" > /etc/apt/sources.list.d/susemanager:channels.sources
### End: Uyuni requirements
# Mount Uyuni CA cert, GPG keys, and channels.sources temporarily for apt
RUN  apt-get update \
&& apt-get install -y --no-install-recommends ca-certificates  \
&& update-ca-certificates \
&& rm -rf /var/lib/apt/lists/*
