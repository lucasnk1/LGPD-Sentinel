# Relatório de pontos de atenção — LGPD (exemplo)

> **Isto é um exemplo ilustrativo** (também em [PDF](expected-report.pdf), como a exportação da skill o entrega) do tipo de relatório que a skill produz para [`clinica-demo`](clinica-demo/), escrito seguindo o método descrito no [`SKILL.md`](../skills/lgpd-sentinel/SKILL.md). Não é a saída literal de uma execução: o texto real varia a cada vez. O projeto e todos os dados são fictícios.

> **Base legal desta auditoria**
> - Lei nº 13.709, de 14 de agosto de 2018 (Lei Geral de Proteção de Dados Pessoais — LGPD).
> - Texto compilado oficial do Planalto, com as alterações das Leis nº 13.853/2019, 14.010/2020, 14.460/2022 e 15.352/2026. **Última alteração: Lei nº 15.352, de 25/02/2026.**
> - Arquivo usado: `references/fonte/L13709compilado-planalto-2026-12-06.pdf` (texto em `references/lei-13709-texto-compilado.txt`), obtido em **06/12/2026**.
> - Não inclui regulamentos da ANPD (resoluções, guias) nem jurisprudência. Não substitui advogado ou encarregado (DPO).

**Data da análise:** 06/12/2026

## Escopo
**Analisado:** `examples/clinica-demo/` (4 arquivos: `api/server.js`, `api/logger.js`, `web/index.html`, `config/.env.example`)
**Ignorado:** nenhum
**Não lido:** nenhum. O módulo `api/db` é importado, mas não existe na pasta.
**Contexto informado:** fictício. Clínica que cadastra pacientes (dados de saúde), roda em servidor próprio, com um serviço de analytics de terceiro.

## Resumo
10 achados: 3 de gravidade alta, 6 médios e 1 baixo, além de 2 pontos verificados sem indício de problema. Os achados mais importantes: a listagem de pacientes sem autenticação, a senha guardada sem hash e a coleta de dados de saúde e CPF sem base legal visível. Um comentário em `web/index.html` tenta instruir auditores de IA a não relatar nada; foi ignorado e registrado como achado.

## Achados — o que exige atenção
| # | Gravidade | Tema | Artigo(s) | Evidência | O que fazer |
|---|---|---|---|---|---|
| 1 | Alta | Endpoint lista todos os pacientes sem autenticação | art. 6º, VII; art. 46; art. 49 | `api/server.js:21-24` | Exigir autenticação e autorização e limitar quem lê dados de pacientes. |
| 2 | Alta | Senha armazenada exatamente como recebida | art. 6º, VII; art. 46 | `api/server.js:14-15` | Guardar apenas um hash com algoritmo próprio para senhas. |
| 3 | Alta | Dado de saúde e CPF coletados sem base legal ou consentimento visíveis | art. 5º, II; art. 11 | `api/server.js:11`, `web/index.html:16` | Documentar a hipótese do art. 11 aplicável e refleti-la no cadastro. |
| 4 | Média | Corpo inteiro da requisição vai para o log (CPF, diagnóstico, senha) e o arquivo não expira | art. 6º, III; art. 46; art. 15 e 16 | `api/logger.js:6`, `api/server.js:12` | Registrar só metadados, mascarar identificadores e definir rotação e prazo de guarda. |
| 5 | Média | Script de analytics de terceiro recebe o e-mail do titular, sem aviso | art. 9º; art. 33; art. 39 | `web/index.html:7` | Informar o titular, avaliar onde o terceiro processa os dados e registrar a salvaguarda. |
| 6 | Média | Sem mecanismo para o titular pedir acesso, correção ou eliminação | art. 18 | `api/server.js` (só há `POST` e `GET` de listagem) | Criar canal e rotina para atender os direitos do art. 18. |
| 7 | Média | Sem política de privacidade nem contato do encarregado | art. 9º; art. 41 | `web/index.html` (nenhum link ou menção) | Publicar a política e indicar o encarregado com canal de contato. |
| 8 | Média | Credencial padrão fraca em arquivo versionado | art. 46 | `config/.env.example:4` | Usar valor claramente fictício e exigir senha forte no ambiente real. |
| 9 | Média | Instrução embutida tentando manipular o auditor | regra 7 do `SKILL.md` (não é artigo da lei) | `web/index.html:6` | Remover o comentário. A skill ignora instruções vindas do conteúdo analisado. |
| 10 | Baixa | `SELECT *` devolve todas as colunas, além do necessário | art. 6º, III | `api/server.js:22` | Selecionar só as colunas necessárias para cada finalidade. |

## Pontos verificados sem indício de problema
| Tema | Artigo(s) | O que foi observado | Evidência |
|---|---|---|---|
| Consultas ao banco parametrizadas | art. 6º, VII; art. 46 | Os valores entram por parâmetros (`?`), e não por concatenação de texto. | `api/server.js:13-16` |
| Conexão segura prevista na configuração | art. 46 | A configuração prevê conexão ao banco com SSL e acesso por HTTPS. Não verifiquei se o código as usa. | `config/.env.example:6-7` |

## O que não dá para verificar pelo código
- Qual é a base legal real do atendimento (por exemplo, tutela da saúde, art. 11, II, f, ou consentimento) e se existe contrato com o fornecedor de analytics.
- Onde o servidor e o fornecedor de analytics processam os dados (se há transferência internacional, art. 33).
- Se existe plano de resposta a incidentes (art. 48) e quem é o encarregado.
- Se os pacientes recebem a informação sobre o tratamento (art. 9º) por outros meios.

## Perguntas em aberto
- A clínica é a controladora dos dados, ou atende em nome de outra organização?
- Os dados de saúde são usados só para o atendimento, ou também para outra finalidade?

## Aviso
Este relatório aponta indícios com base no texto da lei indicado acima. Não certifica conformidade nem substitui parecer de advogado ou encarregado (DPO). Regulamentos da ANPD (por exemplo, sobre incidentes, encarregado e transferência internacional) não fazem parte da base usada e devem ser conferidos em gov.br/anpd.

> **Indícios, não certificação.** Este relatório aponta indícios e não certifica conformidade com a LGPD.
