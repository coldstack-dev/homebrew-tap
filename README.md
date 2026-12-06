# ColdStack Homebrew Tap

Official Homebrew tap for [ColdMemory](https://coldstack.dev) (`ColdStack-dev/coldstack`), local-first AI agent memory with live `file:line` disk grounding, Keyed Decision Ledger, and single-tool MCP over pure Python stdlib.

## Install

```bash
brew tap coldstack-dev/tap
brew install coldstack-dev/tap/coldmemory
```

Or in one command:

```bash
brew install coldstack-dev/tap/coldmemory
```

## Quick Start

```bash
coldmemory init ~/notes --apply
coldmemory doctor --local-unsigned
```

## Upgrade

```bash
brew update
brew upgrade coldmemory
```

## Uninstall

```bash
brew uninstall coldmemory
brew untap coldstack-dev/tap
```

## License

Apache-2.0. Source repository: [ColdStack-dev/coldstack](https://github.com/ColdStack-dev/coldstack).
