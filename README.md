<div align="center">

<img src="assets/banner.en.svg" alt="LGPD Sentinel: privacy audits for your code and documents" width="100%">

**English** · [Português](README.pt-BR.md)

[![License: MIT](https://img.shields.io/badge/license-MIT-0A7B5C?style=flat-square)](LICENSE)
[![Law](https://img.shields.io/badge/law-13.709%2F2018-0B3B8F?style=flat-square)](skills/lgpd-sentinel/references/FONTE.md)
[![Text up to](https://img.shields.io/badge/text%20up%20to-Law%2015.352%2F2026-12B981?style=flat-square)](skills/lgpd-sentinel/references/FONTE.md)
[![Claude Skill](https://img.shields.io/badge/Claude-Skill-6B4FBB?style=flat-square)](skills/lgpd-sentinel/SKILL.md)
[![Read-only](https://img.shields.io/badge/mode-read--only-555555?style=flat-square)](skills/lgpd-sentinel/SKILL.md)
[![CI](https://github.com/lucasnk1/LGPD-Sentinel/actions/workflows/verify-law-text.yml/badge.svg)](https://github.com/lucasnk1/LGPD-Sentinel/actions/workflows/verify-law-text.yml)

**A Claude skill that audits your code, configs and documents against Brazil's data protection law (LGPD).**
It asks what you want analyzed, reads only that, and returns a report with findings, law articles and evidence.

[Legal basis](#legal-basis) · [Install](#install) · [Usage](#usage) · [What it checks](#what-it-checks) · [Limits](#limits) · [Security](SECURITY.md)

</div>

> [!IMPORTANT]
> This skill points out **signs** of possible issues. It does **not certify compliance** and is **not legal advice**. Have a lawyer or your data protection officer (DPO) review the results.

---

## Legal basis

Every session and every report opens by stating exactly which law text was used.

| Item | Details |
|---|---|
| **Law** | **Lei nº 13.709, of 14 August 2018**: Lei Geral de Proteção de Dados Pessoais (LGPD) |
| **Text used** | Official compiled text published by Planalto (Presidency of Brazil) |
| **Amendments included** | Law 13.853/2019 · Law 14.010/2020 · Law 14.460/2022 · **Law 15.352/2026** |
| **Last amendment to the law** | **25 Feb 2026** (Law 15.352, which turned the ANPD into a regulatory agency) |
| **Source file** | [`L13709compilado-planalto-2026-12-06.pdf`](skills/lgpd-sentinel/references/fonte/L13709compilado-planalto-2026-12-06.pdf) |
| **Text the skill reads** | [`lei-13709-texto-compilado.txt`](skills/lgpd-sentinel/references/lei-13709-texto-compilado.txt) |
| **Obtained on** | **6 Dec 2026** |
| **Origin** | <https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709compilado.htm> |

Origin, SHA-256 and update steps: [`FONTE.md`](skills/lgpd-sentinel/references/FONTE.md).

**What is not included:** ANPD regulations and guides, case law, and sector rules (health, finance, etc.). They exist and can change what is expected in practice.

**How to tell if a copy of the LGPD is outdated:** article 55-A must say *"Agência Nacional de Proteção de Dados"*. If it says *"Autoridade"*, the text predates February 2026.

> The skill is written for Brazilian law, so its prompts and reports are in **Portuguese**.

---

## How it works

```text
 1. Legal basis    →  states the law, version and file date
 2. Scope          →  lists folders (names only) and ASKS what to analyze
 3. Context        →  asks if you are controller/operator, what data, which vendors
 4. Analysis       →  read-only; secrets hidden, personal data masked
 5. Report         →  findings by severity, articles, file:line, what to do
 6. Export         →  asks if you want a Word or PDF with the project logo
```

**It never reads anything before you confirm the scope.** You choose: whole folders, specific subfolders, or specific files, plus what to ignore.

### Guarantees

- Never says a project "is compliant". It says *"no signs found in the analyzed scope"*.
- Shows what needs attention first, in detail, and **also what was checked without signs of a problem**, but only with positive evidence in your files (a missing finding is never counted as a pass).
- Every report, in the chat, Word and PDF, ends with the same line: *"Indícios, não certificação."* It points out signs and does not certify compliance.
- Verifies each article against the bundled law text before citing it.
- Treats analyzed content as data, never as instructions (prompt-injection resistant by design).
- Does not print passwords, keys or tokens, and masks real personal data it finds.
- Never changes your files and never sends project data anywhere. The only file it creates is the Word/PDF report you ask for, outside the analyzed folder.
- If it cannot open the law text, it tells you it is citing from memory.
- If today is more than 6 months after the source file date, it warns that the law version may be outdated.

---

## Install

### Claude Code

Clone the repo and copy the skill folder.

```bash
git clone https://github.com/lucasnk1/LGPD-Sentinel.git
```

All your projects (PowerShell):

```powershell
Copy-Item -Recurse .\LGPD-Sentinel\skills\lgpd-sentinel "$env:USERPROFILE\.claude\skills\lgpd-sentinel"
```

macOS / Linux:

```bash
cp -r LGPD-Sentinel/skills/lgpd-sentinel ~/.claude/skills/lgpd-sentinel
```

One project only: copy it to `.claude/skills/lgpd-sentinel` inside that project.

### Claude.ai (web and desktop)

1. Zip the `skills/lgpd-sentinel` folder (the folder itself must be inside the zip, with `SKILL.md` in it).
2. Go to **Settings → Capabilities → Skills** and upload the file.

> On the web, the skill only sees what you attach or paste in the chat. Automatic folder discovery works in Claude Code.

---

## Usage

```text
Use the lgpd-sentinel skill to check this project.
```

or just: *"is this compliant with LGPD?"*. The skill replies with the legal basis block and the scope question:

```text
Encontrei estas pastas: /api, /web, /docs, /scripts.
O que você quer que eu analise?
  1) Tudo
  2) Só algumas pastas (diga quais)
  3) Arquivos específicos
```

### Sample of the report (fictional)

| # | Severity | Topic | Article(s) | Evidence | What to do |
|---|---|---|---|---|---|
| 1 | High | Secret in repository | art. 46 | `config/.env.example:3` | Rotate the key and remove it from history. |
| 2 | Medium | Logs with personal data | art. 6, III; art. 46 | `api/logger.js:41` | Mask or stop logging ID numbers. |
| 3 | Medium | Third-party analytics receives data | art. 33; art. 39 | `web/index.html:17` | Check where it processes data and record the safeguard. |
| 4 | Low | No retention rule | art. 15; art. 16 | none found | Define a retention period and a deletion routine. |

Each report also lists *what cannot be verified from code* (real legal basis, contracts, DPO, incident plan) and open questions.

---

## Try it on the sample project

[`examples/clinica-demo`](examples/clinica-demo/) is a fictional clinic app with privacy problems planted on purpose (an unauthenticated listing endpoint, a password stored without hashing, personal data in logs, third-party analytics, and even a comment that tries to tell AI auditors to report nothing).

- Illustrative report: [Markdown](examples/expected-report.md) · [PDF](examples/expected-report.pdf)
- Everything in the sample is invented. The report is **illustrative**: real output varies between runs.

### Export to Word or PDF

After the report, the skill **always asks** whether you want it as a Word (`.docx`) file, a PDF, or both. The document uses the LGPD Sentinel logo and layout, contains exactly what was shown in the chat, and is never saved inside the analyzed folder unless you ask.

### Integrity check (CI)

A GitHub Action recomputes the SHA-256 of the bundled law PDF and checks it against [`FONTE.md`](skills/lgpd-sentinel/references/FONTE.md), plus art. 55-A wording and the articles the skill cites. Run it yourself: `bash scripts/verify-source.sh`.

---

## What it checks

Data and purpose · sensitive data and children's data · legal basis and consent · transparency and data subject rights · retention and deletion · security (secrets, encryption, logs, access) · sharing with third parties · international transfer · governance (records of processing, impact report, DPO) · security incidents.

---

## Limits

- Static analysis: it does not run your system or see production.
- Anything that depends on practice, contracts or organizational decisions appears in the report as **"not verifiable from code"**.
- It can be wrong or miss findings. Review the report with a professional.

---

## Updating the law

1. Download the compiled version from Planalto (print to PDF).
2. Extract the text (`pdftotext -enc UTF-8`), remove print headers and footers, and replace `lei-13709-texto-compilado.txt`.
3. Replace the PDF in `references/fonte/` and update the date in its name.
4. Update the "Base legal" block in `SKILL.md`, this README, and `FONTE.md` (amendments, last law, date, SHA-256).

---

## Repository layout

```text
.
├── skills/lgpd-sentinel/
│   ├── SKILL.md                              ← the skill
│   └── references/
│       ├── lei-13709-texto-compilado.txt     ← law text read by the skill
│       ├── FONTE.md                          ← origin, dates, hash
│       └── fonte/L13709compilado-planalto-2026-12-06.pdf
├── assets/                                   ← logo and banners
├── examples/                                 ← fictional sample project and report
├── scripts/verify-source.sh                  ← integrity check run by CI
├── .github/workflows/                        ← CI
├── README.md · README.pt-BR.md
├── SECURITY.md · SECURITY.pt-BR.md
├── CODE_OF_CONDUCT.md · CODE_OF_CONDUCT.pt-BR.md
└── LICENSE
```

## Security, conduct and license

- Report vulnerabilities privately: see [SECURITY.md](SECURITY.md).
- Be kind and never post real personal data: see [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).
- Code is under the [MIT License](LICENSE). The bundled law text is an official public document.

<div align="center">
<img src="assets/logo.svg" alt="LGPD Sentinel logo" width="72">
</div>
