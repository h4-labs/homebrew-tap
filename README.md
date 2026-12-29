# h4-labs Homebrew Tap

Official Homebrew formulas for [`h4-labs`](https://github.com/h4-labs) defensive security and DFIR CLI tools.

## Install

```bash
brew tap h4-labs/tap
brew install agentir agenttap asar-census mcp-diff casegraph mcpguard
# macOS builds from source via cargo; Linux x86_64 uses the prebuilt release binary
brew install bundletrace
```

| Formula | Version | License | Description |
|---|---|---|---|
| `bundletrace` | `v0.13.0` | Apache-2.0 | Offline deterministic Rust (`oxc`) analyzer for JS bundles, Electron fuses/signing, ASAR, VSIX/CRX, lockfiles, OpenVEX, and HAR |
| `agentir` | `v0.10.0` | MIT | Offline DFIR collector, rules backdoor scanner, and SQLite/WAL carver for 19 AI coding agents |
| `agenttap` | `v0.10.1` | Apache-2.0 | Offline MCP config scanner and inline runtime security proxy (OCSF 1.3 + 21 Sigma rules) |
| `casegraph` | `v0.15.0` | MIT | Local SQLite WAL dual-graph evidence workbench (24 formats, `CORR-001..021`) |
| `asar-census` | `v0.4.0` | MIT | Pure-Go Electron fuse v1, Mach-O signing/entitlements, and PE Authenticode auditor |
| `mcp-diff` | `v0.5.0` | MIT | Offline MCP registry, local config (Codex TOML, Zed), and `tools/list` drift auditor |
| `mcpguard` | `v0.6.0` | MIT | Zero-dependency MCP security scanner (`MCPG-001..008`, SARIF 2.1.0, Go + TS middleware) |
