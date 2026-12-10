# renovate: datasource=docker depName=docker.io/library/node
ARG NODE_VERSION=24.24.0

FROM node:${NODE_VERSION}-alpine AS base

FROM base AS build

# renovate: datasource=npm depName=@github/copilot
ARG COPILOT_VERSION=1.0.124

RUN apk add --no-cache bash ca-certificates curl

# @github/copilot's postinstall selects the platform binary; it must be
# allowed to run (npm_config_ignore_scripts=false, --allow-scripts).
# Install to a prefix so the runtime stage copies only the CLI.
RUN npm_config_ignore_scripts=false \
    npm install -g --prefix /opt/copilot --allow-scripts=@github/copilot "@github/copilot@${COPILOT_VERSION}"

FROM base

RUN apk add --no-cache bash ca-certificates curl git ripgrep

COPY --from=build /opt/copilot /opt/copilot

# node:*-alpine already ships an unprivileged "node" user (uid 1000); reuse it.
RUN ln -s /opt/copilot/bin/copilot /usr/local/bin/copilot \
    && mkdir -p /home/node/.copilot /workspace \
    && chown -R node:node /home/node/.copilot /workspace

ENV HOME=/home/node

USER node
WORKDIR /workspace

ENTRYPOINT ["copilot"]
