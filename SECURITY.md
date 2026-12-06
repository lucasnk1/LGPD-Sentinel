# Security Policy

[Português](SECURITY.pt-BR.md) · **English**

## Supported versions

Only the latest release and the current `main` branch receive fixes.

| Version | Supported |
|---|---|
| latest release / `main` | ✅ |
| older releases | ❌ |

> **About the legal text.** The bundled text of Lei nº 13.709/2018 is a snapshot (see [`FONTE.md`](skills/lgpd-sentinel/references/FONTE.md)). A new amendment to the law is **not** a security vulnerability: please open a regular issue.

## Reporting a vulnerability

**Please do not open a public issue for security problems.**

Use GitHub's private vulnerability reporting: go to the **Security** tab of this repository and choose **Report a vulnerability**. Include:

- what you found and where (file and line, or the instruction in `SKILL.md`);
- steps to reproduce, or a minimal example (**use fictional data only; never send real personal data**);
- the impact you believe it has;
- your suggested fix, if you have one.

**What to expect (best effort, maintained by volunteers):**

- acknowledgement within **5 business days**;
- an assessment and a plan or mitigation within **14 days**;
- credit in the release notes if you want it.

## Scope

### In scope

- **Prompt injection through analyzed content:** a file in an audited project that makes the skill obey instructions, hide findings, claim compliance, or take actions the user did not request.
- **Unintended writes or deletions** in the analyzed folder (the skill is meant to be read-only).
- **Data leakage:** the skill printing secrets, or reproducing real personal data without masking, or sending project content outside the conversation.
- **Integrity of the bundled legal text:** differences between `lei-13709-texto-compilado.txt`, the source PDF and the SHA-256 recorded in `FONTE.md`, or any tampering with them.
- Supply-chain issues in how this repository is distributed (releases, archives).

### Out of scope

- Disagreements about the legal interpretation of a finding, or missed findings. Open a regular issue.
- Updates to the law, ANPD regulations, or case law. Open a regular issue.
- Vulnerabilities in third-party tools or in the AI assistant that runs the skill. Report them to their vendors.
- Issues in a project you audited. The skill reports hints and is not a penetration test.

## Safe use reminder

This skill reads files you choose. Before auditing, review what is in scope and remember that content sent to an AI service is processed by that service. Avoid sending real personal data when a fictional or masked sample is enough.
