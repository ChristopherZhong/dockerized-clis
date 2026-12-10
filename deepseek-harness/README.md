# DeepSeek Harness (`dsh`)

https://github.com/deepseek-ai/deepseek-harness

DeepSeek's open-source agent harness (`dsh`, npm `@deepseek-ai/dsh`).
**Developer preview** — upstream warns of breaking changes between
releases; the version is pinned here and bumped by Renovate.

## Build

```shell
docker build -t deepseek-harness deepseek-harness
```

Version pinned by `DSH_VERSION` (Renovate-bumped), override with
`docker build --build-arg DSH_VERSION=<version> -t deepseek-harness deepseek-harness`.
Requires Node >= 24.9 (the pinned `NODE_VERSION=24.24.0` satisfies it).
On this machine without a local Docker daemon:
`wslc build -t deepseek-harness <path>` + `wslc run --rm deepseek-harness --version`.

## Run

<details open>
<summary><b>Bash</b></summary>

```shell
dsh <command>
# headless one-shot (works with the standard wrapper):
dsh --profile headless "Run the tests and summarize failures"
```

</details>

<details>
<summary><b>CMD</b></summary>

```cmd
dsh.cmd <command>
```

</details>

### Web UI mode

`dsh web` starts a Web UI server on container port 3080; the wrapper does
not publish it (so headless runs never squat on a host port). For the Web
UI, run it directly with a loopback-only publish and open it on the host:

```shell
docker run --interactive --rm --tty \
	--user "$(id -u):$(id -g)" \
	--volume "${HOME}/.dsh:/home/node/.dsh" \
	--volume "${HOME}/.gitconfig:/home/node/.gitconfig:ro" \
	--volume "${PWD}:/workspace" --workdir /workspace \
	--publish 127.0.0.1:3080:3080 \
	deepseek-harness web --no-open
# then browse http://127.0.0.1:3080 and choose the workspace
```

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.dsh` | `/home/node/.dsh` (`DSH_HOME`) | profiles (`profiles/<name>/`), `.credentials.yaml` (API keys saved via UI), patch layers |
| `~/.gitconfig` (read-only) | `/home/node/.gitconfig` | git identity — wrapper creates an empty host file if missing and stops if the path is not a file; wrappers preflight all mount sources and stop with a clear error rather than letting Docker create root-owned dirs. No `VOLUME` is declared. |

Authentication: save provider keys in the Web UI (Models settings, stored
write-only in `~/.dsh/.credentials.yaml`) or pass env vars —
`DEEPSEEK_API_KEY` / `OPENROUTER_API_KEY` are forwarded by wrappers only
when set (headless profiles read env/`.env` by default).

## Notes

- dsh's own sandboxing (bubblewrap on native installs) is not included;
  inside the container the mount scope is the boundary.
- Runs as your host UID/GID; `HOME` comes from the image `ENV`.
- `--tty` only when stdin is a TTY. `.cmd` wrapper is Windows-manual only.
