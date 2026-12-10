# renovate: datasource=docker depName=docker.io/library/node
ARG NODE_VERSION=24.24.0

FROM node:${NODE_VERSION}-alpine AS base

FROM base AS build

# renovate: datasource=npm depName=@openai/codex
ARG CODEX_VERSION=0.175.0

RUN apk add --no-cache bash ca-certificates curl

# No --allow-scripts here: @openai/codex ships its binary as an optional
# platform dependency (no postinstall), and the flag makes npm skip it.
# Install to a prefix so the runtime stage copies only the CLI.
RUN npm install -g --prefix /opt/codex "@openai/codex@${CODEX_VERSION}"

FROM base

RUN apk add --no-cache bash ca-certificates curl git ripgrep

COPY --from=build /opt/codex /opt/codex

# node:*-alpine already ships an unprivileged "node" user (uid 1000); reuse it.
RUN ln -s /opt/codex/bin/codex /usr/local/bin/codex \
    && mkdir -p /home/node/.codex /workspace \
    && chown -R node:node /home/node/.codex /workspace

ENV HOME=/home/node \
    CODEX_HOME=/home/node/.codex

USER node
WORKDIR /workspace

ENTRYPOINT ["codex"]
