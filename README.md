# h4-labs Homebrew Tap

Official Homebrew formulas for [`h4-labs`](https://github.com/h4-labs) defensive security and DFIR CLI tools.

## Install

```bash
brew tap h4-labs/tap
brew install agentir agenttap asar-census mcp-diff casegraph mcpguard
# Linux x86_64 binary currently published for bundletrace
brew install bundletrace
```

| Formula | Version | License | Description |
|---|---|---|---|
| `bundletrace` | `v0.4.0` | Apache-2.0 | Offline deterministic Rust (`oxc`) analyzer for JS bundles, ASAR, VSIX/CRX, and HAR (Linux x86_64 binary) |
| `agentir` | `v0.9.0` | MIT | Offline DFIR collector and SQLite/WAL carver for 19 AI coding agents |
| `agenttap` | `v0.8.0` | Apache-2.0 | Offline MCP config scanner and inline runtime security proxy |
| `casegraph` | `v0.10.0` | MIT | Local SQLite WAL dual-graph evidence workbench |
| `asar-census` | `v0.3.0` | MIT | Pure-Go Electron fuse wire and `app.asar` security auditor |
| `mcp-diff` | `v0.4.0` | MIT | Offline MCP registry, local config, and `tools/list` drift auditor |
| `mcpguard` | `v0.5.0` | MIT | Zero-dependency MCP security scanner (SARIF 2.1.0, CLI) |
