# renovate: datasource=docker depName=docker.io/library/node
ARG NODE_VERSION=24.24.0

FROM node:${NODE_VERSION}-alpine AS base

FROM base AS build

# renovate: datasource=npm depName=@earendil-works/pi-coding-agent
ARG PI_VERSION=1.9.0

RUN apk add --no-cache ca-certificates

# Install to a prefix so the runtime stage copies only the CLI. Pi ships a
# JS bundle (bin -> dist/bundle/cli.js) and needs no install scripts.
RUN npm install -g --prefix /opt/pi "@earendil-works/pi-coding-agent@${PI_VERSION}"

FROM base

RUN apk add --no-cache bash ca-certificates curl git ripgrep

COPY --from=build /opt/pi /opt/pi

# node:*-alpine already ships an unprivileged "node" user (uid 1000); reuse it
# as the container agent user instead of creating a second uid-1000 account.
RUN ln -s /opt/pi/bin/pi /usr/local/bin/pi \
    && mkdir -p /home/node/.pi/agent /workspace \
    && chown -R node:node /home/node/.pi /workspace

ENV HOME=/home/node

USER node
WORKDIR /workspace

ENTRYPOINT ["pi"]
