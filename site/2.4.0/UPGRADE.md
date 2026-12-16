---
standard: "kollontai"
tier: "tactical"
version: "2.4.0"
replaces: "2.3.0"
valid_since: "2.1.0"
breaking: true
---

# Guia de Migração: Perfil Kollontai 2.3.0 ➔ 2.4.0

Este documento consolida as alterações contratuais e os passos operacionais para elevar um repositório regulado da versão `2.3.0` para `2.4.0`. A 2.4.0 é o elo tático da revisão de 2026-12 (pacote lumen/gost#50, cascata lumen/gost#55): herda a **GOSPLAN 1.2.0** (e, por ela, a **GOST 3.2.0**), reescreve o contrato de CI/publicação em dois caminhos e reclassifica as severidades do catálogo. Migração linear: `replaces` na `2.3.0`, trilha válida desde a `2.1.0` (`valid_since`). A declaração de perfil do repositório consumidor vive em `.gost/profile.toml`, que passa a pinar esta versão.

---

## 1. Quebras de Contrato (*Breaking Changes*)

- **Publicação via `.forgejo/workflows` aposentada (§5.2):** o publish/CD não mora mais em workflow da forja. Publica em casa: Gossnab/Kombinat/`cccp tag --publish`. Quem mantinha job de publicação em `.forgejo/workflows` deve removê-lo.
- **Checks em dois caminhos (§5.1):** o arquivo de checks legítimo é `.github/workflows` **somente de checks**, sem segredos e com a guarda `if: github.server_url == 'https://github.com'`; o `.forgejo/workflows` fica restrito ao que é de casa.
- **Imagens `gost-ci` no GHCR:** as referências de imagem de CI mudam do registro local para o GHCR; workflows que apontam para o registro antigo devem ser atualizados.

---

## 2. Mutação de Regras Declarativas (`rules.toml`)

- **Adicionadas (+):** nenhuma regra nova neste catálogo (a KOLLONTAI-019, do teste sem asserção, vive no catálogo do avaliador `lunokhod`).
- **Removidas (-):** nenhuma.
- **Modificadas (~):**
  - `KOLLONTAI-001`, `KOLLONTAI-002`, `KOLLONTAI-005`, `KOLLONTAI-011`, `KOLLONTAI-014` e `KOLLONTAI-015`: severidade reclassificada de `error` para `warn` pela diretriz de severidades em camadas (GOST §17), com justificativa de camada na nova §10.1; as demais 12 regras seguem em `error`.
  - Todas as regras: `docs_url` passa a apontar para `https://kollontai.2lp.in/2.4.0/rules/<id>`.

**Novidades normativas:** workflow canônico de artefatos compilados (§5.5) — job junto dos checks, release no GitHub com o token embutido do Actions, estável só na tag, dev em prerelease rolante única e redistribuição pelo Kombinat; herança atualizada para a GOSPLAN 1.2.0 (`inherits_from`).

---

## 3. Ações Manuais Necessárias

1. Atualizar `.gost/profile.toml` para pinar a Kollontai 2.4.0 quando o repositório adotar a versão nova — a adoção é voluntária por repositório e não é condição desta cascata.
2. Remover jobs de publicação de `.forgejo/workflows` onde existirem e atualizar as referências de imagem `gost-ci` para o GHCR.

---

## 4. Ações Automatizáveis via Ferramenta

- `cccp profile upgrade`: atualiza a versão em `.gost/profile.toml` e remonta as regras em cascata a partir dos elos novos (GOST 3.2.0 → GOSPLAN 1.2.0 → Kollontai 2.4.0 → Lilya 2.4.0).
- `cccp check --strict`: audita a conformidade do repositório contra o catálogo 2.4.0.
