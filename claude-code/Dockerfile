# renovate: datasource=npm depName=@anthropic-ai/claude-code
ARG CLAUDE_CODE_VERSION=2.1.337

FROM debian:bookworm-slim

ARG CLAUDE_CODE_VERSION

RUN apt-get update \
    && apt-get install -y --no-install-recommends bash ca-certificates curl git ripgrep \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --uid 1000 agent \
    && mkdir -p /home/agent/.claude /workspace \
    && chown -R agent:agent /home/agent /workspace

ENV HOME=/home/agent \
    PATH=/home/agent/.local/bin:$PATH \
    CLAUDE_CONFIG_DIR=/home/agent/.claude \
    DISABLE_AUTOUPDATER=1

USER agent

# Native installer (preferred over npm: self-contained binary tree,
# `claude update` operates on it). Install from /tmp — Anthropic's docs
# note the installer can hang when run from the workdir.
WORKDIR /tmp
RUN curl -fsSL https://claude.ai/install.sh | bash -s "${CLAUDE_CODE_VERSION}"

WORKDIR /workspace

ENTRYPOINT ["claude"]
