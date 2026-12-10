# renovate: datasource=npm depName=@google/gemini-cli
ARG GEMINI_VERSION=0.73.0

FROM node:24-bookworm-slim

ARG GEMINI_VERSION

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl git ripgrep \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g "@google/gemini-cli@${GEMINI_VERSION}"

# node:*-slim already ships an unprivileged "node" user (uid 1000); reuse it.
RUN mkdir -p /home/node/.gemini /workspace \
    && chown -R node:node /home/node/.gemini /workspace

ENV HOME=/home/node

USER node
WORKDIR /workspace

ENTRYPOINT ["gemini"]
