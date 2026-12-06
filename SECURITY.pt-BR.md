# Política de Segurança

**Português** · [English](SECURITY.md)

## Versões suportadas

Somente a última versão publicada e o ramo `main` atual recebem correções.

| Versão | Suportada |
|---|---|
| última versão / `main` | ✅ |
| versões anteriores | ❌ |

> **Sobre o texto da lei.** O texto da Lei nº 13.709/2018 incluído aqui é uma fotografia de uma data (veja [`FONTE.md`](skills/lgpd-sentinel/references/FONTE.md)). Uma nova alteração da lei **não** é vulnerabilidade de segurança: abra uma issue comum.

## Como relatar uma vulnerabilidade

**Não abra issue pública para problemas de segurança.**

Use o relato privado de vulnerabilidades do GitHub: abra a aba **Security** deste repositório e escolha **Report a vulnerability**. Inclua:

- o que você encontrou e onde (arquivo e linha, ou a instrução no `SKILL.md`);
- passos para reproduzir ou um exemplo mínimo (**use somente dados fictícios; nunca envie dados pessoais reais**);
- o impacto que você acredita que isso tem;
- sua sugestão de correção, se tiver.

**O que esperar (melhor esforço, mantido por voluntários):**

- confirmação de recebimento em até **5 dias úteis**;
- avaliação e plano ou mitigação em até **14 dias**;
- crédito nas notas de versão, se você quiser.

## Escopo

### Dentro do escopo

- **Injeção de prompt por conteúdo analisado:** um arquivo de um projeto auditado que faça a skill obedecer instruções, esconder achados, declarar conformidade ou executar ações que o usuário não pediu.
- **Escritas ou exclusões não intencionais** na pasta analisada (a skill deve ser somente leitura).
- **Vazamento de dados:** a skill imprimindo segredos, reproduzindo dados pessoais reais sem mascarar ou enviando conteúdo do projeto para fora da conversa.
- **Integridade do texto legal incluído:** diferenças entre `lei-13709-texto-compilado.txt`, o PDF de origem e o SHA-256 registrado em `FONTE.md`, ou qualquer adulteração deles.
- Problemas de cadeia de suprimentos na distribuição deste repositório (releases, arquivos compactados).

### Fora do escopo

- Divergências sobre a interpretação jurídica de um achado, ou achados que passaram batido. Abra uma issue comum.
- Atualizações da lei, regulamentos da ANPD ou jurisprudência. Abra uma issue comum.
- Vulnerabilidades em ferramentas de terceiros ou no assistente de IA que executa a skill. Relate aos fornecedores.
- Problemas em um projeto que você auditou. A skill aponta indícios e não é um teste de intrusão.

## Lembrete de uso seguro

Esta skill lê os arquivos que você escolher. Antes de auditar, revise o que está no escopo e lembre que o conteúdo enviado a um serviço de IA é processado por esse serviço. Evite enviar dados pessoais reais quando uma amostra fictícia ou mascarada bastar.
