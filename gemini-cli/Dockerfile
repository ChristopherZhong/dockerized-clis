# renovate: datasource=docker depName=docker.io/library/node
ARG NODE_VERSION=24.24.0

FROM node:${NODE_VERSION}-alpine AS base

FROM base AS build

# renovate: datasource=npm depName=@google/gemini-cli
ARG GEMINI_VERSION=0.73.0

RUN apk add --no-cache bash ca-certificates curl

# Install to a prefix so the runtime stage copies only the CLI.
RUN npm install -g --prefix /opt/gemini "@google/gemini-cli@${GEMINI_VERSION}"

FROM base

RUN apk add --no-cache bash ca-certificates curl git ripgrep

COPY --from=build /opt/gemini /opt/gemini

# node:*-alpine already ships an unprivileged "node" user (uid 1000); reuse it.
RUN ln -s /opt/gemini/bin/gemini /usr/local/bin/gemini \
    && mkdir -p /home/node/.gemini /workspace \
    && chown -R node:node /home/node/.gemini /workspace

ENV HOME=/home/node

USER node
WORKDIR /workspace

ENTRYPOINT ["gemini"]
