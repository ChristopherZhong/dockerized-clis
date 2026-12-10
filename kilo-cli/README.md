# Kilo Code CLI

https://kilo.ai/docs/cli

Open-source coding agent CLI (`kilo`, npm `@kilocode/cli`) — a fork of
OpenCode with Kilo's provider gateway and agents.

## Build

```shell
docker build -t kilo-cli kilo-cli
```

Version pinned by `KILO_VERSION` (Renovate-bumped), override with
`docker build --build-arg KILO_VERSION=<version> -t kilo-cli kilo-cli`.
On this machine without a local Docker daemon:
`wslc build -t kilo-cli <path>` + `wslc run --rm kilo-cli --version`.

## Run

<details open>
<summary><b>Bash</b></summary>

```shell
kilo <command>
# interactive TUI:
kilo
```

</details>

<details>
<summary><b>CMD</b></summary>

```cmd
kilo.cmd <command>
```

</details>

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.config/kilo` | `/home/node/.config/kilo` | `kilo.jsonc` (providers, model, permissions, MCP), `tui.jsonc` |
| `~/.local/share/kilo` | `/home/node/.local/share/kilo` | `auth.json` credentials, sessions |
| `~/.gitconfig` (read-only) | `/home/node/.gitconfig` | git identity — wrapper creates an empty host file if missing and stops if the path is not a file; wrappers preflight all mount sources and stop with a clear error rather than letting Docker create root-owned dirs. No `VOLUME` is declared. |

Authentication: `/connect` in the TUI to add a provider (Kilo account
credits/pass, or bring-your-own-key for 30+ providers incl. OpenRouter,
Anthropic, OpenAI). Provider keys can also come from the environment
(e.g. `OPENROUTER_API_KEY`, `ANTHROPIC_API_KEY`, `OPENAI_API_KEY` —
forwarded by the wrapper only when set), referenced in config as
`{env:NAME}`.

## Notes

- Runs as your host UID/GID; `HOME` comes from the image `ENV`.
- `--tty` only when stdin is a TTY. `.cmd` wrapper is Windows-manual only.
