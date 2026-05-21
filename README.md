# Secure Code Cyber

Security-first Cursor plugin for safer application development. It bundles Cursor rules, AppSec skills, specialized security agents, and a lightweight local hook that warns about common secret patterns and dangerous sinks after file edits.

## What It Includes

- `skills/secure-code-review`: AppSec-focused review workflow for code, diffs, and implementation plans.
- `skills/threat-model`: Lightweight STRIDE-based threat modeling for features, APIs, services, and integrations.
- `agents/security-reviewer`: Specialized security reviewer for vulnerable code paths and pull requests.
- `agents/appsec-architect`: Security architecture assistant for controls, trust boundaries, and acceptance criteria.
- `rules/*.mdc`: Cursor rules for secure defaults, web app security, secrets, supply chain, and AI-generated code.
- `hooks/hooks.json`: Post-edit hook that runs `scripts/security_changed_file_check.sh` when supported by the host.
- `.cursor-plugin/plugin.json`: Cursor-native plugin manifest.
- `.plugin/plugin.json`: Vendor-neutral Open Plugins manifest.

## Directory Layout

```text
cursor-rules-cyber/
├── .cursor-plugin/
│   └── plugin.json
├── .plugin/
│   └── plugin.json
├── skills/
│   ├── secure-code-review/
│   │   └── SKILL.md
│   └── threat-model/
│       └── SKILL.md
├── agents/
│   ├── appsec-architect.md
│   └── security-reviewer.md
├── hooks/
│   └── hooks.json
├── rules/
│   ├── ai-generated-code-security.mdc
│   ├── dependency-and-supply-chain.mdc
│   ├── secrets-and-config.mdc
│   ├── security-by-default.mdc
│   └── web-app-security.mdc
├── scripts/
│   └── security_changed_file_check.sh
├── .mcp.json
├── .lsp.json
├── CHANGELOG.md
├── LICENSE
└── README.md
```

## Usage

Install or load this repository as a Cursor plugin. The plugin namespace is:

```text
cursor-rules-cyber
```

Example skill calls:

```text
/cursor-rules-cyber:secure-code-review
/cursor-rules-cyber:threat-model
```

The rules are designed to guide day-to-day code generation and review. They are intentionally framework-neutral and focus on controls that matter across most modern applications.

## Security Scope

This plugin helps catch common secure coding issues, but it is not a replacement for professional security testing. Pair it with code review, dependency scanning, SAST, DAST, secret scanning, threat modeling, and production monitoring.

## Publishing

This repository is structured for Cursor plugin submission. The primary manifest is:

```text
.cursor-plugin/plugin.json
```

The vendor-neutral Open Plugins manifest is also included:

```text
.plugin/plugin.json
```
