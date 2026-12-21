# Changelog

## [0.1.2] - 2026-12-21

### Maintenance
- cascata de versões — Kollontai 2.5.0 (elo Kollontai do lumen/gost#106)' (#44) from chore/gost106-cascata-kollontai-2-5-0 into main
- pular no espelho o teste que exige lunokhod, coberto pela esteira da forja (ref lumen/gost#106)
- atualizar testes de versao para Kollontai 2.5.0 (ref lumen/gost#106 - ph8)
- cascata de versoes: Kollontai 2.5.0 herdando GOSPLAN 1.3.0, snapshot site/2.5.0 e UPGRADE.md encadeado (ref lumen/gost#106)
- espelho de checks no GitHub, molde do lumen/gost#104 (ref lumen/gost#106)

## [0.1.1] - 2026-12-16

### Documentation
- workflow canonico de artefatos compilados (closes #35 - ph9)
- workflow canonico de artefatos compilados release e prerelease rolante (ref #35 - ph3)
- workflow canonico em dois caminhos checks fora publica em casa (closes #34 - ph9)
- workflow canonico em dois caminhos checks no github publica em casa (ref #34 - ph3)
- aplicar severidades em camadas ao catalogo kollontai (closes #33 - ph9)
- sincronizar snapshot site/2.3.0 com o catalogo reclassificado (ref #33 - ph8)
- aplicar severidades em camadas ao catalogo kollontai (ref #33 - ph3)

### Maintenance
- cascata de versões — Kollontai 2.4.0 (elo Kollontai do lumen/gost#55)' (#40) from chore/gost55-cascata-kollontai-2-4-0 into main
- cascata de versoes: Kollontai 2.4.0 herdando GOSPLAN 1.2.0, snapshot site/2.4.0 e UPGRADE.md encadeado (ref lumen/gost#55)
- workflow canônico de artefatos compilados (closes #35)' (#39) from docs/35-workflow-canonico-de-artefatos-release-estavel-na-tag-prerelease-rolante-pro-dev into main
- workflow canônico em dois caminhos — checks no .github, publica em casa (closes #34)' (#38) from docs/34-workflow-canonico-em-dois-arquivos-checks-no-github-publish-no-forgejo into main
- aplicar severidades em camadas ao catálogo Kollontai (closes #33)' (#37) from docs/33-aplicar-severidades-em-camadas-ao-catalogo-kollontai into main
- deploy-site somente em tag v* (lumen/gost#57)' (#36) from ci/gost57-deploy-site-so-tag into main
- deploy-site somente em tag v* (ref lumen/gost#57)

## [Unreleased]

### Documentation
- **spec:** cascata de versões — Kollontai 2.5.0 herdando a GOSPLAN 1.3.0 (cadeia da tranche §4.1), snapshot `site/2.5.0` (com `languages/`) e `UPGRADE.md` encadeado (`replaces` 2.4.0, `valid_since` 2.1.0) (ref lumen/gost#106)
- **spec:** cascata de versões da revisão 2026-12 — Kollontai 2.4.0 herdando a GOSPLAN 1.2.0, snapshot `site/2.4.0` (com `languages/`) e `UPGRADE.md` encadeado (`replaces` 2.3.0, `valid_since` 2.1.0) (ref lumen/gost#55)
- **spec:** severidades do catálogo Kollontai reclassificadas pela diretriz em camadas da GOST (§17) — 6 regras para `warn` (001, 002, 005, 011, 014, 015), 12 mantidas em `error`, coluna Severidade no §10 e nova §10.1 com antes/depois e justificativas; snapshot `site/2.3.0/RULES.*` sincronizado no próprio ticket (decisão A) (closes #33)
- **spec:** workflow canônico reescrito em dois caminhos (§5) — arquivo de checks em `.github/workflows` com a guarda `server_url` e publicação pelos serviços de casa (Gossnab/Kombinat/`cccp release`), com o publish via `.forgejo/workflows` aposentado e imagens no GHCR; snapshot `site/2.3.0/RULES.md` sincronizado no próprio ticket (decisão A) (closes #34)
- **spec:** workflow canônico de artefatos compilados descrito (nova §5.5) — job junto dos checks, release no GitHub com o token embutido do Actions, estável só na tag, dev em prerelease rolante única e redistribuição pelo Kombinat; snapshot `site/2.3.0/RULES.md` sincronizado no próprio ticket (decisão A) (closes #35)

## [0.1.0] - 2026-12-15

### Features
- publicar Kollontai 2.3.0 e profile.toml (closes #31 - ph9)
- **profile:** publicar Kollontai 2.3.0 e site (ref #31 - ph5)
- atualizar rustc 1.100.0 e publicar 2.2.0 (closes #30 - ph9)
- atualizar rustc 1.100.0 e publicar 2.2.0 (ref #30 - ph5)
- hospedar especificacoes de linguagem (closes #26 - ph9)
- validar testes de mutacao de linguagem (ref #26 - ph7)
- atualizar changelog de linguagens (ref #26 - ph6)
- hospedar especificacoes de linguagens (ref #26 - ph5)
- publicar versions.json e rotas (closes #20 - ph9)
- publicar versions.json e rotas (ref #20 - ph5)
- normatizar paridade de git hooks com o maestro (closes #18 - ph9)
- implementar regra KOLLONTAI-018 para git hooks (ref #18 - ph5)
- especificar regra KOLLONTAI-018 para git hooks (ref #18 - ph3)
- especificar regra KOLLONTAI-017 de licenca (ref #17 - ph3)
- especificar site/rules.toml no perfil (ref #16 - ph3)
- especificar saneamento de site/profile.md (ref #15 - ph3)
- criar regra KOLLONTAI-016 contra path deps (closes #14 - ph9)
- adicionar mutante para KOLLONTAI-016 (ref #14 - ph6)
- implementar regra KOLLONTAI-016 contra path deps (ref #14 - ph5)
- especificar regra KOLLONTAI-016 contra path deps (ref #14 - ph3)
- regra KOLLONTAI-010 smoke test (closes #12 - ph9)
- testes de mutacao para KOLLONTAI-010 (ref #12 - ph6)
- implementar regra KOLLONTAI-010 post-build (ref #12 - ph5)
- testes para regra KOLLONTAI-010 (ref #12 - ph4)
- validadores de conteiner e api (closes #11 - ph9)
- validar regras KOLLONTAI-008 e 009 no suite (ref #11 - ph4)
- declarar regras taticas KOLLONTAI-008 e 009 (ref #11 - ph3)
- padroes taticos de conteinerizacao e compose (closes #10 - ph9)
- testes de mutacao de conteinerizacao (ref #10 - ph6)
- padroes taticos de conteinerizacao (ref #10 - ph5)
- adicionar teste para padroes de conteinerizacao (ref #10 - ph4)
- especificar padroes taticos de conteinerizacao (ref #10 - ph3)
- **spec:** subordinar kollontai a gosplan (closes #9 - ph9)
- **spec:** implementar subordinacao e regras tridigitais (ref #9 - ph5)
- padronizar canais stable e dev com dispatch (closes #8 - ph9)
- **profile:** padronizar canais stable e dev com dispatch (ref #8)
- normatizar segregacao de aliases e idempotencia (closes #7 - ph9)
- validar quality gate e auditoria gost (ref #7 - ph8)
- documentar analise de mutacao dos canais (ref #7 - ph7)
- refatorar e polir assercoes de canais (ref #7 - ph6)
- normatizar segregacao de aliases e idempotencia (ref #7 - ph5)
- adicionar teste falho de canais e idempotencia (ref #7 - ph4)
- especificar segregacao de aliases e idempotencia (ref #7 - ph3)
- **spec:** atualizar secao 4 com xdg e gestao jornaleira (#5)
- **spec:** align kollontai profile with gost 1.5.0 (#3)
- **spec:** definir redundancia mandatoria de backup mirror no perfil
- **site:** publicar perfil na borda em kollontai.2lp.in
- **spec:** atualizar perfil com php 8.5/8.2, shell posix e node 24
- **spec:** renomear para perfil kollontai, rust 1.99 e dioxus 0.8
- **spec:** adicionar rodape canonico multilingue e auto-update watchtower
- initial release do perfil de implementacao lumen

### Bug Fixes
- isencao de ci na regra KOLLONTAI-018 (closes #28 - ph9)
- implementar bypass de ci na regra KOLLONTAI-018 (ref #28 - ph5)
- adicionar red test para bypass de ci KOLLONTAI-018 (ref #28 - ph4)
- especificar isencao de ci para KOLLONTAI-018 (ref #28 - ph3)
- sincronizar RULES.md com profile.md (closes #25 - ph9)
- **site:** sincronizar RULES.md com profile.md (ref #25 - ph5)
- delegar testes normativos na esteira de ci (closes #22 - ph9)
- delegar testes a suite normativa sem duplicacao (ref #22 - ph3)
- implementar KOLLONTAI-017 de licenca (closes #17 - ph9)
- adicionar mutante para matriz de licenca (ref #17 - ph6)
- implementar regra KOLLONTAI-017 de licenca (ref #17 - ph5)
- disponibilizar site/rules.toml (closes #16 - ph9)
- adicionar mutante para site/rules.toml (ref #16 - ph6)
- disponibilizar site/rules.toml sincronizado (ref #16 - ph5)
- sincronizar site/profile.md e purgar termos (closes #15 - ph9)
- adicionar mutante para site/profile.md (ref #15 - ph6)
- sincronizar site/profile.md e purgar termos (ref #15 - ph5)
- **ci:** remover fallback pages e manter cloudflare (closes #6)
- **ci:** remover step legado de pages e consolidar cloudflare (#6)
- **footer:** adicionar timestamp ISO UTC no rodape canonico (closes #1)

### Refactoring
- delegar deploy do site ao kombinat (closes #29 - ph9)
- especificar delegacao de site ao kombinat (ref #29 - ph3)
- purga de elementos obsoletos no kollontai (closes #27 - ph9)
- unificar artefatos sob site version (closes #21 - ph9)
- quality gate aprovado em suite de testes (ref #21 - ph8)
- mutacao de omissao de versions no catalogo (ref #21 - ph7)
- atualizar laudo de execucao na spec (ref #21 - ph6)
- remover duplicatas da raiz de site (ref #21 - ph5)
- testes rejeitando artefatos na raiz de site (ref #21 - ph4)
- docs(specs): unificar artefatos normativos (ref #21 - ph3)
- sanear 15 decretos kollontai (closes #13 - ph9)
- adicionar mutante de id tridigital (ref #13 - ph6)
- implementar 15 decretos kollontai (ref #13 - ph5)
- especificar 15 decretos kollontai (ref #13 - ph3)
- **changelog:** documentar correcao do ci deploy (#6)
- **docs:** registrar atualizacao da secao 4 no changelog (#5)

### Documentation
- **profile:** alinhar Kollontai 2.3.0 e profile.toml (ref #31 - ph3)
- spec de rustc 1.100.0 e upgrade.md 2.2.0 (ref #30 - ph3)
- **spec:** especificacao de linguagens na camada tatica (#26 - ph3)
- formalizar contratos de cd e fronteira (closes #24 - ph9)
- atualizar taxonomia tatico-generica (closes #23 - ph9)
- especificar catalogo versions.json (ref #20 - ph3)
- esclarecer semver commit count do canal dev (closes #19 - ph9)
- esclarecer semver dev commit count no perfil (ref #19 - ph5)
- especificar convencao de commit count no canal dev (ref #19 - ph3)
- especificar KOLLONTAI-010 smoke test (ref #12 - ph3)
- **spec:** especificar subordinacao a gosplan e rules (ref #9 - ph3)
- **spec:** especificar remocao de pages e deploy cloudflare (#6)
- **spec:** padronizar ciclo de updates e jornaleira (closes #5)
- **spec:** definir contrato de update xdg e jornaleira (#5)
- finalize Kollontai 2.0.0 alignment (closes #4)
- specify Kollontai 2.0.0 profile architecture (ref #4 - ph3)
- update changelog for gost 1.5.0 upgrade (closes #3)
- formalize spec for gost 1.5.0 upgrade (#3)
- **profile:** document site_type and ssot rules (closes #2)
- **spec:** replace local dual push with forge-side push mirroring

### Testing
- **profile:** testes red de Kollontai 2.3.0 (ref #31 - ph4)
- red tests para upgrade.md e toolchain 1.100.0 (ref #30 - ph4)
- **languages:** teste de conformidade de linguagens (#26 - ph4)
- validar mutantes de versions.json (ref #20 - ph7)
- auditoria falha para versions.json (ref #20 - ph4)
- validar mutante de semver commit count dev (ref #19 - ph7)
- red test de semver commit count dev (ref #19 - ph4)
- validar mutantes de git hooks do maestro (ref #18 - ph7)
- adicionar red test para KOLLONTAI-018 (ref #18 - ph4)
- exigir KOLLONTAI-017 e paridade de 17 regras (ref #17 - ph4)
- testar presenca de site/rules.toml (ref #16 - ph4)
- testar ausencia de termos proibidos no site (ref #15 - ph4)
- testar regra KOLLONTAI-016 em rules.toml (ref #14 - ph4)
- definir testes para 15 decretos kollontai (ref #13 - ph4)
- **mutation:** adicionar testes de mutacao normativa (ref #9 - ph7)
- **spec:** adicionar teste de auditoria de conformidade (ref #9 - ph4)
- **profile:** adicionar verificacao de dispatch e canais (ref #8)
- **ci:** cobrir mutacoes de worktree e deploy cloudflare (#6)
- **ci:** adicionar suite de testes para contrato de deploy (#6)
- **updater:** cobrir mutacoes de jornada e intervalo xdg (#5)
- **updater:** adicionar suite de testes para contrato xdg (#5)
- add mutation testing for kollontai norm integrity (#3)
- add automated compliance audit for gost 1.5.0 (#3)

### Maintenance
- migrar e purgar specs efemeras (closes #32 - ph9)
- **docs:** purgar specs efemeras migradas para forja (ref #32 - ph5)
- quality gate e changelog aprovados (ref #20 - ph8)
- quality gate e changelog para semver dev (ref #19 - ph8)
- quality gate e changelog para KOLLONTAI-018 (ref #18 - ph8)
- **version:** sincronizar VERSION para 0.1.0-dev.34 (#6)
- **version:** sincronizar VERSION para 0.1.0-dev.27 (#5)
- **version:** sincronizar VERSION para 0.1.0-dev.20+20261027.dc495fb
- implement Kollontai 2.0.0 and toolchains (ref #4 - ph5)
- **version:** sincronizar VERSION para 0.1.0-dev.16+20261020.fedeae6
- **gost:** update GOST specification alignment to v1.4.0

## [Unreleased]

### Features
- **docs:** migrar specs efemeras de `docs/` para a forja e purgar diretorio conforme `GOSPLAN-005` (closes #32)
- **profile:** elevar Kollontai para `2.3.0` herdando GOSPLAN `1.1.0`, migrar `KOLLONTAI-013`/`014` para `.gost/profile.toml` e publicar `site/2.3.0/` (closes #31)

### Fixes
- **ci:** delegar deploy do site ao Kombinat via Generic Packages (`cccp package upload site`) (closes #29)
- **rules:** dispensar checagem de hooks do maestro em esteiras de ci na regra KOLLONTAI-018 (closes #28)
- **site:** sincronizar site/2.1.0/RULES.md com profile.md para paridade de auditoria (closes #25)

### Documentation
- **profile:** formalizar contratos de cd e fronteira e purgar perfil lumen (closes #24)
- **profile:** atualizar taxonomia tatico-generica de ferramentas (closes #23)

### Refactored
- **site:** unificar artefatos normativos sob site/{version}/ eliminando rotas duplicadas (closes #21)

### Features
- **languages:** hospedar e versionar especificacoes de linguagem na camada tatica (closes #26)
- **catalog:** disponibilizar catalogo versions.json e rotas versionadas (closes #20)
- **docs:** esclarecer convenção de commit count relativo para canal dev (closes #19)
- **rules:** normatizar paridade de git hooks com o maestro via KOLLONTAI-018 (closes #18)
- **rules:** criar regra KOLLONTAI-017 de matriz de licenciamento (closes #17)
- **site:** disponibilizar rules.toml em site/rules.toml (closes #16)
- **site:** sincronizar site/profile.md e purgar termos proibidos do site (closes #15)
- **rules:** criar regra KOLLONTAI-016 de proibição de dependências via path (closes #14)
- **rules:** sanear catálogo tático com os 15 decretos de engenharia (closes #13)
- **rules:** implementar regra KOLLONTAI-010 smoke test pos-build (closes #12)
- **rules:** introduzir validadores de contratos de api e containerizacao com scope project (closes #11)

## [2.1.0] - 2026-11-08

### Features
- **docker:** estabelecer padroes taticos de conteinerizacao e compose (closes #10)
- **spec:** subordinar perfil Kollontai ao GOSPLAN v1.0.0 com tier tático (closes #9)
- **rules:** migrar catálogo de validação para rules.toml com scripts Lua e locales (ref #9)
- **hygiene:** purgar terminologias proibidas e adotar frontmatter universal (ref #9)

## [2.0.0] - 2026-10-26

### Features
- **spec:** alinhar perfil Kollontai com a norma GOST v2.0.0 (closes #4)
- **spec:** institucionalizar o Maestro cccp e parametrizar .cccprc (ref #4)
- **spec:** fixar matriz de toolchain pinning para Rust, PHP, Shell, JS/TS, R, Go e Python (ref #4)
- **spec:** padronizar protocolos de auto-atualizacao XDG e catalogo da Banca (ref #4)
- **spec:** estabelecer esteira hermetica ci.yml de 3 filas e isolamento inbox/* (ref #4)
- **spec:** expurgar Watchtower e obrigatoriedade de act em pre-push (ref #4)

## [Unreleased]

### Refactored
- **site:** unificar artefatos normativos sob site/{version}/ eliminando rotas duplicadas (closes #21)

### Features
- **spec(channels):** padronizar canais stable e dev com contrato de esteira desacoplada (closes #8)
- **spec(channels):** normatizar segregação de aliases de distribuição (latest vs latest-dev e X.Y.Z-dev) e idempotência de publicação com pre-delete contra HTTP 409 (#7)

### Bug Fixes
- **ci:** remover step legado de pages e consolidar deploy no Cloudflare Workers (#6)

### Features
- **spec(updater):** padronizar ciclo de vida de updates XDG com gestão central pela Jornaleira e persistência de canal (#5)

### Bug Fixes
  - (footer) ajustar definicoes canonicas dos rodapes com timestamp ISO UTC (closes #1)

### Features
  - (spec) sincronizar conformidade com GOST 1.5.0 e anatomia (closes #3)
  - (spec) adicionar rodape canonico multilingue e auto-update watchtower
  - initial release do perfil de implementacao lumen

## Previous Releases

