# homebrew-chump

Official Homebrew tap for **[Chump](https://github.com/repairman29/chump)** — a local-first Rust coordinator, pre-commit file-lease firewall, and provider failover router for running multiple coding agents (Claude Code, Codex CLI, OpenCode, Aider, goose, Ollama) on one repository without merge stomps.

Prebuilt binaries are provided for macOS (Apple Silicon and Intel) and Linux (x86_64 and ARM64).

## Formulas

| Formula      | What it installs |
| ------------ | ---------------- |
| `chump`      | The `chump` CLI (plus helper binaries `bandit-replay`, `chump-consensus-aggregator-daemon`, `fleet-ws-echo`, `quantum-tool-choice`) |
| `chumpd`     | Background supervisor daemon (used by `chump service install` / `chump up`) |
| `chump-ship` | Ship / bot-merge pipeline executor |

## Install

```bash
brew install repairman29/chump/chump
brew install repairman29/chump/chumpd       # optional: background daemon
brew install repairman29/chump/chump-ship   # optional: ship pipeline executor
```

Or tap once and use short names:

```bash
brew tap repairman29/chump
brew install chump chumpd
```

Verify your install:

```bash
chump --version
chumpd --version
```

## Upgrade

```bash
brew update
brew upgrade chump chumpd chump-ship   # upgrade whichever you installed
```

## Uninstall

```bash
brew uninstall chump chumpd chump-ship
brew untap repairman29/chump
```

## Links

- **Source & Docs:** https://github.com/repairman29/chump
- **Releases:** https://github.com/repairman29/chump/releases
- **Website:** https://repairman29.github.io/chump/
- **License:** AGPL-3.0-only for the `chump` binary; reusable library crates are Apache-2.0.
