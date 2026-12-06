---
standard: "kollontai"
tier: "tactical"
version: "2.3.0"
replaces: "2.2.0"
valid_since: "2.1.0"
breaking: true
---

# Guia de Migração: Perfil Kollontai 2.2.0 ➔ 2.3.0

Este documento formaliza o alinhamento em cascata com **GOSPLAN 1.1.0** e **GOST 3.1.0** e a consolidação de `.gost/profile.toml` como SSOT local.

---

## 1. Quebras de Contrato (*Breaking Changes*)

1. **Adoção Exclusiva de `.gost/profile.toml`:** O arquivo legado `GOSTVER` e o diretório `.rules/` deixam de ser suportados pelas regras declarativas.
2. **Banimento de Links Normativos Sem Versão:** Referências a `profile.md` ou raízes sem versão são substituídas por `{base_url}/{version}/RULES.md`.

---

## 2. Mutação de Regras Declarativas (`.gost/rules.toml`)

- **Modificadas (~):**
  - `KOLLONTAI-013` e `KOLLONTAI-014`: Passam a ler `locales` e `languages` em `.gost/profile.toml` em vez de `GOSTVER`.
  - Todos os `docs_url` atualizados para `https://kollontai.2lp.in/2.3.0/rules/KOLLONTAI-0XX`.

---

## 3. Ações Manuais Necessárias

1. Remover eventuais `GOSTVER` e `.rules/` remanescentes e manter `.gost/profile.toml` atualizado.

---

## 4. Ações Automatizáveis via Ferramenta

```sh
cccp gost setup --profile kollontai
cccp profile upgrade 2.3.0
cccp check --strict
```
