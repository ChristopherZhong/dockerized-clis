# renovate: datasource=docker depName=docker.io/library/node
ARG NODE_VERSION=24.24.0

FROM node:${NODE_VERSION}-alpine AS base

FROM base AS build

# renovate: datasource=npm depName=@deepseek-ai/dsh
ARG DSH_VERSION=0.2.2-rc.5

RUN apk add --no-cache ca-certificates

# Install to a prefix so the runtime stage copies only the CLI. dsh needs
# Node >= 24.9 (pinned NODE_VERSION satisfies it).
RUN npm install -g --prefix /opt/dsh "@deepseek-ai/dsh@${DSH_VERSION}"

FROM base

RUN apk add --no-cache bash ca-certificates curl git ripgrep

COPY --from=build /opt/dsh /opt/dsh

# node:*-alpine already ships an unprivileged "node" user (uid 1000); reuse it
# as the container agent user instead of creating a second uid-1000 account.
RUN ln -s /opt/dsh/bin/dsh /usr/local/bin/dsh \
    && mkdir -p /home/node/.dsh /workspace \
    && chown -R node:node /home/node/.dsh /workspace

ENV HOME=/home/node \
    DSH_HOME=/home/node/.dsh

USER node
WORKDIR /workspace

ENTRYPOINT ["dsh"]
