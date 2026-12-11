# homebrew-chump

Official Homebrew tap for **[Chump](https://github.com/repairman29/chump)** — a local-first Rust coordinator, pre-commit file-lease firewall, and provider failover router for running multiple coding agents (Claude Code, Codex CLI, OpenCode, Aider, goose, Ollama) on one repository without merge stomps.

## Install

```bash
brew install repairman29/chump/chump
brew install repairman29/chump/chumpd   # background daemon (for `chump service install` / `chump up`)
```

Verify your install:

```bash
chump --version && chump doctor
```

## Links

- **Source & Docs:** https://github.com/repairman29/chump
- **Website:** https://repairman29.github.io/chump/
- **License:** AGPL-3.0-only for the `chump` binary; reusable library crates are Apache-2.0.
