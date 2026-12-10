# renovate: datasource=npm depName=@opencode/cli
ARG OPENCODE_VERSION=2.5.1

FROM node:24-bookworm-slim

ARG OPENCODE_VERSION

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl git ripgrep \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g --allow-scripts=@opencode/cli "@opencode/cli@${OPENCODE_VERSION}"

# node:*-slim already ships an unprivileged "node" user (uid 1000); reuse it
# as the container agent user instead of creating a second uid-1000 account.
RUN mkdir -p /home/node/.config/opencode /home/node/.local/share/opencode /workspace \
    && chown -R node:node /home/node/.config /home/node/.local /workspace

ENV HOME=/home/node

USER node
WORKDIR /workspace

ENTRYPOINT ["opencode"]
