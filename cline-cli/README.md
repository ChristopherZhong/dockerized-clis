# Cline CLI

https://docs.cline.bot/cline-cli/getting-started

Terminal coding agent (`cline`, npm `cline`) — the CLI sibling of the
Cline VS Code extension, sharing its provider set and `~/.cline` state.

## Build

```shell
docker build -t cline-cli cline-cli
```

Version pinned by `CLINE_VERSION` (Renovate-bumped), override with
`docker build --build-arg CLINE_VERSION=<version> -t cline-cli cline-cli`.
On this machine without a local Docker daemon:
`wslc build -t cline-cli <path>` + `wslc run --rm cline-cli version`.

## Run

<details open>
<summary><b>Bash</b></summary>

```shell
cline <command>
# interactive TUI:
cline
# one-shot task:
cline "Explain this repository"
```

</details>

<details>
<summary><b>CMD</b></summary>

```cmd
cline.cmd <command>
```

</details>

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.cline` | `/home/node/.cline` | `data/settings/providers.json` (provider keys), sessions, settings, MCP config |
| `~/.gitconfig` (read-only) | `/home/node/.gitconfig` | git identity — wrapper creates an empty host file if missing and stops if the path is not a file; wrappers preflight all mount sources and stop with a clear error rather than letting Docker create root-owned dirs. No `VOLUME` is declared. |

Authentication: `cline auth` (interactive), `cline auth <provider>` for
OAuth providers (Cline account, ChatGPT subscription), or non-interactively
e.g. `cline auth --provider openrouter --apikey "$OPENROUTER_API_KEY" --modelid <model>`.
Env vars `ANTHROPIC_API_KEY`, `OPENAI_API_KEY`, `OPENROUTER_API_KEY`,
`CLINE_API_KEY`, `GEMINI_API_KEY` are forwarded by the wrappers only when set.

## Notes

- **Auto-approve is ON by default** in Cline CLI (tool calls run without
  asking, including one-shot/piped runs). Pass `--auto-approve false` when
  you want to review tool calls. Inside the container the blast radius is
  the mounted workspace + config, but treat the workspace as trusted.
- Cline starts a local hub service (port 25463) inside the container for
  its session/team features; it lives and dies with the ephemeral container.
- Non-interactive runs in an untrusted folder need `CLINE_TRUST_WORKSPACE=1`
  (forward it yourself with `--env CLINE_TRUST_WORKSPACE` if scripting).
- **Debian base exception**: unlike the other Node-based images here, Cline
  ships no musl binary (its linux-x64 binary is glibc-dynamic and fails on
  Alpine even with `gcompat`), so this multi-stage image builds on
  `node:${NODE_VERSION}-bookworm-slim` instead of `-alpine`.
- Runs as your host UID/GID; `HOME` comes from the image `ENV`.
  `--tty` only when stdin is a TTY. `.cmd` wrapper is Windows-manual only.
