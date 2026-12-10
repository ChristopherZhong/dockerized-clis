# Gemini CLI

https://github.com/google-gemini/gemini-cli

Google's terminal coding agent (`gemini`, npm `@google/gemini-cli`).
This repo builds its own thin image rather than using Google's published
sandbox image (`us-docker.pkg.dev/gemini-code-dev/gemini-cli/sandbox`),
which is meant to be driven by a host-installed `gemini --sandbox`.

## Build

```shell
docker build -t gemini-cli gemini-cli
```

Version pinned by `GEMINI_VERSION` (Renovate-bumped), override with
`docker build --build-arg GEMINI_VERSION=<version> -t gemini-cli gemini-cli`.
On this machine without a local Docker daemon:
`wslc build -t gemini-cli <path>` + `wslc run --rm gemini-cli --version`.

## Run

<details name="gemini-shell" open>
<summary><b>Bash</b></summary>

```shell
gemini <command>
# interactive:
gemini
# one-shot:
gemini -p "Explain this repository"
```

</details>

<details name="gemini-shell">
<summary><b>CMD</b></summary>

```cmd
gemini.cmd <command>
```

</details>

## Config, state, and auth

| Host path | Container path | Contents |
|---|---|---|
| `~/.gemini` | `/home/node/.gemini` | settings, OAuth credentials, chat history |
| `~/.gitconfig` (read-only) | `/home/node/.gitconfig` | git identity — wrapper creates an empty host file if missing and stops if the path is not a file; wrappers preflight all mount sources and stop with a clear error rather than letting Docker create root-owned dirs. No `VOLUME` is declared. |
| `$PWD` | `/workspace` | your project |

Authentication:

- `/login` OAuth (Google account) in the TUI — credentials persist in the
  mounted dir. Note: on this host `~/.gemini` also holds Antigravity IDE
  state (`~/.gemini/antigravity/…`); mounting the whole dir exposes that
  to the container too, which is harmless for Gemini CLI itself.
- Or `GEMINI_API_KEY` (or `GOOGLE_API_KEY`) env var — wrapper forwards
  either only when set.

## Notes

- Runs as your host UID with `HOME=/home/node`; `--tty` only when stdin
  is a TTY, so `cat doc.md | gemini -p "Correct grammar"`-style pipes work.
- `.cmd` wrapper is Windows-manual only.
