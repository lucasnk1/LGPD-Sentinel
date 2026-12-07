# Contributing

[Português](#contribuindo) · **English**

Thanks for helping. This is a compliance-related skill, so accuracy and honesty matter more than volume.

## Ground rules

- Follow the [Code of Conduct](CODE_OF_CONDUCT.md).
- **Never post real personal data** (names, ID numbers, health data, credentials) in issues, pull requests or examples. Use fictional or masked data.
- Report security problems privately, not as issues: see [SECURITY.md](SECURITY.md).

## Good first contributions

- A **missed or false finding**: open the "Missed or false finding" form, with a minimal fictional example.
- **The law was amended**: open the "Law update" form with the link to the new compiled text.
- Improve the checklist in `skills/lgpd-sentinel/SKILL.md` or add a case to `examples/`.
- Translations and typo fixes.

## Changing the skill

1. Edit `skills/lgpd-sentinel/SKILL.md` (keep `name` equal to the folder name).
2. Any article you cite must exist in `references/lei-13709-texto-compilado.txt`. Check it before citing.
3. Run the integrity check:

   ```bash
   bash scripts/verify-source.sh
   ```

4. If behavior changes, update both READMEs and `CHANGELOG.md`.

## Updating the law text

Follow "Updating the law" in the [README](README.md): replace the PDF and the extracted text, update the date in the file name, the "Base legal" blocks (`SKILL.md`, both READMEs, `assets/report-template.html` footer), and `FONTE.md` with the new SHA-256. The CI fails if the hash does not match.

## Pull requests

- Keep each PR focused on one change, with a clear title.
- Explain what changed and why, and how you checked it.
- The CI must pass.

---

# Contribuindo

[English](#contributing) · **Português**

Obrigado por ajudar. Esta é uma skill ligada a conformidade, então precisão e honestidade valem mais que volume.

## Regras básicas

- Siga o [Código de Conduta](CODE_OF_CONDUCT.pt-BR.md).
- **Nunca publique dados pessoais reais** (nomes, documentos, dados de saúde, credenciais) em issues, pull requests ou exemplos. Use dados fictícios ou mascarados.
- Relate problemas de segurança em privado, não como issue: veja [SECURITY.pt-BR.md](SECURITY.pt-BR.md).

## Boas primeiras contribuições

- Um **achado perdido ou falso**: abra o formulário "Missed or false finding", com um exemplo fictício mínimo.
- **A lei foi alterada**: abra o formulário "Law update" com o link do novo texto compilado.
- Melhorar o checklist em `skills/lgpd-sentinel/SKILL.md` ou acrescentar um caso em `examples/`.
- Traduções e correções de texto.

## Alterando a skill

1. Edite `skills/lgpd-sentinel/SKILL.md` (mantenha `name` igual ao nome da pasta).
2. Todo artigo citado precisa existir em `references/lei-13709-texto-compilado.txt`. Confira antes de citar.
3. Rode a verificação de integridade:

   ```bash
   bash scripts/verify-source.sh
   ```

4. Se o comportamento mudar, atualize os dois READMEs e o `CHANGELOG.md`.

## Atualizando o texto da lei

Siga "Como atualizar a lei" no [README em português](README.pt-BR.md): troque o PDF e o texto extraído, atualize a data no nome do arquivo, os blocos "Base legal" (`SKILL.md`, os dois READMEs, rodapé de `assets/report-template.html`) e o `FONTE.md` com o novo SHA-256. O CI falha se o hash não bater.

## Pull requests

- Mantenha cada PR focado em uma mudança, com título claro.
- Explique o que mudou, por quê e como você verificou.
- O CI precisa passar.
