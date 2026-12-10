# renovate: datasource=npm depName=@openai/codex
ARG CODEX_VERSION=0.175.0

FROM node:24-bookworm-slim

ARG CODEX_VERSION

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl git ripgrep \
    && rm -rf /var/lib/apt/lists/*

# No --allow-scripts here: @openai/codex ships its binary as an optional
# platform dependency (no postinstall), and the flag makes npm skip it.
RUN npm install -g "@openai/codex@${CODEX_VERSION}"

# node:*-slim already ships an unprivileged "node" user (uid 1000); reuse it.
RUN mkdir -p /home/node/.codex /workspace \
    && chown -R node:node /home/node/.codex /workspace

ENV HOME=/home/node \
    CODEX_HOME=/home/node/.codex

USER node
WORKDIR /workspace

ENTRYPOINT ["codex"]
