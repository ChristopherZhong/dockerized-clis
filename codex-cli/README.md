# Codex CLI

https://developers.openai.com/codex/cli

OpenAI's terminal coding agent (`codex`, Rust binary distributed via npm
`@openai/codex`).

## Build

```shell
docker build -t codex-cli codex-cli
```

Version pinned by `CODEX_VERSION` (Renovate-bumped), override with
`docker build --build-arg CODEX_VERSION=<version> -t codex-cli codex-cli`.
On this machine without a local Docker daemon:
`wslc build -t codex-cli <path>` + `wslc run --rm codex-cli --version`.

## Run

<details name="codex-shell" open>
<summary><b>Bash</b></summary>

```shell
codex <command>
# interactive:
codex
# one-shot:
codex exec "Run the tests and fix the first failure"
```

</details>

<details name="codex-shell">
<summary><b>CMD</b></summary>

```cmd
codex.cmd <command>
```

</details>

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.codex` | `/home/node/.codex` (`CODEX_HOME`) | `config.toml`, `auth.json`, history/sessions |
| `~/.gitconfig` (read-only) | `/home/node/.gitconfig` | git identity — wrapper creates an empty host file if missing and stops if the path is not a file; wrappers preflight all mount sources and stop with a clear error rather than letting Docker create root-owned dirs. No `VOLUME` is declared. |
| `$PWD` | `/workspace` | your project |

Authentication:

- `codex login --device-auth` once inside the container — ChatGPT
  subscription sign-in without a browser on the container host; the token
  lands in the mounted `~/.codex/auth.json` and persists to the host.
  (Inside a container Codex defaults to file credential storage, unlike a
  host install that may use the OS keychain.)
- Or `OPENAI_API_KEY` env var (forwarded by the wrapper only when set;
  billed per token instead of drawing on a ChatGPT plan).

## Notes

- **Sandboxing**: Codex's own sandbox (Landlock/seccomp) may not work in a
  minimal container. Inside Docker the container is the boundary — many
  setups pass `--sandbox danger-full-access` and rely on the mount scope.
  Choose deliberately; default wrapper adds no sandbox flags.
- Runs as your host UID with `HOME=/home/node`; `--tty` only when stdin is
  a TTY. `.cmd` wrapper is Windows-manual only.
