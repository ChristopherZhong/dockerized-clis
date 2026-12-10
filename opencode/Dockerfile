# renovate: datasource=docker depName=docker.io/library/node
ARG NODE_VERSION=24.24.0

FROM node:${NODE_VERSION}-alpine AS base

FROM base AS build

# renovate: datasource=npm depName=@opencode/cli
ARG OPENCODE_VERSION=2.5.1

RUN apk add --no-cache bash ca-certificates curl

# Install to a prefix so the runtime stage copies only the CLI. The
# postinstall hardlinks the selected platform binary into bin/; the nested
# per-platform packages (glibc/baseline variants, ~780MB) are unused on
# Alpine and pruned here.
RUN npm install -g --prefix /opt/opencode --allow-scripts=@opencode/cli "@opencode/cli@${OPENCODE_VERSION}" \
    && rm -rf /opt/opencode/lib/node_modules/@opencode/cli/node_modules/@opencode

FROM base

RUN apk add --no-cache bash ca-certificates curl git ripgrep

COPY --from=build /opt/opencode /opt/opencode

# node:*-alpine already ships an unprivileged "node" user (uid 1000); reuse it
# as the container agent user instead of creating a second uid-1000 account.
RUN ln -s /opt/opencode/bin/opencode /usr/local/bin/opencode \
    && mkdir -p /home/node/.config/opencode /home/node/.local/share/opencode /workspace \
    && chown -R node:node /home/node/.config /home/node/.local /workspace

ENV HOME=/home/node

USER node
WORKDIR /workspace

ENTRYPOINT ["opencode"]
