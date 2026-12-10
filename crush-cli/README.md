# Crush

https://github.com/charmbracelet/crush

Charm's terminal coding agent (`crush`, single Go binary — no Node
runtime in the final image).

## Build

```shell
docker build -t crush-cli crush-cli
```

Versions pinned by `CRUSH_VERSION` (Renovate-bumped), `GO_VERSION`, and
`ALPINE_VERSION`; override with e.g.
`docker build --build-arg CRUSH_VERSION=<version> -t crush-cli crush-cli`.
On this machine without a local Docker daemon:
`wslc build -t crush-cli <path>` + `wslc run --rm crush-cli --version`.

## Run

<details open>
<summary><b>Bash</b></summary>

```shell
crush <command>
# interactive:
crush
```

</details>

<details>
<summary><b>CMD</b></summary>

```cmd
crush.cmd <command>
```

</details>

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.config/crush` | `/home/agent/.config/crush` | `crush.json` / `crushrc` (global config) |
| `~/.local/share/crush` | `/home/agent/.local/share/crush` | session/state data |
| `~/.gitconfig` (read-only) | `/home/agent/.gitconfig` | git identity — wrapper creates an empty host file if missing and stops if the path is not a file; wrappers preflight all mount sources and stop with a clear error rather than letting Docker create root-owned dirs. No `VOLUME` is declared. |

Project config (./crush.json, ./.crushrc) comes from the workspace mount.
**Caution:** `crushrc` is executable shell-style config that Crush runs at
startup — mounting your host config means the container executes it, by
design; only mount configs you trust (same as running Crush natively).

Authentication: provider API keys via env (wrapper forwards
`ANTHROPIC_API_KEY`, `OPENAI_API_KEY`, `OPENROUTER_API_KEY`,
`GROQ_API_KEY` only when set) or Crush's interactive provider setup, which
stores keys in its config/data dirs above.

## Notes

- Language servers Crush may invoke opportunistically (gopls, etc.) are
  not installed; the agent still works without them.
- Runs as your host UID/GID; `HOME` comes from the image `ENV`.
- `--tty` only when stdin is a TTY. `.cmd` wrapper is Windows-manual only.
