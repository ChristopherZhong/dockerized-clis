# renovate: datasource=docker depName=docker.io/library/node
ARG NODE_VERSION=24.24.0

FROM node:${NODE_VERSION}-alpine AS base

FROM base AS build

# renovate: datasource=npm depName=@kilocode/cli
ARG KILO_VERSION=7.8.40

RUN apk add --no-cache ca-certificates

# Install to a prefix so the runtime stage copies only the CLI. The
# postinstall selects the platform binary, so it must be allowed to run.
# Its launcher falls back between the musl builds, so keep both musl
# variants and prune only the unused glibc ones (~640MB).
RUN npm install -g --prefix /opt/kilo --allow-scripts=@kilocode/cli "@kilocode/cli@${KILO_VERSION}" \
    && rm -rf /opt/kilo/lib/node_modules/@kilocode/cli/node_modules/@kilocode/cli-linux-x64 \
              /opt/kilo/lib/node_modules/@kilocode/cli/node_modules/@kilocode/cli-linux-x64-baseline

FROM base

RUN apk add --no-cache bash ca-certificates curl git ripgrep

COPY --from=build /opt/kilo /opt/kilo

# node:*-alpine already ships an unprivileged "node" user (uid 1000); reuse it
# as the container agent user instead of creating a second uid-1000 account.
RUN ln -s /opt/kilo/bin/kilo /usr/local/bin/kilo \
    && mkdir -p /home/node/.config/kilo /home/node/.local/share/kilo /workspace \
    && chown -R node:node /home/node/.config /home/node/.local /workspace

ENV HOME=/home/node

USER node
WORKDIR /workspace

ENTRYPOINT ["kilo"]
