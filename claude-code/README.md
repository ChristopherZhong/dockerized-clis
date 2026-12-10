# Claude Code

https://code.claude.com/docs/en/setup

Anthropic's terminal coding agent (`claude`), installed with the native
installer at a pinned version (the npm package carries the same binary
behind a postinstall stub; the native tree is what `claude update` drives,
here frozen by `DISABLE_AUTOUPDATER=1` — update by rebuilding).

## Build

```shell
docker build -t claude-code claude-code
```

Version pinned by `CLAUDE_CODE_VERSION` (Renovate-bumped from npm, which
releases in lockstep with the installer); override with
`docker build --build-arg CLAUDE_CODE_VERSION=<version> -t claude-code claude-code`.
On this machine without a local Docker daemon:
`wslc build -t claude-code <path>` + `wslc run --rm claude-code --version`.

## Run

<details name="claude-shell" open>
<summary><b>Bash</b></summary>

```shell
claude <command>
# interactive:
claude
# one-shot:
claude -p "Explain this repository"
```

</details>

<details name="claude-shell">
<summary><b>CMD</b></summary>

```cmd
claude.cmd <command>
```

</details>

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.claude` | `/home/agent/.claude` (`CLAUDE_CONFIG_DIR`) | credentials, settings, session history |
| `~/.gitconfig` (read-only) | `/home/agent/.gitconfig` | git identity — wrapper creates an empty host file if missing and stops if the path is not a file; wrappers preflight all mount sources and stop with a clear error rather than letting Docker create root-owned dirs. No `VOLUME` is declared. |
| `$PWD` | `/workspace` | your project |

`CLAUDE_CONFIG_DIR` is set in the image so `~/.claude.json` (account,
per-project trust, setup-done record) lands inside the mounted dir —
without it the container re-runs first-launch setup every time.

Authentication options, in order of container-friendliness:

- `ANTHROPIC_API_KEY` env var (wrapper forwards it only when set)
- `CLAUDE_CODE_OAUTH_TOKEN` env var (`claude setup-token` on a host install)
- `/login` in the TUI (Claude subscription; device/browser flow in terminal)

## Notes

- Runs as a non-root UID (your host UID; `--dangerously-skip-permissions`
  refuses to run as root, so the image's `agent` user + wrapper `--user`
  mapping keep that flag usable — understand what bypassing removes).
- Mounted `~/.claude` is read-write: tokens refreshed in-container persist
  to the host, and the agent can read them. Only run in trusted repos.
- `--tty` only when stdin is a TTY; `.cmd` wrapper is Windows-manual only.
