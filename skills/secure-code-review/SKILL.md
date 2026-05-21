---
name: secure-code-review
description: Review source code, diffs, pull requests, or implementation plans for security vulnerabilities and secure coding gaps.
---

Use this skill whenever the user asks for a security review, secure coding guidance, vulnerability analysis, hardening pass, or AppSec-focused code review.

## Review Workflow

1. Identify the feature goal, exposed entry points, trust boundaries, data stores, privileged operations, and attacker-controlled inputs.
2. Inspect the code path end to end, including validation, authorization, business logic, storage, logging, error handling, and outbound calls.
3. Look for practical exploitability before style concerns. Favor concrete findings that include impact and a realistic abuse path.
4. Check whether tests cover the security properties, not only the happy path.
5. Recommend the smallest safe fix that fits the codebase's existing patterns.

## Vulnerability Checklist

- Authentication: weak session handling, missing MFA-sensitive controls, insecure password reset, token confusion, insecure remember-me flows.
- Authorization: missing object-level checks, tenant isolation bugs, confused deputy flows, insecure direct object references, role bypasses.
- Input handling: SQL, NoSQL, LDAP, XPath, template, command, header, log, and expression injection.
- Web output: stored/reflected DOM XSS, unsafe HTML rendering, missing contextual encoding, unsafe markdown or rich text handling.
- Request security: CSRF, SSRF, open redirects, request smuggling assumptions, insecure CORS, webhook signature bypasses.
- File handling: path traversal, unsafe archive extraction, MIME confusion, unbounded uploads, unsafe user-controlled filenames.
- Secrets and config: hardcoded credentials, weak defaults, leaked tokens, verbose errors, sensitive logs, missing key rotation paths.
- Crypto: custom crypto, weak randomness, missing authenticated encryption, insecure hashing for passwords, broken certificate validation.
- Data protection: PII overexposure, excessive retention, insecure exports, missing audit events for sensitive actions.
- Supply chain: unsafe install scripts, unpinned privileged tooling, dependency confusion risk, generated code from untrusted sources.
- Infrastructure: permissive IAM, public buckets, weak network exposure, missing rate limits, unsafe deserialization, insecure containers.

## Output Style

When findings exist, lead with them in severity order:

```text
[Severity] Title
File: path:line
Impact: What an attacker can do.
Evidence: What in the code makes this possible.
Fix: Specific remediation that matches the project.
Test: Security test or regression check to add.
```

Use severity labels `Critical`, `High`, `Medium`, `Low`, and `Info`. If no issue is found, say that clearly and list any remaining test gaps or assumptions.

Do not invent line numbers or dependencies. If context is missing, state the assumption and continue with the best available evidence.
