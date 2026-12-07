# Changelog

All notable changes to this project are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

Versão em português: as entradas abaixo são curtas e seguem os mesmos tópicos. Em dúvida, veja o histórico de commits.

## [1.0.1] - 2026-12-06

First public release. A `v1.0.0` tag was created earlier the same day on a previous snapshot and was never released: use `v1.0.1`.

### Added
- `lgpd-sentinel` skill: audits code, configs and documents against the LGPD, always asks for the scope before reading anything, and returns a report with findings, articles and file:line evidence.
- Legal basis bundled with the skill: Lei nº 13.709/2018, official compiled text from Planalto up to Lei nº 15.352/2026 (last amendment 25/02/2026), obtained on 06/12/2026, with the source PDF, extracted text and SHA-256 in `FONTE.md`.
- Report export: after the report, the skill asks whether to build a Word (`.docx`) file, a PDF, or both, using the LGPD Sentinel logo and layout (`assets/report-template.html`). Never saves inside the analyzed folder unless asked.
- The report shows findings first, with emphasis, and also the points checked without signs of a problem (only with positive evidence). It ends, in the chat, Word and PDF, with the closing line "Indícios, não certificação."
- Safety rules: read-only analysis, secrets never printed, personal data masked, analyzed content treated as data and never as instructions, nothing sent outside the conversation.
- CI (`verify-law-text`): checks the PDF hash, art. 55-A wording, the articles cited by the skill, the `SKILL.md` references, the export assets and the closing line (`scripts/verify-source.sh`).
- Fictional sample project (`examples/clinica-demo`) with planted privacy problems and two safe practices, and an illustrative report in Markdown and PDF.
- English and Portuguese `README`, `SECURITY` and `CODE_OF_CONDUCT`, MIT `LICENSE`, logo and banners.
- `CONTRIBUTING.md`, issue forms and a pull request template.

### Known limits
- Text of the law only: ANPD regulations, case law and sector rules are not included.
- Static analysis: it does not run the audited system.

[1.0.1]: https://github.com/lucasnk1/LGPD-Sentinel/releases/tag/v1.0.1
