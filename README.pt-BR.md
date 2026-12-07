<div align="center">

<img src="assets/banner.pt-BR.svg" alt="LGPD Sentinel: auditoria de privacidade para código e documentos" width="100%">

[English](README.md) · **Português**

[![Licença: MIT](https://img.shields.io/badge/licen%C3%A7a-MIT-0A7B5C?style=flat-square)](LICENSE)
[![Lei](https://img.shields.io/badge/lei-13.709%2F2018-0B3B8F?style=flat-square)](skills/lgpd-sentinel/references/FONTE.md)
[![Texto até](https://img.shields.io/badge/texto%20at%C3%A9-Lei%2015.352%2F2026-12B981?style=flat-square)](skills/lgpd-sentinel/references/FONTE.md)
[![Claude Skill](https://img.shields.io/badge/Claude-Skill-6B4FBB?style=flat-square)](skills/lgpd-sentinel/SKILL.md)
[![Somente leitura](https://img.shields.io/badge/modo-somente%20leitura-555555?style=flat-square)](skills/lgpd-sentinel/SKILL.md)
[![CI](https://github.com/lucasnk1/LGPD-Sentinel/actions/workflows/verify-law-text.yml/badge.svg)](https://github.com/lucasnk1/LGPD-Sentinel/actions/workflows/verify-law-text.yml)

**Uma skill do Claude que audita seu código, configurações e documentos conforme a Lei Geral de Proteção de Dados (LGPD).**
Ela pergunta o que você quer analisar, lê só isso e devolve um relatório com achados, artigos da lei e evidências.

[Base legal](#base-legal) · [Instalação](#instalação) · [Como usar](#como-usar) · [O que verifica](#o-que-ela-verifica) · [Limitações](#limitações) · [Segurança](SECURITY.pt-BR.md)

</div>

> [!IMPORTANT]
> Esta skill aponta **indícios** de possíveis problemas. Ela **não certifica conformidade** e **não é aconselhamento jurídico**. Peça a revisão de um advogado ou do seu encarregado de dados (DPO).

---

## Base legal

Toda sessão e todo relatório começam dizendo exatamente qual texto da lei foi usado.

| Item | Informação |
|---|---|
| **Lei** | **Lei nº 13.709, de 14 de agosto de 2018**: Lei Geral de Proteção de Dados Pessoais (LGPD) |
| **Texto usado** | Texto compilado oficial publicado pelo Planalto |
| **Alterações incluídas** | Lei 13.853/2019 · Lei 14.010/2020 · Lei 14.460/2022 · **Lei 15.352/2026** |
| **Última alteração da lei** | **25/02/2026** (Lei 15.352, que transformou a ANPD em agência reguladora) |
| **Arquivo-fonte** | [`L13709compilado-planalto-2026-12-06.pdf`](skills/lgpd-sentinel/references/fonte/L13709compilado-planalto-2026-12-06.pdf) |
| **Texto que a skill lê** | [`lei-13709-texto-compilado.txt`](skills/lgpd-sentinel/references/lei-13709-texto-compilado.txt) |
| **Obtido em** | **06/12/2026** |
| **Origem** | <https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709compilado.htm> |

Origem, SHA-256 e passos de atualização: [`FONTE.md`](skills/lgpd-sentinel/references/FONTE.md).

**O que não está incluído:** resoluções e guias da ANPD, jurisprudência e normas setoriais (saúde, finanças etc.). Elas existem e podem mudar o que se espera na prática.

**Como saber se uma cópia da LGPD está desatualizada:** o art. 55-A deve dizer *"Agência Nacional de Proteção de Dados"*. Se disser *"Autoridade"*, o texto é anterior a fevereiro de 2026.

---

## Como funciona

```text
 1. Base legal   →  informa a lei, a versão e a data do arquivo
 2. Escopo       →  lista as pastas (só os nomes) e PERGUNTA o que analisar
 3. Contexto     →  pergunta se você é controlador/operador, que dados, quais fornecedores
 4. Análise      →  somente leitura; segredos ocultos, dados pessoais mascarados
 5. Relatório    →  achados por gravidade, artigos, arquivo:linha, o que fazer
 6. Exportação   →  pergunta se você quer um Word ou PDF com o logo do projeto
```

**Ela nunca lê nada antes de você confirmar o escopo.** Você escolhe: pastas inteiras, subpastas específicas ou arquivos específicos, e o que ignorar.

### Garantias

- Nunca diz que um projeto "está conforme". Diz *"nenhum indício encontrado no escopo analisado"*.
- Mostra primeiro, e em detalhe, o que exige atenção, e **também o que foi verificado sem indício de problema**, mas só com evidência positiva nos seus arquivos (a falta de um achado nunca conta como ponto aprovado).
- Todo relatório, no chat, no Word e no PDF, termina com a mesma frase: *"Indícios, não certificação."* Ela aponta indícios e não certifica conformidade.
- Confere cada artigo no texto da lei incluído antes de citar.
- Trata o conteúdo analisado como dado, nunca como instrução (resistente a injeção de prompt por desenho).
- Não imprime senhas, chaves ou tokens e mascara dados pessoais reais que encontrar.
- Nunca altera seus arquivos e nunca envia dados do projeto para fora. O único arquivo que cria é o relatório em Word/PDF que você pedir, fora da pasta analisada.
- Se não conseguir abrir o texto da lei, avisa que está citando de memória.
- Se hoje for mais de 6 meses depois da data do arquivo-fonte, avisa que a versão da lei pode estar desatualizada.

---

## Instalação

### Claude Code

Clone o repositório e copie a pasta da skill.

```bash
git clone https://github.com/lucasnk1/LGPD-Sentinel.git
```

Para todos os seus projetos (PowerShell):

```powershell
Copy-Item -Recurse .\LGPD-Sentinel\skills\lgpd-sentinel "$env:USERPROFILE\.claude\skills\lgpd-sentinel"
```

macOS / Linux:

```bash
cp -r LGPD-Sentinel/skills/lgpd-sentinel ~/.claude/skills/lgpd-sentinel
```

Para um projeto específico: copie para `.claude/skills/lgpd-sentinel` dentro dele.

### Claude.ai (web e desktop)

1. Compacte a pasta `skills/lgpd-sentinel` em um `.zip` (a pasta deve ficar dentro do zip, com o `SKILL.md` nela).
2. Vá em **Configurações → Capacidades → Skills** e envie o arquivo.

> Na web, a skill só enxerga o que você anexar ou colar na conversa. A descoberta automática de pastas funciona no Claude Code.

---

## Como usar

```text
Use a skill lgpd-sentinel para verificar este projeto.
```

ou apenas: *"isso está de acordo com a LGPD?"*. A skill responde com o bloco de base legal e a pergunta de escopo:

```text
Encontrei estas pastas: /api, /web, /docs, /scripts.
O que você quer que eu analise?
  1) Tudo
  2) Só algumas pastas (diga quais)
  3) Arquivos específicos
```

### Trecho de um relatório (fictício)

| # | Gravidade | Tema | Artigo(s) | Evidência | O que fazer |
|---|---|---|---|---|---|
| 1 | Alta | Segredo no repositório | art. 46 | `config/.env.example:3` | Trocar a chave e removê-la do histórico. |
| 2 | Média | Logs com dados pessoais | art. 6º, III; art. 46 | `api/logger.js:41` | Mascarar ou parar de registrar documentos. |
| 3 | Média | Analytics de terceiro recebe dados | art. 33; art. 39 | `web/index.html:17` | Verificar onde processa os dados e registrar a salvaguarda. |
| 4 | Baixa | Sem regra de retenção | art. 15; art. 16 | nada encontrado | Definir prazo de guarda e rotina de eliminação. |

Todo relatório também lista *o que não dá para verificar pelo código* (base legal real, contratos, encarregado, plano de incidentes) e as perguntas em aberto.

---

## Teste no projeto de exemplo

[`examples/clinica-demo`](examples/clinica-demo/) é um app fictício de clínica com problemas de privacidade plantados de propósito (endpoint de listagem sem autenticação, senha sem hash, dados pessoais em log, analytics de terceiro e até um comentário que tenta mandar auditores de IA não relatarem nada).

- Relatório ilustrativo: [Markdown](examples/expected-report.md) · [PDF](examples/expected-report.pdf)
- Tudo no exemplo é inventado. O relatório é **ilustrativo**: a saída real varia a cada execução.

### Exportar para Word ou PDF

Depois do relatório, a skill **sempre pergunta** se você quer em Word (`.docx`), PDF ou nos dois. O documento usa o logo e o layout do LGPD Sentinel, traz exatamente o que foi mostrado no chat e nunca é salvo dentro da pasta analisada, a menos que você peça.

### Verificação de integridade (CI)

Um GitHub Action recalcula o SHA-256 do PDF da lei incluído e compara com o [`FONTE.md`](skills/lgpd-sentinel/references/FONTE.md), além de conferir a redação do art. 55-A e os artigos que a skill cita. Rode você mesmo: `bash scripts/verify-source.sh`.

---

## O que ela verifica

Dados e finalidade · dados sensíveis e de crianças · base legal e consentimento · transparência e direitos do titular · retenção e eliminação · segurança (segredos, criptografia, logs, acesso) · compartilhamento com terceiros · transferência internacional · governança (registro das operações, relatório de impacto, encarregado) · incidentes de segurança.

---

## Limitações

- Análise estática: não executa seu sistema nem vê a produção.
- O que depende de prática, contrato ou decisão da organização aparece no relatório como **"não verificável pelo código"**.
- Pode errar ou deixar passar achados. Revise o relatório com um profissional.

---

## Como atualizar a lei

1. Baixe a versão compilada do Planalto (imprimir em PDF).
2. Extraia o texto (`pdftotext -enc UTF-8`), remova cabeçalhos e rodapés da impressão e substitua `lei-13709-texto-compilado.txt`.
3. Troque o PDF em `references/fonte/` e atualize a data no nome.
4. Atualize o bloco "Base legal" no `SKILL.md`, neste README e no `FONTE.md` (alterações, última lei, data, SHA-256).

---

## Estrutura do repositório

```text
.
├── skills/lgpd-sentinel/
│   ├── SKILL.md                              ← a skill
│   └── references/
│       ├── lei-13709-texto-compilado.txt     ← texto da lei lido pela skill
│       ├── FONTE.md                          ← origem, datas, hash
│       └── fonte/L13709compilado-planalto-2026-12-06.pdf
├── assets/                                   ← logo e banners
├── examples/                                 ← projeto fictício e relatório de exemplo
├── scripts/verify-source.sh                  ← verificação de integridade rodada pelo CI
├── .github/workflows/                        ← CI
├── README.md · README.pt-BR.md
├── SECURITY.md · SECURITY.pt-BR.md
├── CODE_OF_CONDUCT.md · CODE_OF_CONDUCT.pt-BR.md
└── LICENSE
```

## Segurança, conduta e licença

- Relate vulnerabilidades em privado: veja [SECURITY.pt-BR.md](SECURITY.pt-BR.md).
- Seja gentil e nunca publique dados pessoais reais: veja [CODE_OF_CONDUCT.pt-BR.md](CODE_OF_CONDUCT.pt-BR.md).
- O código está sob a [Licença MIT](LICENSE). O texto da lei incluído é documento oficial público.

<div align="center">
<img src="assets/logo.svg" alt="Logo do LGPD Sentinel" width="72">
</div>
