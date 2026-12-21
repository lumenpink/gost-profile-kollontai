---
standard: "kollontai"
tier: "tactical"
version: "2.5.0"
replaces: "2.4.0"
valid_since: "2.1.0"
breaking: false
---

# Guia de Migração: Perfil Kollontai 2.4.0 ➔ 2.5.0

Este documento consolida as alterações contratuais e os passos operacionais para elevar um repositório regulado da versão `2.4.0` para `2.5.0`. A 2.5.0 é o elo tático da cascata da tranche §4.1 (lumen/gost#106): herda a **GOSPLAN 1.3.0** (e, por ela, a **GOST 3.3.0**, que publica as emendas do §4.1 — versionCode monotônico, lumen/gost#101; bump canônico com `ERR_BUMP_PUSH`, lumen/gost#89). Migração linear: `replaces` na `2.4.0`, trilha válida desde a `2.1.0` (`valid_since`). A declaração de perfil do repositório consumidor vive em `.gost/profile.toml`, que passa a pinar esta versão.

---

## 1. Quebras de Contrato (*Breaking Changes*)

Nenhuma nesta camada: o contrato tático (CI em dois caminhos, catálogo de linguagens, decretos de engenharia) não muda. As quebras da cadeia vivem no guia da GOST 3.3.0 (§4.1) e são incorporadas por herança, sem tradução adicional nesta camada — por isso `breaking: false` neste elo.

## 2. Mutação de Regras

Nenhuma mutação de enunciado ou severidade: as regras KOLLONTAI-001..019 seguem idênticas às da 2.4.0. Mudam apenas os ponteiros: `docs_url` do catálogo passa a `https://kollontai.2lp.in/2.5.0/rules/...` e o `inherits_from` do perfil reancora na GOSPLAN 1.3.0.

## 3. Ações Manuais

1. Atualizar o pin em `.gost/profile.toml` para Kollontai `2.5.0` nos repositórios consumidores que adotarem a nova cadeia (adoção é voluntária e desacoplada; repos podem permanecer na 2.4.0).
2. Planejar, por repo que distribui artefato, a adoção das quebras do §4.1 da GOST 3.3.0 (fórmula do `versionCode` e job de bump canônico), conforme o guia da camada fundamental.

## 4. Ações Automatizáveis

1. Remontar o material compilado do consumidor com `cccp profile assemble` após a troca do pin — o `.gost/GOST.md` e o `.gost/rules.toml` passam a refletir a cadeia 3.3.0/1.3.0/2.5.0.
2. Conferir a paridade do snapshot: `site/2.5.0/RULES.md` é cópia byte a byte do `profile.md` e `site/2.5.0/RULES.toml` do `rules.toml` (gerados por `scripts/build_site.py`).
