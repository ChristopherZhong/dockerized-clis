# OpenCode

https://opencode.ai/docs

Open terminal coding agent (v2, npm `@opencode/cli`). This repo builds its
own thin image rather than using the official
`ghcr.io/anomalyco/opencode` image, which is minimal Alpine/root without
`git`, `bash`, or Node — insufficient for an agent that builds and commits.

## Build

```shell
docker build -t opencode opencode
```

The CLI version is pinned by `OPENCODE_VERSION` (default in the
`Dockerfile`, bumped by Renovate); override with
`docker build --build-arg OPENCODE_VERSION=<version> -t opencode opencode`.
To verify the image without a local Docker daemon on this machine, the
`wslc.exe` equivalents work: `wslc build -t opencode <path-to-opencode>` then
`wslc run --rm opencode --version`.

## Run

<details name="opencode-shell" open>
<summary><b>Bash</b></summary>

```shell
opencode <command>
# interactive TUI:
opencode
# one-shot:
opencode run "Run the tests and fix the first failure"
```

</details>

<details name="opencode-shell">
<summary><b>CMD</b></summary>

```cmd
opencode.cmd <command>
```

</details>

Equivalent `docker run` (Bash form):

```shell
docker --context default run --interactive --rm --tty \
	--user "$(id -u):$(id -g)" \
	--env HOME=/home/node \
	--add-host host.docker.internal:host-gateway \
	--volume "${HOME}/.config/opencode:/home/node/.config/opencode" \
	--volume "${HOME}/.local/share/opencode:/home/node/.local/share/opencode" \
	--volume "${PWD}:/workspace" --workdir /workspace \
	opencode <command>
```

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.config/opencode` | `/home/node/.config/opencode` | `opencode.json` (providers, MCP, permissions) |
| `~/.local/share/opencode` | `/home/node/.local/share/opencode` | `auth.json` (provider logins), session DB, snapshots/logs |
| `~/.gitconfig` (read-only) | `/home/node/.gitconfig` | git identity (`user.name`/`email`), `safe.directory` — wrapper creates an empty host file if missing and stops with an error if the path is not a file |
| `$PWD` | `/workspace` | your project |

The whole data dir is mounted (hybrid auth), so the container agent can read
provider credentials and **all past sessions/snapshots** in it, and writes
persist to the host. Don't run this concurrently with a host-installed
OpenCode against the same data dir — version skew can corrupt the session DB.

First sign-in happens inside the container with `/connect` (or reuse an
existing host `auth.json` via the mount). No single env-var key is required
by the wrapper; provider keys live in `auth.json`/config.

**Local model endpoints:** the wrapper adds `host.docker.internal`. If your
`opencode.json` points a provider at a host-local server (e.g. Unsloth
Studio/Ollama at `172.20.0.1:8888`), change that `baseURL` in *your* host
config to `http://host.docker.internal:8888/v1` — `172.20.0.1` is your WSL
gateway and is not reachable from the container network. The wrapper does
not rewrite your config.

## Notes

- Runs as your host UID/GID; `HOME=/home/node` is fixed in the wrapper.
  Wrappers preflight mount sources and stop with a clear error (rather than
  letting Docker create root-owned directories) if config dirs cannot be
  created or `.gitconfig` is the wrong type; no `VOLUME` is declared, so
  unwrapped runs need the same mounts shown above.
- `--tty` is added only when stdin is a TTY, so piped/one-shot runs work.
- `.cmd` wrapper cannot be exercised by Linux CI; verify it manually on Windows.
- Project toolchains beyond Node (from the base image) are not included;
  extend the `Dockerfile` locally if the agent must build/test other stacks.
