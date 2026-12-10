# GitHub Copilot CLI

https://github.com/github/copilot-cli

The agentic Copilot CLI (`copilot`, npm `@github/copilot`) — not to be
confused with the AWS Copilot CLI in [`../copilot-cli`](../copilot-cli),
hence the `github-` prefix on this directory and image.

## Build

```shell
docker build -t github-copilot-cli github-copilot-cli
```

Version pinned by `COPILOT_VERSION` (Renovate-bumped), override with
`docker build --build-arg COPILOT_VERSION=<version> -t github-copilot-cli github-copilot-cli`.
On this machine without a local Docker daemon,
`wslc build -t github-copilot-cli <path>` + `wslc run --rm github-copilot-cli --version`
verify the image.

## Run

<details name="copilot-shell" open>
<summary><b>Bash</b></summary>

```shell
copilot <command>
# interactive:
copilot
```

</details>

<details name="copilot-shell">
<summary><b>CMD</b></summary>

```cmd
copilot.cmd <command>
```

</details>

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.copilot` | `/home/node/.copilot` | sign-in state, session state (`~/.copilot` already exists on the host from a native install) |
| `~/.gitconfig` (read-only) | `/home/node/.gitconfig` | git identity — wrapper creates an empty host file if missing and stops if the path is not a file; wrappers preflight all mount sources and stop with a clear error rather than letting Docker create root-owned dirs. No `VOLUME` is declared. |
| `$PWD` | `/workspace` | your project |

Authentication (first run inside the container):

- `/login` in the TUI — GitHub sign-in (device flow works in a terminal);
  **requires an active Copilot subscription** unless you configure your own
  model provider, and org admins can disable CLI access independently.
- Or a token env var, precedence: `COPILOT_GITHUB_TOKEN` > `GH_TOKEN` >
  `GITHUB_TOKEN`. The Bash wrapper forwards each only when set; the CMD
  wrapper forwards all three by name (Docker warns/defaults blank when unset).

Note: Copilot CLI can auto-update in place; inside the ephemeral container
an update is lost on exit, so the run version always returns to the image
pin. Pass `--no-auto-update` per session to suppress update checks.

## Notes

- Runs as your host UID/GID with `HOME=/home/node`; `--tty` only when stdin
  is a TTY.
- `.cmd` wrapper can't be exercised by Linux CI; verify manually on Windows.
