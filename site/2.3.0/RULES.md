---
standard: "kollontai"
tier: "tactical"
version: "2.3.0"
locale: "pt-br"
authority: "Standards Committee"
published_at: "2026-12-06"
inherits_from:
  standard: "gosplan"
  tier: "strategic"
  version: "1.1.0"
  base_url: "https://gosplan.2lp.in/1.1.0/"
---

# Perfil de Implementação GOST: Kollontai

> **Sobre este Perfil:**  
> O perfil **Kollontai** (em homenagem à revolucionária soviética, feminista e diplomata Alexandra Kollontai) define o ferramental tático de engenharia, os contratos de interface do ecossistema de governança, a matriz de versões de compiladores, o protocolo de auto-atualização de binários e a arquitetura de distribuição para projetos aderentes ao padrão **GOST**.  
> Ele é agnóstico a domínios pessoais e identidades individuais, servindo como perfil base para coletivos, laboratórios ou perfis autorais derivados (como o perfil Lilya).

---

## 1. Contratos e Interfaces do Ecossistema Tático de Governança

No perfil Kollontai, a governança definida na norma GOST é decomposta em cinco interfaces táticas funcionais e universais:

### 1.1 Contrato da Ferramenta de Ciclo de Vida Local (Maestro Local)
Responsável exclusivo pela orquestração do ciclo de vida local do repositório, execução das 9 fases DD-TDD, interceptação de convenções de commit, higiene de código e integração segura de branches.

#### Contrato de Comandos do Maestro Local:
| Comando / Ação | Fase / Escopo | Contrato Funcional |
| :--- | :---: | :--- |
| `start <id> [--base <b>]` | **Fase 2** | Lê os metadados do ticket `#<id>`, atualiza a base (`main`, `vN` ou `epic/*`) e cria/alterna para a branch de trabalho `<tipo>/<id>-<slug>`. |
| `status` | **Fases 1–9** | Inspeciona o histórico da branch ativa, audita a fase alcançada (`ph3`..`ph9`) e indica o próximo passo obrigatório. |
| `commit "<resumo>"` | **Fases 3–8** | Deduz o ticket e a fase atual (`ph3`..`ph8`), valida as travas da fase e grava o commit convencional com `<tipo>: <resumo> (ref #<id> - ph<N>)`. |
| `mutate` | **Fase 7** | Executa a ferramenta de teste de mutação da linguagem restrita ao diff da branch. |
| `hygiene` / `fix` | **Fase 8** | Executa formatadores determinísticos e linters estáticos com tolerância zero a avisos (`-D warnings`). |
| `close "<resumo>"` | **Fase 9** | Exige o corpo com o **Laudo Textual de Resolução** (`[Resumo]:`, `[Solução]:`, `[Validação]:`) e grava o commit canônico de fechamento `(closes #<id> - ph9)`. |
| `merge` | **Pós-Fase 9** | Valida a presença da tag canônica `(closes #<id>)` e integra localmente a branch de trabalho na base (`main`), eliminando a branch local efêmera. |
| `push [--multidev]` | **Publicação** | Bloqueia push de branches efêmeras de ticket e envia branches persistentes (`main`, `vN`, `epic/*`) ao remote autorizado. |
| `release <patch|minor|major>` | **Release** | Executa auditoria pré-tag, consolida `CHANGELOG.md`, atualiza `VERSION` e sela a tag semântica. |

### 1.2 Contrato da Ferramenta de Governança de Forja e Abastecimento
Responsável pela interface com forjas remotas (API), ciclo de vida de issues/tickets, triagem assistida e catalogação multi-repositório.

#### Contrato de Comandos de Forja e Abastecimento:
| Comando / Ação | Finalidade | Contrato Funcional |
| :--- | :--- | :--- |
| `init` / `new` | **Dia Zero** | Inicializa repositório local e remoto na forja primária, gera anatomia inicial e registra no catálogo. |
| `ticket create` | **Abertura** | Cria issue na forja com tipo semântico, contexto e critérios de aceite. |
| `ticket list` | **Consulta** | Lista issues ativas com filtros por estado, marco ou responsável. |
| `ticket comment` | **Comentário** | Insere anotações ou laudos de progresso na issue remota. |
| `ticket close` | **Encerramento** | Fecha formalmente a issue na forja com mensagem conclusiva. |
| `divan` / `triage` | **Triagem Assistida** | Sessão interativa assistida por modelo de inteligência para refinamento e planejamento. |
| `catalog scan` / `list` | **Inventário** | Varre workspaces e cataloga repositórios e seus metadados (`.gost/metadata.json`). |
| `batch push` | **Operação em Lote** | Executa envio de atualizações sincronizadas através dos repositórios do catálogo. |

### 1.3 Contrato do Validador Normativo de Conformidade
Responsável pela avaliação de regras declarativas (`rules.toml`) e emissão de laudos padronizados de conformidade.

#### Contrato de Comandos do Validador:
| Comando / Ação | Contrato Funcional |
| :--- | :--- |
| `check [--strict] [--lang <l>] [--scope <s>] [--json]` | Avalia regras declaradas com filtros de escopo (`project`, `post-build`, etc.) e emite laudos em texto ou JSON. Retorna código 0 em aprovação e código 1 em falha (ou avisos em modo estrito). |
| `test` | Valida sintaxe e integridade das regras declarativas do catálogo local. |
| `eval <expressão>` | Executa script ou expressão isolada com acesso aos primitivos de runtime normativos. |

### 1.4 Contrato da Ferramenta de Entrega Contínua e Despacho de Artefatos (CD)
Responsável pelo pipeline de entrega contínua após a aprovação da integração contínua (CI), garantindo que nenhum binário de produção seja compilado ou empacotado em estações de trabalho não-reprodutíveis.

#### Contrato Funcional de Entrega Contínua:
| Operação / Capacidade | Finalidade | Contrato Funcional |
| :--- | :--- | :--- |
| `ingest` | **Ingestão de Staging** | Consome binários e pacotes compilados na esteira hermética de CI da forja e valida suas assinaturas e hashes criptográficos SHA-256. |
| `dispatch` | **Despacho Externo** | Publica os artefatos nos storages autorizados de distribuição e atualiza os canais de entrega semântica (`stable`, `dev`). |
| `purge` | **Higiene de Staging** | Remove imediatamente da forja primária os pacotes temporários de staging recém-despachados, prevenindo saturação de disco. |
| `deploy-stack` | **Deploy de Servidores** | Aciona remotamente a atualização de serviços conteinerizados via SSH na rede privada com verificação de healthcheck e rollback automático. |
| `cascade` | **Propagação em Cascata** | Propaga atualizações de versão a montante (*upstream*) para os manifestos de dependência dos módulos a jusante (*downstream*). |

### 1.5 Contrato do Controlador de Fronteira e Sincronia de Espelhos
Responsável pela proteção e telemetria nas fronteiras públicas do ecossistema, isolando contribuições não-confiáveis e gerando paridade entre espelhos.

#### Contrato Funcional de Fronteira:
| Operação / Capacidade | Finalidade | Contrato Funcional |
| :--- | :--- | :--- |
| `sync-infra` | **Sincronia de Espelhos** | Configura espelhos de envio passivo (`pushurl = no_push`), garantindo paridade de metadados, descrição e tópicos. |
| `reconcile` | **Reconciliação Anti-Drift** | Executa conciliação periódica de eventos de forja e webhooks perdidos através de buffers de lookback. |
| `inbox-quarantine` | **Quarentena de PRs** | Isola Pull Requests externos de espelhos públicos no namespace de quarentena `refs/heads/inbox/*` antes de qualquer execução de CI. |
| `inbox-clean` | **Higiene de Fronteira** | Remove branches locais `inbox/*` associadas a Pull Requests já encerrados ou rejeitados. |

---

## 2. Topologia de Forjas, Espelhos e Fronteira

### 2.1 Autoridade da Forja Primária e Espelhamento Passivo
1. **Unidirecionalidade Local (`Zero Dual Push`):** O ambiente local mantém o remote `origin` apontando exclusivamente para a forja primária definida no perfil final. A replicação de código para espelhos externos (Codeberg, GitHub) é responsabilidade exclusiva do *Push Mirror* automático da forja primária (`sync_on_commit: true`).
2. **Sinalização de Espelhos e Paridade de Metadados:**
   - O Controlador de Fronteira mantém `description` (extraído de `summary`), `website` e `topics` (extraídos de `tags` no `.gost/metadata.json`) idênticos entre a forja primária e os espelhos.
   - Nos espelhos secundários, a descrição recebe automaticamente o prefixo canônico:
     `[MIRROR / BACKUP] {summary} — Repositório canônico: {primary_forge_url}`
3. **Configuração Obrigatória de Remotes para Ingestão de PRs:**
   Para permitir que o controlador de fronteira baixe Pull Requests externos sem risco de push acidental para os espelhos, o `.git/config` **DEVE** ser mantido pelo `cccp` no seguinte formato:
   ```ini
   [remote "origin"]
       url = <primary_ssh_url>
       fetch = +refs/heads/*:refs/remotes/origin/*

   [remote "codeberg"]
       url = https://codeberg.org/<mirror_owner>/<slug>.git
       fetch = +refs/pull/*/head:refs/remotes/codeberg/pr/*
       pushurl = no_push

   [remote "github"]
       url = https://github.com/<mirror_owner>/<slug>.git
       fetch = +refs/pull/*/head:refs/remotes/github/pr/*
       pushurl = no_push
   ```

---

## 3. Matriz de Toolchains Homologadas (*Toolchain Pinning*)

As regras arquiteturais (DDD/Hexagonal), estruturas de diretórios, templates de `Dockerfile` e comandos de cada linguagem residem nos módulos `specs/languages/<lang>.md` da norma GOST. O perfil Kollontai fixa as versões mínimas homologadas para execução local e nas imagens da esteira:

| Stack (`.gost/profile.toml`) | Versão Canônica / Runtime | Runner de Testes & Cobertura (≥90%) | Mutação (Fase 7) | Linter (`-D warnings`) & Formatador |
| :--- | :--- | :--- | :--- | :--- |
| **`rust`** | `rustc >= 1.100.0` (`edition = "2024"`, target estático `musl`) | `cargo test` + `cargo-llvm-cov` | `cargo-mutants` (`--in-diff`) | `clippy` + `rustfmt` + `cargo-audit` |
| **`php`** | `PHP >= 8.5.0` (compatibilidade reversa `>= 8.2`, `strict_types=1`) | `pest --coverage --min=90` | `infection` (`--git-diff-lines`) | `phpstan --level=max` (target 8.2) + `pint` + `composer audit` |
| **`shell`** | POSIX `/bin/sh` estrito (ou `Bash >= 5.2` justificado) | `shellspec --kcov` | Revisão de borda (Boundary/Subshells) | `shellcheck` + `shfmt -d -i 2 -ci -bn` |
| **`javascript`** | `Node.js >= 24.16.0 LTS` (ESM nativo) + `TypeScript >= 5.8` (`strict`) | `vitest` (v8 coverage) + `playwright` (E2E) | `stryker` | `biome check` + `npm audit` |
| **`r`** | `R >= 4.4.1` + `renv` (lockfile imutável `renv.lock`) | `testthat` (3e) + `covr` | Revisão de invariantes (`NA`/`NaN`/`Inf`) | `lintr` + `styler` + `roxygen2` |
| **`go`** | `Go >= 1.22+` (cgo desabilitado para binário estático puro) | `go test -race` + `go tool cover` | `gremlins` | `golangci-lint` + `gofmt` + `govulncheck` |
| **`python`** | `Python >= 3.12+` (tipagem estrita mypy, Poetry/uv) | `pytest --cov` | `mutatest` | `ruff check/format` + `mypy --strict` + `pip-audit` |

### 3.1 Framework Canônico de Interface Gráfica: Dioxus 0.8
Para aplicações gráficas multiplataforma em Rust (Web WASM, Desktop via Tao/Wry e Mobile Android/iOS), o perfil Kollontai adota o **Dioxus 0.8** (`dioxus = "0.8"`):
* **Ergonomia Mobile Obrigatória:** Respeito a `env(safe-area-inset-top)` / `env(safe-area-inset-bottom)`, alvos de toque mínimos de `48px` com `touch-action: manipulation` e navegação adaptativa (barra inferior em telas `< 640px` e barra lateral compacta em `640px–1024px`).

---

## 4. Protocolo de Auto-Atualização (XDG) e Manifesto de Distribuição

Todas as ferramentas de linha de comando (CLI) e aplicações desktop distribuídas sob o perfil Kollontai **DEVEM** implementar o protocolo de auto-atualização conectado ao catálogo de distribuição central (a **Banca**) e interoperável com a **Jornaleira**.

### 4.1 Caminhos XDG e Formato de Configuração (`config.env`)
Para manter conformidade com a regra anti-bloat da norma GOST (Seção 13.2), a configuração e o cache de estado residem estritamente em caminhos XDG:
1. **Configuração do Usuário:** `${XDG_CONFIG_HOME:-~/.config}/<slug>/config.env`  
   Formato plano canônico `CHAVE="VALOR"` (compatível com POSIX Shell, Rust, Go e C):
   ```sh
   UPDATE_CHANNEL="stable"           # Canal rastreado: "stable" ou "nightly"
   UPDATE_PINNED="false"             # Se "true", bloqueia atualizações e silencia alertas
   UPDATE_PIN_VERSION=""             # Versão fixada quando UPDATE_PINNED="true"
   UPDATE_AUTO_CHECK="true"          # Verificação periódica não-bloqueante em modo autônomo
   UPDATE_CHECK_INTERVAL_HOURS="12"  # Frequência padrão de consulta (12 horas)
   UPDATE_AUTO_UPDATE="false"        # Substituição atômica sem confirmação (opt-in estrito)
   UPDATE_MANAGED_BY_JORNALEIRA=""   # Override: "" (auto-detectar), "true" ou "false"
   ```
   *Precedência de Resolução:* Flags CLI (`--channel`, `--pin`) > Variáveis de ambiente (`<SLUG_UPPER>_UPDATE_*` / `UPDATE_*`) > `${XDG_CONFIG_HOME}/<slug>/config.env` > Padrões normativos Kollontai.

2. **Estado e Cache de Runtime:** `${XDG_STATE_HOME:-~/.local/state}/<slug>/update_check.json`  
   Registro estruturado compartilhado entre o aplicativo e a Jornaleira:
   ```json
   {
     "last_check_timestamp": 1729411200,
     "current_version": "0.1.0",
     "latest_remote_version": "0.1.2",
     "channel": "stable",
     "update_available": true,
     "last_check_status": "success",
     "managed_by": "jornaleira"
   }
   ```

### 4.2 A Jornaleira como Gestora Primária e Comportamento em Runtime
1. **Hegemonia da Jornaleira:** A Jornaleira atua como a gestora primária do ecossistema.  
   * **Detecção:** Se `UPDATE_MANAGED_BY_JORNALEIRA="true"` ou se `command -v jornaleira >/dev/null 2>&1` retornar sucesso (sem override explícito `"false"`):
     * O **auto-check nativo dos aplicativos no startup permanece sumariamente desativado**.
     * Nenhuma requisição de rede ou consulta DNS é disparada durante a invocação normal de comandos do aplicativo.
     * A consulta remota periódica e a substituição de binários passam a ser orquestradas exclusivamente pelos timers e rotinas centrais da Jornaleira.
2. **Modo Autônomo (Sem Jornaleira):**  
   * Se a Jornaleira não estiver presente (ou `UPDATE_MANAGED_BY_JORNALEIRA="false"`), o utilitário assume a responsabilidade de verificar atualizações de forma não-bloqueante no startup caso o intervalo de 12 horas tenha expirado, com timeout estrito de $\le 1\text{s}$ descartando falhas silenciosamente.
3. **Alerta Não-Intrusivo em `stderr`:**  
   Se o arquivo `${XDG_STATE_HOME}/<slug>/update_check.json` indicar `update_available: true`, emite alerta exclusivamente em `stderr` (preservando pipelines em `stdout`):
   * *Quando sob gestão da Jornaleira:*
     ```text
     💡 [<slug>] Nova versão disponível: vX.Y.Z (atual: vA.B.C). Execute 'jornaleira update <slug>' para atualizar.
     ```
   * *Quando em modo autônomo:*
     ```text
     💡 [<slug>] Nova versão disponível: vX.Y.Z (atual: vA.B.C). Execute '<slug> update' para atualizar.
     ```

### 4.3 Contrato de Subcomandos CLI e Persistência de Canais
Todo binário distribuído **DEVE** responder aos subcomandos:
* `<slug> check-update [--channel <stable|nightly>] [--stable] [--nightly]`  
  Realiza consulta remota síncrona não-bloqueante na Banca, atualiza o arquivo `${XDG_STATE_HOME}/<slug>/update_check.json` e informa o status.
* `<slug> update [--channel <stable|nightly>] [--stable] [--nightly] [--pin <ver>] [--force] [--dry-run]`  
  Efetua a substituição atômica pelo binário mais recente da Banca respeitando o canal solicitado.
* `<slug> config show | set-channel <c> | pin [<ver>] | unpin | set-auto-check <bool> | set-auto-update <bool>`  
  Exibe ou altera de forma persistente as opções em `${XDG_CONFIG_HOME}/<slug>/config.env`.

#### **Garantia de Persistência do Canal Dev / Nightly:**
* A preferência declarada em `UPDATE_CHANNEL` (em `config.env`) define a assinatura duradoura de atualizações do usuário (`stable` ou `dev`/`nightly`).
* O comando pontual `<slug> update --stable` (ou `--channel stable`) instala a compilação estável requisitada naquele momento, **mas NUNCA altera o valor de `UPDATE_CHANNEL`** no arquivo `config.env`.
* A reconfiguração persistente do canal exige comando explícito (`<slug> config set-channel stable` ou flag `--save-channel`).
* Enquanto `UPDATE_CHANNEL="dev"` (ou `"nightly"`), o verificador continuará consultando e alertando sobre novas compilações do canal `dev` assim que publicadas na Banca, mesmo que o executável local em execução seja momentaneamente uma versão estável.

### 4.4 Topologia de Armazenamento e Distribuição Desacoplada
A esteira de publicação opera sob o modelo **Produtor–Curador Desacoplado**:
* **Produtor (Repositório do Software):** Compila o código na esteira, calcula os hashes de integridade (SHA-256), envia os artefatos diretamente para o storage de distribuição, atualiza a cópia de alias e despacha um evento de notificação via API (`repository_dispatch`).
* **Curador (Repositório Central / Catálogo Dinâmico):** Ouve os eventos via webhook/esteira (`repository_dispatch`), executa auditoria estrita de existência e integridade dos arquivos novos e do histórico ativo, gerencia a retenção no storage conforme o perfil operacional e atualiza o catálogo dinâmico da API SSOT.
* **Topologia do Storage (Bucket Único Particionado):**
  Todos os artefatos são mantidos sob o prefixo `banca-artifacts/{app}/{channel}/`:
  - `{app}-{versao}-{target}.{ext}` e respectivo `.sha256`
  - Cópias físicas de alias sobrescritas: `{app}-latest-{target}.{ext}` (em `stable`) ou `{app}-dev-latest-{target}.{ext}` (em `dev`), juntamente com seus arquivos `.sha256`.

### 4.5 Nomenclatura de Canais e Aliases Canônicos
A publicação e o consumo de artefatos de distribuição respeitam os canais canônicos:
1. **Canal Estável (`stable`):**
   - Rótulo na interface: *Versão Recomendada*.
   - Sufixo / padrão de versão: SemVer 2.0 (`x.y.z`).
   - Alias canônico: `*-latest.*` (ex.: `{app}-latest-{target}.{ext}`).
   - Possui **exclusividade absoluta** sobre o alias primário `latest` e versões desprovidas de sufixo.
2. **Canal de Desenvolvimento (`dev`):**
   - Rótulo na interface: *Versão Experimental*.
   - Sufixo / padrão de versão: `x.y.z-dev.{n}+{YYYYMMDD}.{commit}`.
   - **Semântica Canônica de `{n}` (Commit Count):** O contador `{n}` representa estritamente o número de commits desde a última tag estável (`git rev-list vX.Y.Z..HEAD --count`), mensurando a distância relativa do incremento em relação à versão estável base. É expressamente proibido utilizar a contagem acumulada absoluta de commits do repositório (`git rev-list --count HEAD`), prevenindo contaminações e saltos artificiais de numeração no SemVer. Quando o `HEAD` coincidir com a tag estável, `{n}` é `0`. Se o repositório não possuir tags estáveis anteriores (estado inaugural/gênese), `{n}` recai sobre a contagem a partir da gênese sobre a base `0.0.0-dev.{n}`.
   - Alias canônico: `*-dev-latest.*` (ex.: `{app}-dev-latest-{target}.{ext}`).
3. **Consumo de Versões Canônicas Recomendado:**
   - Em manifestos de build (`Cargo.toml`, etc.), a fixação em versões canônicas exatas (`=`) é formalmente **recomendada** (*SHOULD* / *DEVERIA*) para garantir reprodutibilidade hermética em cascata.
4. **Tolerância Zero a Links Quebrados:**
   - Se qualquer artefato declarado (novo ou histórico ativo) falhar na verificação de rede ou apresentar divergência de checksum, a publicação do catálogo é abortada imediatamente.

---

## 5. Esteiras de CI/CD: Checks Fora, Publica em Casa

Em conformidade com a Seção 10 da norma GOST (§10.1 e §10.2), a esteira canônica Kollontai divide-se em **dois caminhos de responsabilidades disjuntas**: um **arquivo de checks** no espelho (`.github/workflows/ci.yml`) e a **publicação executada pelos serviços de casa**. Não existe arquivo de workflow de publish: o workflow `.forgejo/workflows` de publicação está **aposentado**, e nenhum passo de publicação roda em CI externa.

### 5.1 Arquivo Canônico de Checks (`.github/workflows/ci.yml`)

Um único arquivo por repositório, **somente de checks**, executado no espelho (GitHub Actions):

* **Somente a fila `test`** (Quality Gate): formatação determinística (`fmt --check`), análise estática com zero warnings e a suíte de testes com o portão de cobertura. Sem passo de publicação, sem segredos e sem escrita em registro interno.
* **Guarda contra disparo duplicado (obrigatória):** todo job declara `if: github.server_url == 'https://github.com'`. A Forgejo também lê `.github/workflows` pelo *fallback*; sem a guarda, o mesmo arquivo dispararia duas vezes, uma em cada forja.
* **Hermeticidade:** proibido baixar ou instalar em runtime (nada de `apt-get`, `pip install`, `cargo install`, `wget` ou `curl` de ferramenta). Toda ferramenta está pré-instalada na imagem do runner — família **`gost-ci`**, servida pelo **GHCR** (GOST §10.7). Ferramenta que falta se resolve na imagem, nunca com passo de instalação no workflow.
* **Leitura anônima:** os checks leem os pacotes públicos do registro da casa **sem token** — pacote público não exige segredo para ser lido por uma esteira de checks (GOST §10.7).
* **Isolamento da Quarentena (`inbox/*`):** em branches `refs/heads/inbox/*`, apenas os checks são executados, em modo desprivilegiado (sem acesso a segredos de qualquer natureza).

```yaml
name: "CI (checks)"

on:
  push:
    branches: [main]
    tags: ['v*']
  pull_request:

jobs:
  test:
    name: "Quality Gate (Lint, Tests, Coverage >= 90%, Audit)"
    # Guarda: se a Forgejo ler este arquivo pelo fallback, o job é pulado.
    if: github.server_url == 'https://github.com'
    runs-on: ubuntu-latest
    steps:
      - name: "Checkout Code"
        uses: actions/checkout@v4
      - name: "Execute GOST Compliance & Test Suite"
        run: |
          cccp check
          cccp test --coverage-min 90
```

### 5.2 Publicação em Casa (Serviços, não Workflow)

A publicação é **ato dos serviços de casa**, nunca job de workflow (GOST §10.1):

* **Canal `dev`:** checks verdes no espelho disparam o webhook de conclusão; o **Gossnab** — o serviço de porta pública da fábrica — valida repositório e SHA e despacha; o **Kombinat** publica a versão `dev` a partir do **mesmo commit testado** (em crates, `cargo publish --no-verify` no registro da casa). Webhook perdido não trava o fluxo: webhook gerencia o estado, *polling* só reconcilia.
* **Canal estável:** somente via tag, pelo rito de release do Maestro (`cccp release`): auditoria pré-tag, CHANGELOG consolidado, `VERSION` limpo e coincidente com a tag. Crates estáveis publicam no crates.io somente a partir de tag (GOST §10.6).
* **Artefatos compilados:** camada própria (GOST §10.8), com o workflow canônico descrito na §5.5 deste perfil — compilação na CI externa junto dos checks, release no GitHub e redistribuição pelo Kombinat.
* **Imagens de contêiner:** publicam **direto no GHCR**; os destinos de casa apenas **puxam** a imagem pronta no deploy — não há registro local de imagens nem construção de imagem nos destinos.
* **Nenhuma credencial de escrita de casa reside em CI externa:** o espelho só verifica; quem escreve em registros e destinos é o ecossistema de casa.


### 5.3 Contrato de Notificação via API (`repository_dispatch`)
O repositório produtor do software notifica a esteira central da Banca via chamada HTTP:
`POST /api/v1/repos/{owner}/banca/dispatches` com `event_type: "release-published"`.

#### Schema do Payload (`client_payload`):
```json
{
  "event_type": "release-published",
  "client_payload": {
    "app": "slug",
    "channel": "stable",
    "version": "x.y.z",
    "commit": "hash",
    "repo_slug": "owner/slug",
    "run_id": "1842",
    "assets": [
      {
        "filename": "app-0.1.0-linux-x86_64.tar.gz",
        "alias": "app-latest-linux-x86_64.tar.gz",
        "type": "archive",
        "format": "tar.gz",
        "target": "linux-x86_64",
        "sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
      }
    ]
  }
}
```

### 5.4 Idempotência na Publicação e Pre-Delete de Aliases Mutáveis
Para forjas de pacotes que rejeitam sobrescrita direta de arquivos com o mesmo nome sob uma versão (como os Generic Packages do Forgejo, gerando erros `HTTP 409 Conflict`), a esteira de CI/CD **DEVE** garantir idempotência:
* Antes de executar o envio (`PUT`) para aliases mutáveis (`latest-dev`, `${BASE_VERSION}-dev`, `latest`), a esteira deve executar uma limpeza prévia com deleção idempotente (`curl -s -X DELETE ... || true`).
* Essa prática previne falhas espúrias de publicação e assegura que a forja atualize o ponteiro do alias sem interrupções.

### 5.5 Workflow Canônico de Artefatos Compilados

Crates são **fonte** (GOST §10.6); artefato compilado é **outra camada**, com workflow canônico próprio — este é o formato tático da norma da camada (GOST §10.8, lumen/gost#66):

* **Job de artefato junto dos checks:** no mesmo arquivo `.github/workflows/ci.yml` da §5.1, no mesmo workflow e no mesmo commit — o job de artefato declara `needs: [test]`: **artefato só nasce de commit com checks verdes**.
* **Release no GitHub com o token embutido:** o job compila o artefato e o anexa a uma release **no próprio GitHub**, autenticado pelo token embutido do Actions (`github.token`), de escopo restrito àquele repositório. **Nenhuma credencial pessoal participa do fluxo, em nenhum passo.**
* **Canal estável:** a release é criada **somente na tag** (`v*`), com os artefatos daquela versão.
* **Canal `dev`:** **uma única prerelease rolante**, atualizada a cada publicação dev — sem acumular prereleases antigas: a rolante é substituída sobre o commit novo.
* **Redistribuição pelo Kombinat:** release pública é download público sem autenticação; o **Kombinat** busca o artefato na release e o redistribui aos destinos de casa declarados na entrega (`delivery.toml`) — a Banca e os demais destinos seguem como vitrines de casa.
* **Exclusões explícitas:** imagens de contêiner estão **fora** deste workflow — publicam direto no GHCR (§5.2) e os destinos só puxam no deploy; pacotes de site também estão **fora** — seguem no registro da casa via Gossnab, em fluxo próprio.
* **Aplicabilidade:** o formato cobre, sem credencial pessoal em nenhum passo, os casos do inventário da GOST §10.8 — o APK da La Craia (→ Banca → índice da Pratilera, com canal `dev` contínuo), a biblioteca C-ABI do lunokhod (`.so`) e os binários das ferramentas (→ Banca).

```yaml
  artifacts:
    name: "Build Artifacts & GitHub Release"
    # Mesma guarda do arquivo de checks (§5.1): sem disparo pela Forgejo.
    if: github.server_url == 'https://github.com'
    needs: [test]
    runs-on: ubuntu-latest
    permissions:
      contents: write # somente o token embutido do Actions, escopo deste repo
    steps:
      - name: "Checkout Code"
        uses: actions/checkout@v4
      - name: "Compile Artifacts"
        run: cccp ci build-artifacts
      - name: "Publish Release (stable on tag, rolling prerelease on dev)"
        env:
          GH_TOKEN: ${{ github.token }}
        run: |
          if [ "${{ github.ref_type }}" = "tag" ]; then
            gh release create "${{ github.ref_name }}" dist/* --title "${{ github.ref_name }}"
          else
            gh release delete dev --yes || true
            gh release create dev dist/* --prerelease --title "dev (rolante)"
          fi
```

---

## 6. Vitrine Web, Internacionalização e Gerador de Banners

### 6.1 Roteador Estático Cliente (`site/index.html`) para `site_type: doc`
A página raiz atua como roteador leve para os 10 subdiretórios de idioma (`en`, `pt`, `es`, `fr`, `de`, `it`, `ru`, `zh`, `ja`, `ar`), respeitando `localStorage.getItem('doc_lang')`, `navigator.language` e o fallback primário do `.cccprc`:

```html
<script>
  (function() {
    var supported = ['en', 'pt', 'es', 'fr', 'de', 'it', 'ru', 'zh', 'ja', 'ar'];
    var saved = localStorage.getItem('doc_lang');
    if (saved && supported.indexOf(saved) !== -1) {
      window.location.replace(saved + '/');
      return;
    }
    var nav = (navigator.language || 'pt').toLowerCase().substring(0, 2);
    window.location.replace((supported.indexOf(nav) !== -1 ? nav : 'pt') + '/');
  })();
</script>
```

### 6.2 Geração Determinística do Banner Minimalista
O banner `site/assets/og_preview.png` (`1200 × 630 px`, Safe Zone 4:3 de `720px–840px` × `500px`) é gerado deterministicamente a partir do `.gost/metadata.json`:
* Renderiza o fundo com `theme.bg_color` e detalhes de contraste com `theme.accent_color`.
* Posiciona o `icon` oficial e imprime exclusivamente a chamada curta **`{title} — {tagline}`** ($\le 65$ caracteres), sem textos secundários.

### 6.3 Template Estrutural do Rodapé Canônico em Duas Linhas
O perfil Kollontai estabelece o contrato de renderização do rodapé nas 10 línguas oficiais, parametrizando as variáveis de identidade (`{author_affirmation_i18n}`, `{author_name}`, `{author_url}`, `{country_i18n}`) que são preenchidas pelo perfil final:

```html
<footer class="gost-footer">
  <p>{author_affirmation_i18n}</p>
  <p>{title} v{version_full} • <a href="{author_url}" target="_blank" rel="noopener">{author_name}</a> • {country_i18n} • <a href="LICENSE">{license_spdx}</a></p>
</footer>
```

---

## 7. Configuração Declarativa (`.gost/profile.toml`) e Catálogo Dinâmico

Todo repositório declara seu perfil folha, versão imutável, linguagens e idiomas em `.gost/profile.toml` (SSOT local), enquanto seus metadados estruturais residem em `.gost/metadata.json` e são indexados dinamicamente pelo serviço de abastecimento via API:

```toml
# .gost/profile.toml
url = "https://kollontai.2lp.in"
version = "2.3.0"
languages = ["rust"]
locales = ["pt-br", "en"]
```

```json
{
  "schema_version": "1.0.0",
  "slug": "<slug>",
  "title": "<title>",
  "tagline": "<tagline>",
  "summary": "<summary>",
  "tags": ["<tag1>", "<tag2>", "<tag3>"],
  "license": "<spdx>",
  "site_type": "doc"
}
```

---

## 8. Padrões Táticos de Conteinerização Obrigatória de Serviços

Em cumprimento à diretriz estratégica do GOSPLAN, todo serviço de backend, microsserviço ou daemon distribuído no perfil Kollontai DEVE atender aos seguintes padrões de conteinerização:

### 8.1 Anatomia de Imagem (`Dockerfile` / `Containerfile`)
1. **Multi-Stage Hermético:** O estágio de build compila o software hermeticamente; o estágio final copia apenas o binário compilado e artefatos estritamente necessários para uma imagem base minimalista (`alpine` ou `scratch`).
2. **Execução Desprivilegiada Mandatória:** O container DEVE executar sob usuário não-root explicitamente (`user: "1000:1000"`). É proibida a execução contínua como `root`.
3. **Imutabilidade e Efemeridade:** O sistema de arquivos do container é considerado volátil, delegando persistência a volumes nomeados ou bind-mounts explicitados no compose.

### 8.2 Orquestração Declarativa Local (`compose.yaml`)
1. **Extensão Canônica:** A declaração de orquestração utiliza estritamente o nome `compose.yaml` (sendo expressamente banido o uso da extensão obsoleta `.yml`).
2. **Política de Reinício e Healthcheck:** Todo serviço em produção declara `restart: unless-stopped` e uma probe ativa de integridade (`healthcheck` com `interval`, `timeout` e `retries`).
3. **Isolamento de Rede:** Serviços internos operam em redes privadas OCI (`networks: default: internal: true` ou isoladas). Portas só devem ser expostas se o serviço for explicitamente um ponto de ingresso público.

---

## 9. Padrão Tático de Sanidade Pós-Compilação (*Smoke Tests*)

Todo artefato executável gerado no perfil Kollontai está sujeito a validação no escopo canônico `post-build`:

1. **Execução Dinâmica Rápida:** O binário gerado é executado com argumentos de inspeção inofensivos em tempo limite estrito ($\le 3$ segundos).
2. **Prevenção de Falhas Críticas:** O teste detecta e bloqueia falhas de segmentação (`SIGSEGV` / sinal 11), *panics* imediatos de runtime ou ausência de dependências dinâmicas compartilhadas (*shared libraries* faltantes no ambiente).
3. **Isolamento e Limpeza:** A execução não deve deixar processos zumbis ou arquivos temporários não tratados no host.


---

## 10. Decretos Regulamentadores de Engenharia (KOLLONTAI-001 a KOLLONTAI-018)

O catálogo tático do perfil Kollontai estabelece parâmetros objetivos de engenharia e conformidade técnica para todos os projetos subordinados:

| ID | Nome Canônico | Escopo | Severidade | Descrição Sumária |
| :--- | :--- | :--- | :--- | :--- |
| **KOLLONTAI-001** | `README-MAX-LINES` | `project` | `warn` | Teto rigoroso de 50 linhas para o arquivo `README.md`. |
| **KOLLONTAI-002** | `BANNER-DIMENSIONS-AND-RATIO` | `project` | `warn` | Banner institucional exatamente em 1200x630 (proporção 1.91:1) com safe zone. |
| **KOLLONTAI-003** | `DDD-DOMAIN-PURITY` | `project` | `error` | Pureza de domínio: `src/domain/` com zero I/O, rede ou dependências de frameworks. |
| **KOLLONTAI-004** | `STATIC-ANALYSIS-ZERO-WARNINGS` | `ci` | `error` | Linters e análise estática executando com zero advertências (`-D warnings` ou `--strict`). |
| **KOLLONTAI-005** | `FORMAT-CHECK-DETERMINISTIC` | `ci` | `warn` | Verificação determinística de formatação de código (`fmt --check`) na esteira. |
| **KOLLONTAI-006** | `SITE-SECURITY-HEADERS` | `project` | `error` | Cabeçalhos de segurança HTTP em `site/_headers` (anti-sniffing e anti-framing). |
| **KOLLONTAI-007** | `COMPOSE-NON-ROOT-USER` | `project` | `error` | Usuário desprivilegiado `user: "1000:1000"` obrigatório em manifestos compose. |
| **KOLLONTAI-008** | `COMPOSE-HEALTHCHECK-REQUIRED` | `project` | `error` | Sonda de integridade ativa (`healthcheck:`) obrigatória em manifestos compose. |
| **KOLLONTAI-009** | `DOCKERFILE-NON-ROOT-USER` | `project` | `error` | Usuário desprivilegiado `USER 1000:1000` obrigatório em Dockerfiles. |
| **KOLLONTAI-010** | `API-CONTRACT-OPENAPI` | `project` | `error` | Contratos de API em `docs/openapi.yaml` ou `docs/external/` em padrão OpenAPI 3.x. |
| **KOLLONTAI-011** | `FORBIDDEN-TERMS` | `docs` | `warn` | Tabela curada de termos proibidos (sem etiqueta imperialista na norma). |
| **KOLLONTAI-012** | `SMOKE-TEST-SANITY-POST-BUILD` | `post-build` | `error` | Smoke test pós-compilação atestando ausência de SIGSEGV (139) e panics. |
| **KOLLONTAI-013** | `INTL-KEY-PARITY` | `project` | `error` | Paridade genérica de chaves entre dicionários das línguas listadas em `LANGUAGES`. |
| **KOLLONTAI-014** | `RTL-LOGICAL-PROPERTIES-AUDIT` | `project` | `warn` | Auditoria de propriedades lógicas CSS e atributo `dir="rtl"` para idiomas RTL. |
| **KOLLONTAI-015** | `I18N-SITE-FALLBACK-ENGLISH` | `project` | `warn` | Roteador cliente do site adota inglês (`en`) como fallback na ausência do idioma do visitante. |
| **KOLLONTAI-016** | `FORBIDDEN-PATH-DEPENDENCIES` | `project` | `error` | Proibição de dependências locais via caminho (path = "...") em manifestos de pacotes. |
| **KOLLONTAI-017** | `LICENSING-MATRIX-COMPLIANCE` | `project` | `error` | Conformidade da matriz de licenciamento (GPL-3.0 padrão em software e satélites modulares). |
| **KOLLONTAI-018** | `GIT-HOOKS-MAESTRO-PARITY` | `project` | `error` | Hooks essenciais do Git instalados e ativamente gerenciados pelo maestro `cccp`. |

### 10.1 Severidades em Camadas do Catálogo

As severidades do catálogo aplicam a diretriz em camadas da GOST (§17): `error` é reservado ao estrutural — (a) integridade do ciclo DD-TDD e da rastreabilidade, (b) anatomia mínima e metadados canônicos, (c) segurança, (d) contrato com outra camada ou consumidor. Não atendendo a nenhum desses critérios, a regra é `warn`, com bloqueio **somente em auditoria periódica** (escopos `git-history` e `post-build`), nunca como portão de todo commit. **Toda** regra do catálogo tem severidade declarada. Reclassificação registrada (antes: todas constavam como `error`):

| ID | Antes | Depois | Justificativa de camada |
| :--- | :--- | :--- | :--- |
| **KOLLONTAI-001** | `error` | **`warn`** | Forma documental: o teto de linhas do README é apresentação; a existência do README é anatomia, a sua extensão, não. |
| **KOLLONTAI-002** | `error` | **`warn`** | Forma e apresentação: dimensões do banner são ativo visual; não quebram ciclo, segurança nem contrato. |
| **KOLLONTAI-003** | `error` | `error` | (d) Pureza de domínio (GOST-27) é o contrato arquitetural que os adaptadores consomem. |
| **KOLLONTAI-004** | `error` | `error` | (d) Zero warnings é o portão canônico de verificação (GOST §8): a esteira é o contrato de qualidade entre as camadas. |
| **KOLLONTAI-005** | `error` | **`warn`** | Forma: formatação determinística é convenção de estilo verificável; divergência não quebra ciclo, segurança nem contrato. |
| **KOLLONTAI-006** | `error` | `error` | (c) Cabeçalhos de segurança HTTP são proteção ativa do site publicado. |
| **KOLLONTAI-007** | `error` | `error` | (c) Usuário desprivilegiado em compose é contenção de dano de execução. |
| **KOLLONTAI-008** | `error` | `error` | (d) O healthcheck é o contrato de prontidão que o orquestrador consome para decidir o estado do serviço. |
| **KOLLONTAI-009** | `error` | `error` | (c) Usuário desprivilegiado em Dockerfile é contenção de dano de execução. |
| **KOLLONTAI-010** | `error` | `error` | (d) Contrato de API é, por definição, contrato com consumidores. |
| **KOLLONTAI-011** | `error` | **`warn`** | Forma e linguagem: a tabela de termos é curadoria de vocabulário da norma; violação não quebra ciclo, segurança nem contrato técnico. |
| **KOLLONTAI-012** | `error` | `error` | (d) Artefato que nasce quebrado (SIGSEGV/panic) rompe o contrato de entrega com quem o consome. |
| **KOLLONTAI-013** | `error` | `error` | (d) Paridade matemática de chaves (GOST §11.1) é o contrato de internacionalização com as demais línguas. |
| **KOLLONTAI-014** | `error` | **`warn`** | Forma e apresentação: propriedades lógicas CSS e RTL organizam a renderização; divergência não quebra ciclo, segurança nem contrato. |
| **KOLLONTAI-015** | `error` | **`warn`** | Forma e apresentação: o fallback de idioma do roteador é comportamento de exibição do site; não quebra ciclo, segurança nem contrato. |
| **KOLLONTAI-016** | `error` | `error` | (d) Dependência por caminho rompe a reprodutibilidade e o contrato de resolução pelos registros. |
| **KOLLONTAI-017** | `error` | `error` | (d) A matriz de licenciamento (GOST §3) é contrato jurídico com quem recebe e redistribui o software. |
| **KOLLONTAI-018** | `error` | `error` | (a) Os hooks do Maestro são a fiscalização local do ciclo; sem paridade, os portões de commit perdem a garantia. |


---

## 11. Especificações Técnicas Táticas de Linguagens (`languages/`)

A autoridade tática de homologação de toolchains, compiladores e convenções de código é exercida pelo perfil Kollontai. As especificações por stack técnica residem no diretório canônico `languages/`:

- **Rust:** `languages/rust.md` — Edição 2024, `rustc >= 1.100.0`, compilação estática musl, pureza de domínio e arquitetura Hexagonal.
- **JavaScript & TypeScript:** `languages/javascript.md` — Node.js 24 LTS, TypeScript 5.8+, neutralidade WinterCG e ESM nativo.
- **POSIX Shell & Bash:** `languages/shell.md` — Portabilidade `/bin/sh` prioritária e Bash 5.2+ para recursos avançados.
- **Python:** `languages/python.md` — Python 3.12+, `mypy --strict`, linters modernos (`ruff`) e imutabilidade.
- **Go:** `languages/go.md` — Go 1.22+, compilação atômica `CGO_ENABLED=0` e contêineres `FROM scratch`.
- **PHP:** `languages/php.md` — PHP 8.5+ canônico, compatibilidade reversa 8.2+ e `declare(strict_types=1);`.
- **R:** `languages/r.md` — R 4.3+ e reprodutibilidade matemática absoluta.

As especificações de linguagem possuem versionamento SemVer subordinado à norma tática e são publicadas sob `https://kollontai.2lp.in/2.3.0/languages/<lang>.md`.

