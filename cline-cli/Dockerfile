# renovate: datasource=docker depName=docker.io/library/node
ARG NODE_VERSION=24.24.0

# Exception to the Alpine default: Cline ships no musl binary — its
# linux-x64 binary is glibc-dynamic (verified: fails on Alpine even with
# gcompat, missing __pthread_key_create). Debian slim it is.
FROM node:${NODE_VERSION}-bookworm-slim AS base

FROM base AS build

# renovate: datasource=npm depName=cline
ARG CLINE_VERSION=3.0.76

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install to a prefix so the runtime stage copies only the CLI. The
# postinstall selects the platform binary, so it must be allowed to run.
RUN npm install -g --prefix /opt/cline --allow-scripts=cline "cline@${CLINE_VERSION}"

FROM base

RUN apt-get update \
    && apt-get install -y --no-install-recommends bash ca-certificates curl git ripgrep \
    && rm -rf /var/lib/apt/lists/*

COPY --from=build /opt/cline /opt/cline

# node:*-alpine already ships an unprivileged "node" user (uid 1000); reuse it
# as the container agent user instead of creating a second uid-1000 account.
RUN ln -s /opt/cline/bin/cline /usr/local/bin/cline \
    && mkdir -p /home/node/.cline /workspace \
    && chown -R node:node /home/node/.cline /workspace

ENV HOME=/home/node

USER node
WORKDIR /workspace

ENTRYPOINT ["cline"]
