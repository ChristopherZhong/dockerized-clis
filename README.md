# Dockerized CLIs

A personal collection of Docker wrappers for command-line tools — mostly
cloud CLIs originally, increasingly agentic coding CLIs. Each directory
contains everything needed to run one tool in an ephemeral container
(`docker run --rm`) instead of installing it on the host: either a local
`Dockerfile` to build, or a wrapper script that runs an upstream image.

## Quick start

Build a local image (directories with a `Dockerfile`):

```shell
docker build -t <directory-name> <directory-name>
```

Run a tool with its wrapper script (Bash or CMD, see each directory):

```shell
<directory-name>/<wrapper> <command>
```

The wrapper mounts your current directory as the workspace and your host
config directory for that tool, so logins and sessions persist between runs.
See the [index](#index) for per-CLI config mounts, environment variables,
and first-run authentication.

## Conventions for new (agentic) CLIs — "v2" template

Legacy directories predate this template and are unchanged except for the
Markdown conversion; new agentic CLIs follow it:

- **Directory layout**: `Dockerfile`, bash wrapper, `.cmd` twin, `README.md`
  (canonical build/run/auth details for that CLI; this file is the index).
- **Image**: tag = directory name; CLI version pinned via a Renovate-annotated
  `ARG <CLI>_VERSION`; slim Alpine base where the upstream binary ships a musl
  build (verified per CLI by building + smoke test), otherwise Debian slim;
  plus `git`, `bash`, `ripgrep`, `curl`, `ca-certificates` (agents shell out).
  Node-based images pin the base via a Renovate-annotated `NODE_VERSION` ARG
  and use a two-stage build (builder installs to a prefix; runtime copies only
  the CLI, with unused platform binaries pruned);
  unprivileged user (the base image's `node` user, or created `agent`);
  CLI self-updaters disabled where supported — update by rebuilding (Renovate
  proposes version bumps). Bash/CMD examples in READMEs use exclusive
  `<details>` tabs (shared `name` per pair, Bash open by default) — the
  one-variant-visible grouping GitHub's Markdown sanitizer allows.
- **Wrapper**: `docker run --interactive --rm`, `--tty` only
  when stdin is a TTY (piped/headless runs work), `--user $(id -u):$(id -g)`
  so files written to the workspace are owned by you, not root; workspace at
  `/workspace`; secrets passed by env-var *name* only when set (never as
  arguments, never baked into images).
- **Config (hybrid auth)**: the host config dir is bind-mounted read-write
  (e.g. `~/.claude`), so container-side logins persist to the host; API keys
  arrive via environment variables. Tools that prefer an OS keychain on the
  host fall back to a credentials file in the mounted dir inside the container.
- **Local endpoints**: wrappers add `--add-host host.docker.internal:host-gateway`.
  If your host config points a provider at a local server (e.g. Ollama,
  Unsloth Studio at `172.20.0.1:8888`), use
  `http://host.docker.internal:<port>/…` in that config to reach it from a
  container. Wrappers never rewrite your host config.
- **Limitations**: images contain the agent runtime only — your *project's*
  toolchains (other languages/build tools) are not included, so an agent may
  edit code it cannot compile/test in-container (extend the image locally if
  needed). Nested Docker inside agent containers is unsupported. linux/amd64
  is the assumed architecture.

## Index

Status: **Legacy** = original pattern (often root user, upstream images);
**Planned** = scoped, to be added as a stacked PR; **Spike** = feasibility
unknown yet, branch first.

| CLI | Directory | Image / build | Wrapper | Config mount(s) | Key env vars | First-run auth | Status |
|---|---|---|---|---|---|---|---|
| AWS CLI | [aws-cli](./aws-cli) | upstream `amazon/aws-cli` (no Dockerfile) | `aws`, `aws.cmd` | `~/.aws` → `/root/.aws` | AWS profile vars | `aws configure` / SSO | Legacy |
| Bitwarden CLI | [bitwarden-cli](./bitwarden-cli) | own Dockerfile (Node 14, `@bitwarden/cli`) | `bw` | `~/.config/Bitwarden CLI` → `/root/.config/Bitwarden CLI` | `BW_SESSION` | `bw login` | Legacy |
| AWS Copilot CLI | [copilot-cli](./copilot-cli) | own Dockerfile (Alpine + release binary) | `copilot` | `~/.aws` → `/root/.aws` | AWS profile vars | via `~/.aws` | Legacy |
| Elastic Beanstalk CLI | [eb-cli](./eb-cli) | own Dockerfile (Python 3.9 installer) | `eb` | `~/.aws` → `/root/.aws` | AWS profile vars | via `~/.aws` | Legacy |
| ECS CLI | [ecs-cli](./ecs-cli) | own Dockerfile (Alpine + release binary) | `ecs-cli` | `~/.aws` → `/root/.aws` | AWS profile vars | via `~/.aws` | Legacy |
| GitHub CLI | [github-cli](./github-cli) | own Dockerfile (Ubuntu apt `gh`) | `gh` | — (none mounted) | `GH_TOKEN` | auth inside container | Legacy |
| Gradle | [gradle](./gradle) | upstream `gradle` image | `gradle` | none (`$PWD` → `/home/gradle/project`) | — | — | Legacy |
| Mermaid CLI | [mermaid-cli](./mermaid-cli) | upstream `minlag/mermaid-cli` | `mmdc` | none (`$PWD` → `/data`) | — | — | Legacy |
| Node.js / npm | [nodejs](./nodejs) | upstream `node` image | `node`, `npm` (+`.cmd`) | none (`$PWD` → `/node`, `/npm`) | — | — | Legacy |
| Stripe CLI | [stripe-cli](./stripe-cli) | upstream `stripe/stripe-cli` | `stripe`, `stripe.cmd` | `~/.config/stripe` → `/root/.config/stripe` | Stripe keys in config | `stripe login` | Legacy |
| OpenCode | [opencode](./opencode) | own Dockerfile (npm `@opencode/cli`) | `opencode`, `opencode.cmd` | `~/.config/opencode`, `~/.local/share/opencode`, `~/.gitconfig` (ro) | provider keys in `auth.json` | `/connect` / auth.json | Available |
| GitHub Copilot CLI | [github-copilot-cli](./github-copilot-cli) | own Dockerfile (npm `@github/copilot`) | `copilot`, `copilot.cmd` | `~/.copilot`, `~/.gitconfig` (ro) | `COPILOT_GITHUB_TOKEN`, `GH_TOKEN`, `GITHUB_TOKEN` | `/login` (subscription) | Available |
| Claude Code | [claude-code](./claude-code) | own Dockerfile (native installer) | `claude`, `claude.cmd` | `~/.claude` (`CLAUDE_CONFIG_DIR`), `~/.gitconfig` (ro) | `ANTHROPIC_API_KEY`, `CLAUDE_CODE_OAUTH_TOKEN` | `/login` | Available |
| Codex CLI | [codex-cli](./codex-cli) | own Dockerfile (npm `@openai/codex`) | `codex`, `codex.cmd` | `~/.codex`, `~/.gitconfig` (ro) | `OPENAI_API_KEY` | `codex login --device-auth` | Available |
| Gemini CLI | [gemini-cli](./gemini-cli) | own Dockerfile (npm `@google/gemini-cli`) | `gemini`, `gemini.cmd` | `~/.gemini`, `~/.gitconfig` (ro) | `GEMINI_API_KEY`, `GOOGLE_API_KEY` | `/login` OAuth | Available |
| Kilo Code | [kilo-cli](./kilo-cli) | own Dockerfile (npm `@kilocode/cli`) | `kilo`, `kilo.cmd` | `~/.config/kilo`, `~/.local/share/kilo`, `~/.gitconfig` (ro) | provider keys (e.g. `OPENROUTER_API_KEY`) | `/connect` | Available |
| Cline | [cline-cli](./cline-cli) | own Dockerfile (npm `cline`) | `cline`, `cline.cmd` | `~/.cline`, `~/.gitconfig` (ro) | `ANTHROPIC_API_KEY`, `OPENAI_API_KEY`, `OPENROUTER_API_KEY`, `CLINE_API_KEY` | `cline auth` | Available |
| Pi | [pi-cli](./pi-cli) | own Dockerfile (npm `@earendil-works/pi-coding-agent`) | `pi`, `pi.cmd` | `~/.pi/agent`, `~/.gitconfig` (ro) | provider keys | `/login` | Available |
| Crush | [crush-cli](./crush-cli) | own Dockerfile (Go binary) | `crush`, `crush.cmd` | `~/.config/crush`, `~/.local/share/crush`, `~/.gitconfig` (ro) | provider keys | in-TUI prompt / env | Available |
| DeepSeek Harness | [deepseek-harness](./deepseek-harness) | own Dockerfile (npm `@deepseek-ai/dsh`, Node 24) | `dsh`, `dsh.cmd` | `~/.dsh`, `~/.gitconfig` (ro) | `DEEPSEEK_API_KEY`, `OPENROUTER_API_KEY` | Web UI / headless profile | Available |
| Oh My Pi | [oh-my-pi](./oh-my-pi) | own Dockerfile (standalone binary, SHA-verified) | `omp`, `omp.cmd` | `~/.omp/agent` | provider keys / OAuth tokens | first-run setup, `/login` | Planned |
| Grok Build | [grok-cli](./grok-cli) | own Dockerfile (x.ai installer, glibc) | `grok`, `grok.cmd` | `~/.grok` | `XAI_API_KEY` | `grok login --device-auth` | Planned |
| Muse Code | [muse-code](./muse-code) | own Dockerfile (Meta installer/binary) | `muse`, `muse.cmd` | `~/.config/muse` | `META_API_KEY` | browser sign-in or API key | Planned |
| Factory Droid | [droid-cli](./droid-cli) | own Dockerfile (npm `droid`) | `droid`, `droid.cmd` | `~/.factory` | `FACTORY_API_KEY` | browser sign-in / API key | Planned |
| Prime Agent | [prime-agent](./prime-agent) | own Dockerfile (Prime Intellect installer) | `prime-agent`, `prime-agent.cmd` | `~/.prime/agent` | provider keys, `PRIME_API_KEY` | `/login` | Planned |
| Unreal Agent | [unreal-agent](./unreal-agent) | upstream `unrea1labs/unreal-agent` or own Go build (per-layer decision) | `unreal-agent-runner`, `unreal-agent-runner.cmd` | `~/.config/unreal-agent`, `~/.local/state/unreal-agent` | `OPENAI_API_KEY`, `UNREAL_HARNESS_LLM_*` | provider env | Planned |
| fx | [fx](./fx) | own Dockerfile (pinned release binary) | `fx`, `fx.cmd` | `~/.fx` | `AI_GATEWAY_API_KEY`, `GEMINI_API_KEY` | `fx login …` | Planned |
| Ori Code | [ori-code](./ori-code) | TBD (downloaded by `ori` on first run) | TBD | `~/.ori` | `OPENROUTER_API_KEY` | `ori login` | Spike |
| ZCode | [zcode](./zcode) | TBD (build from Z.ai source; no installer) | `zcode`, `zcode.cmd` | TBD (per-layer spike) | provider key TBD | TBD | Spike |

## Deferred

Not dockerized yet (daemons/GUI don't fit the ephemeral wrapper pattern):

- **Hermes Agent** — gateway daemon (s6, own upstream Dockerfile/compose, state in `~/.hermes`); would land as a compose service, not a wrapper.
- **Antigravity CLI (`agy`)** — keyring OAuth or Gemini-API-key mode; revisit with the others.
- **Ollama** — long-running model server (GBs of models, possible GPU); would be a service others reach via `host.docker.internal:11434`.
- **OpenWork** — Ori launches its desktop GUI app; the headless `openwork` CLI is an org-admin tool, a different purpose.
- **Publishing images (GHCR)** — planned as a future layer after the CI wave; images are local-only for now.

## Security notes

- Mounted config dirs are **read-write**: the container agent can read every
  credential in them and writes (refreshed tokens, sessions) persist to your
  host. That's the hybrid-auth trade-off; keep host configs' permissions tight.
- Never bake secrets into images or pass them as CLI *arguments* (visible in
  process listings): wrappers forward env vars by name only.
- Don't run a host-installed CLI and its container twin against the same
  config/state dir simultaneously — version skew can corrupt state stores
  (SQLite/JSON). Prefer one or the other per tool.
- Containers have outbound network (agents need provider APIs) and can reach
  anything the workspace mount exposes. Only run agents in directories you
  trust, especially with auto-approve modes.

## Maintenance

- **Updates**: Renovate (`.github` config in `renovate.json`, `config:recommended`)
  proposes base-image and pinned CLI version bumps; update = merge + `docker build` again.
- **Rebuilding**: `docker build -t <directory-name> <directory-name>` (add
  `--no-cache` for a clean rebuild after base-image drift).
- **Legacy root-owned files**: old wrappers run as root, so files they created
  in `$PWD` may be root-owned on the host; reclaim with `sudo chown -R "$(id -u):$(id -g)" <path>` as needed. New v2 wrappers run as your host UID.
- **Local testing on this machine**: Docker may be exercised via the WSL
  container CLI (`wslc.exe build/run …`, Docker-compatible flags) when
  `docker` is unavailable in WSL; shipped wrappers and CI target Docker.

## Maintainer workflow (stacked PRs)

New CLIs land as **stacked PRs, one stack per wave** (Wave 1: OpenCode →
GitHub Copilot → Claude Code → Codex → Gemini CLI; then Ori-routed waves;
then spikes; finally a CI wave adding a single gated `.github/workflows/ci.yml`
— lint jobs gate a dynamic build+smoke matrix generated from `*/Dockerfile`,
with one aggregate `ci / required` check required by the `Protected Branch`
ruleset). Each CLI is one PR (multiple commits allowed) based on the branch
below it; review via the GitHub stack map, merge **bottom-up with merge
commits**. This README's table row flips from `Planned` to a link to the
directory in the same PR that adds it.

## Troubleshooting

- **`docker: command not found` (WSL)**: use Docker Desktop interop or the
  `wslc.exe` equivalents above (`C:\Program Files\WSL\wslc.exe`).
- **Wrong daemon/context**: new wrappers respect your current Docker context
  (`docker context ls`); legacy wrappers pin `--context default`.
- **Git "dubious ownership"** inside containers: v2 wrappers run as your host
  UID, which avoids it; if it appears, `git config --global --add safe.directory /workspace`
  in the project, or check the `--user` mapping.
- **Local model endpoint unreachable** (Ollama/Unsloth/etc.): use
  `host.docker.internal` in the provider `baseURL` (see Conventions).
- **TUI looks broken / no colors**: run in a real terminal (TTY is only added
  when stdin is a TTY); `TERM`/`COLORTERM` are forwarded by Bash wrappers.
