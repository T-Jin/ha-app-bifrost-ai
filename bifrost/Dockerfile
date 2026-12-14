ARG BUILD_FROM=ghcr.io/home-assistant/base:3.24
ARG BIFROST_VERSION=v2.9.1

# Upstream multi-arch image (amd64/arm64): source of the prebuilt binary,
# which already embeds the web UI. Building from source on a Pi is very slow.
FROM maximhq/bifrost:${BIFROST_VERSION} AS bifrost

FROM ${BUILD_FROM}

# The binary is built with CGO on Alpine (musl) and statically links SQLite;
# these are the runtime libraries the upstream image installs.
RUN apk add --no-cache \
        ca-certificates \
        libgcc \
        zlib

COPY --from=bifrost /app/main /usr/bin/bifrost
COPY run.sh /run.sh
RUN chmod a+x /run.sh /usr/bin/bifrost

CMD [ "/run.sh" ]
