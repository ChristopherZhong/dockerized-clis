# renovate: datasource=docker depName=docker.io/library/golang
ARG GO_VERSION=1.27.4

# renovate: datasource=docker depName=docker.io/library/alpine
ARG ALPINE_VERSION=3.24.4

FROM golang:${GO_VERSION}-alpine AS build

# renovate: datasource=github-releases depName=charmbracelet/crush
ARG CRUSH_VERSION=0.105.0

RUN apk add --no-cache gcc musl-dev

# sqlite3_dotlk matches Crush's documented `go install` invocation.
RUN CGO_ENABLED=1 go install -tags sqlite3_dotlk "github.com/charmbracelet/crush@v${CRUSH_VERSION}"

FROM alpine:${ALPINE_VERSION}

RUN apk add --no-cache bash ca-certificates curl git ripgrep

COPY --from=build /go/bin/crush /usr/local/bin/crush

RUN adduser -D -u 1000 -h /home/agent agent \
    && mkdir -p /home/agent/.config/crush /home/agent/.local/share/crush /workspace \
    && chown -R agent:agent /home/agent /workspace

ENV HOME=/home/agent

USER agent
WORKDIR /workspace

ENTRYPOINT ["crush"]
