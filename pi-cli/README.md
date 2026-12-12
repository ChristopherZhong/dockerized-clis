# Pi Coding Agent

https://pi.dev/docs/latest

Minimal, extensible terminal coding agent (`pi`, npm
`@earendil-works/pi-coding-agent`) by Earendil Works.

## Build

```shell
docker build -t pi-cli pi-cli
```

Version pinned by `PI_VERSION` (Renovate-bumped), override with
`docker build --build-arg PI_VERSION=<version> -t pi-cli pi-cli`.
On this machine without a local Docker daemon:
`wslc build -t pi-cli <path>` + `wslc run --rm pi-cli --version`.

## Run

<details open>
<summary><b>Bash</b></summary>

```shell
pi <command>
# interactive:
pi
# one-shot:
pi -p "Explain this repository"
```

</details>

<details>
<summary><b>CMD</b></summary>

```cmd
pi.cmd <command>
```

</details>

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.pi/agent` | `/home/node/.pi/agent` | `settings.json`, `auth.json` (keys/OAuth), `models.json`, extensions/skills/prompts |
| `~/.gitconfig` (read-only) | `/home/node/.gitconfig` | git identity — wrapper creates an empty host file if missing and stops if the path is not a file; wrappers preflight all mount sources and stop with a clear error rather than letting Docker create root-owned dirs. No `VOLUME` is declared. |

The agent directory defaults to `~/.pi/agent` (`PI_CODING_AGENT_DIR` can
relocate it; the wrapper does not set it). Project config lives in
`./.pi/` inside the workspace mount, gated by Pi's project-trust prompt.

Authentication: `/login` in the TUI (subscription or API key per provider,
stored in `auth.json`), `pi auth login <provider>`, or provider env vars —
the wrapper forwards `ANTHROPIC_API_KEY`, `OPENAI_API_KEY`,
`GEMINI_API_KEY`, `DEEPSEEK_API_KEY`, `GROQ_API_KEY` only when set.

## Notes

- Runs as your host UID/GID; `HOME` comes from the image `ENV`.
- `--tty` only when stdin is a TTY. `.cmd` wrapper is Windows-manual only.
