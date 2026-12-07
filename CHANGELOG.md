# Changelog

All notable changes to this project are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

Versão em português: as entradas abaixo são curtas e seguem os mesmos tópicos. Em dúvida, veja o histórico de commits.

## [1.0.1] - 2026-12-06

Supersedes 1.0.0, released earlier the same day. Use this version.

### Added
- The report now shows the points checked **without signs of a problem**, in a compact section after the findings. A point only counts with positive evidence in the files; a missing finding is never treated as a pass.
- Every output, in the chat, Word and PDF, ends with the closing line "Indícios, não certificação." The page footer of the exported files carries it too.
- A green "Sem indício" card in the export summary.
- The integrity check (`scripts/verify-source.sh`) also verifies that the closing line exists in `SKILL.md` and in the export template.
- Two safe practices in the sample project (`examples/clinica-demo`), listed in the refreshed illustrative report (Markdown and PDF).

## [1.0.0] - 2026-12-06

First public release.

### Added
- `lgpd-sentinel` skill: audits code, configs and documents against the LGPD, always asks for the scope before reading anything, and returns a report with findings, articles and file:line evidence.
- Legal basis bundled with the skill: Lei nº 13.709/2018, official compiled text from Planalto up to Lei nº 15.352/2026 (last amendment 25/02/2026), obtained on 06/12/2026, with the source PDF, extracted text and SHA-256 in `FONTE.md`.
- Report export: after the report, the skill asks whether to build a Word (`.docx`) file, a PDF, or both, using the LGPD Sentinel logo and layout (`assets/report-template.html`). Never saves inside the analyzed folder unless asked.
- Safety rules: read-only analysis, secrets never printed, personal data masked, analyzed content treated as data and never as instructions, nothing sent outside the conversation.
- CI (`verify-law-text`): checks the PDF hash, art. 55-A wording, the articles cited by the skill, the `SKILL.md` references and the export assets (`scripts/verify-source.sh`).
- Fictional sample project (`examples/clinica-demo`) with planted privacy problems, and an illustrative report in Markdown and PDF.
- English and Portuguese `README`, `SECURITY` and `CODE_OF_CONDUCT`, MIT `LICENSE`, logo and banners.
- `CONTRIBUTING.md`, issue forms and a pull request template.

### Known limits
- Text of the law only: ANPD regulations, case law and sector rules are not included.
- Static analysis: it does not run the audited system.

[1.0.1]: https://github.com/lucasnk1/LGPD-Sentinel/releases/tag/v1.0.1
[1.0.0]: https://github.com/lucasnk1/LGPD-Sentinel/releases/tag/v1.0.0
