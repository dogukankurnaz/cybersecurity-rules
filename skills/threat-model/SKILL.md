---
name: threat-model
description: Build lightweight threat models for new features, APIs, services, integrations, and architecture changes before implementation.
---

Use this skill when the user is designing or changing a feature and wants to understand security risks before or during implementation.

## Threat Modeling Workflow

1. Define the asset: data, capability, account action, business process, or infrastructure component being protected.
2. Map actors: anonymous users, authenticated users, admins, service accounts, third-party systems, insiders, and compromised dependencies.
3. Draw the data flow in words: inputs, transformations, storage, outbound calls, logs, queues, and trust boundaries.
4. Analyze threats using STRIDE as a prompt, then translate only realistic threats into concrete engineering requirements.
5. Define mitigations that can be implemented and verified in this codebase.
6. Convert important mitigations into tests, monitoring, or release gates.

## STRIDE Prompts

- Spoofing: Can an attacker pretend to be another user, service, tenant, or webhook sender?
- Tampering: Can input, state, storage, queue messages, or client-side claims be modified without detection?
- Repudiation: Are sensitive actions auditable with enough integrity and context?
- Information disclosure: Can secrets, PII, internal metadata, stack traces, or tenant data leak?
- Denial of service: Can an attacker trigger expensive work, unbounded storage, lock contention, or retry storms?
- Elevation of privilege: Can a lower-privileged actor reach admin, owner, service, or cross-tenant capabilities?

## Deliverable

Return a compact model with:

- Assets
- Entry points
- Trust boundaries
- Top threats
- Required controls
- Security tests
- Open questions

Keep the model actionable. Avoid generic lists unless they map to the feature being designed.
