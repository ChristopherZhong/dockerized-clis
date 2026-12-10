# renovate: datasource=npm depName=@github/copilot
ARG COPILOT_VERSION=1.0.124

FROM node:24-bookworm-slim

ARG COPILOT_VERSION

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl git ripgrep \
    && rm -rf /var/lib/apt/lists/*

# @github/copilot's postinstall selects the platform binary; it must be
# allowed to run (npm_config_ignore_scripts=false, --allow-scripts).
RUN npm_config_ignore_scripts=false \
    npm install -g --allow-scripts=@github/copilot "@github/copilot@${COPILOT_VERSION}"

# node:*-slim already ships an unprivileged "node" user (uid 1000); reuse it.
RUN mkdir -p /home/node/.copilot /workspace \
    && chown -R node:node /home/node/.copilot /workspace

ENV HOME=/home/node

USER node
WORKDIR /workspace

ENTRYPOINT ["copilot"]
