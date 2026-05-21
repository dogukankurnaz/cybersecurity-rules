#!/usr/bin/env bash
set -euo pipefail

payload="$(cat || true)"

if command -v jq >/dev/null 2>&1; then
  file_path="$(printf '%s' "$payload" | jq -r '.tool_input.file_path // .tool_input.path // .tool_input.target_file // empty' 2>/dev/null || true)"
else
  file_path=""
fi

if [ -z "${file_path:-}" ] || [ ! -f "$file_path" ]; then
  exit 0
fi

case "$file_path" in
  *.md|*.mdc|*.txt|*.json|*.yml|*.yaml|*.env|*.js|*.jsx|*.ts|*.tsx|*.py|*.rb|*.php|*.go|*.java|*.cs|*.rs|*.sh|*.tf|Dockerfile|*.dockerfile)
    ;;
  *)
    exit 0
    ;;
esac

secret_pattern='(AKIA[0-9A-Z]{16}|-----BEGIN (RSA |EC |OPENSSH |DSA |PRIVATE )?PRIVATE KEY-----|xox[baprs]-[A-Za-z0-9-]{10,}|gh[pousr]_[A-Za-z0-9_]{30,}|sk-[A-Za-z0-9]{20,}|api[_-]?key[[:space:]]*[:=][[:space:]]*["'\''][^"'\'']{12,}["'\'']|password[[:space:]]*[:=][[:space:]]*["'\''][^"'\'']{8,}["'\''])'
risk_pattern='(dangerouslySetInnerHTML|innerHTML[[:space:]]*=|eval[[:space:]]*\(|new Function[[:space:]]*\(|child_process\.exec|subprocess\.(Popen|run|call)\(|shell=True|verify=False|rejectUnauthorized[[:space:]]*:[[:space:]]*false)'

if grep -nE "$secret_pattern" "$file_path" >/tmp/cursor-rules-cyber-secrets.$$ 2>/dev/null; then
  echo "[secure-code-cyber] Possible secret material detected in $file_path:" >&2
  sed -n '1,10p' /tmp/cursor-rules-cyber-secrets.$$ >&2
  echo "[secure-code-cyber] Move real secrets to a secret manager or environment configuration before committing." >&2
fi

if grep -nE "$risk_pattern" "$file_path" >/tmp/cursor-rules-cyber-risk.$$ 2>/dev/null; then
  echo "[secure-code-cyber] Security-sensitive sink detected in $file_path:" >&2
  sed -n '1,10p' /tmp/cursor-rules-cyber-risk.$$ >&2
  echo "[secure-code-cyber] Confirm validation, encoding, sandboxing, and authorization around this code path." >&2
fi

rm -f /tmp/cursor-rules-cyber-secrets.$$ /tmp/cursor-rules-cyber-risk.$$
exit 0
