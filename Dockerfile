FROM debian:12

### Begin: Required by Uyuni to inject the activation key's repos and SSL cert
ARG repo
ARG cert


# 1. Install ca-certificates FIRST so apt can verify HTTPS Uyuni repositories
RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates && \
    rm -rf /var/lib/apt/lists/*
RUN rm -f /etc/apt/sources.list.d/debian.sources
RUN rm -f /etc/apt/sources.list
# 2. Trust the Uyuni server SSL certificate (must end in .crt for update-ca-certificates)
RUN mkdir -p /usr/local/share/ca-certificates/ && \
    echo "$cert" > /usr/local/share/ca-certificates/RHN-ORG-TRUSTED-SSL-CERT.crt && \
    update-ca-certificates

# 3. Convert Uyuni's .repo output into valid Debian .list format
#RUN echo "$repo" | sed -n 's|^baseurl=\(.*\)|deb [trusted=yes] \1 /|p' > /etc/apt/sources.list.d/susemanager.channels.list
### End: Uyuni requirements
RUN echo "$repo"
# Refresh package lists now that the Uyuni repo and SSL cert are trusted
RUN apt-get update && RUN apt-get install -y curl
RUN rm -rf /var/lib/apt/lists/*
