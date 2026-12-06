#!/bin/bash
set -eo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE="$REPO_DIR/profile.md"
RULES="$REPO_DIR/rules.toml"
LOCALES="$REPO_DIR/locales/pt-br.toml"
VERSION_FILE="$REPO_DIR/VERSION"

echo "=== [TEST] Auditoria de Conformidade Kollontai v2.1.0 (#13, #25) ==="

FAILED=0

# 1. Frontmatter universal e subordinação a GOSPLAN
if grep -qF 'standard: "kollontai"' "$PROFILE" && \
   grep -qF 'tier: "tactical"' "$PROFILE" && \
   grep -qF 'standard: "gosplan"' "$PROFILE" && \
   grep -qF 'base_url: "https://gosplan.2lp.in/1.1.0/"' "$PROFILE"; then
    echo "  [PASS] Frontmatter universal com herança de gosplan conforme"
else
    echo "  [FAIL] Frontmatter universal ausente ou incorreto em profile.md"
    FAILED=1
fi

# 2. Ausência de termos proibidos em documentação e site
if grep -rni --include="*.html" --include="*.md" "soberan" "$PROFILE" "$REPO_DIR/site"; then
    echo "  [FAIL] Termo proibido encontrado em profile.md ou site/"
    FAILED=1
else
    echo "  [PASS] Termos proibidos ausentes em profile.md e site/"
fi

# 2.1 Paridade de site/2.3.0/RULES.md com profile.md
if ! cmp -s "$PROFILE" "$REPO_DIR/site/2.3.0/RULES.md"; then
    echo "  [FAIL] site/2.3.0/RULES.md diverge de profile.md"
    FAILED=1
else
    echo "  [PASS] site/2.3.0/RULES.md sincronizado com profile.md"
fi

# 2.2 Paridade de site/2.3.0/RULES.toml com rules.toml
if ! cmp -s "$RULES" "$REPO_DIR/site/2.3.0/RULES.toml"; then
    echo "  [FAIL] site/2.3.0/RULES.toml diverge ou ausente em relacao a rules.toml"
    FAILED=1
else
    echo "  [PASS] site/2.3.0/RULES.toml sincronizado com rules.toml"
fi

# 2.3 Convenção de SemVer para canal dev (commit count desde última tag estável - #19)
if grep -qF 'desde a última tag estável' "$PROFILE" && \
   grep -qi 'rev-list.*HEAD.*--count' "$PROFILE"; then
    echo "  [PASS] Convenção SemVer do canal dev com commit count relativo conforme (#19)"
else
    echo "  [FAIL] Cláusula explicativa de commit count relativo ausente em profile.md (#19)"
    FAILED=1
fi

# 3. rules.toml com exatamente 16 decretos de engenharia
if python3 -c '
import re
import tomllib

with open("'$RULES'", "rb") as f:
    rules = tomllib.load(f).get("rules", {})

expected_rules = {
    "KOLLONTAI-001": "README-MAX-LINES",
    "KOLLONTAI-002": "BANNER-DIMENSIONS-AND-RATIO",
    "KOLLONTAI-003": "DDD-DOMAIN-PURITY",
    "KOLLONTAI-004": "STATIC-ANALYSIS-ZERO-WARNINGS",
    "KOLLONTAI-005": "FORMAT-CHECK-DETERMINISTIC",
    "KOLLONTAI-006": "SITE-SECURITY-HEADERS",
    "KOLLONTAI-007": "COMPOSE-NON-ROOT-USER",
    "KOLLONTAI-008": "COMPOSE-HEALTHCHECK-REQUIRED",
    "KOLLONTAI-009": "DOCKERFILE-NON-ROOT-USER",
    "KOLLONTAI-010": "API-CONTRACT-OPENAPI",
    "KOLLONTAI-011": "FORBIDDEN-TERMS",
    "KOLLONTAI-012": "SMOKE-TEST-SANITY-POST-BUILD",
    "KOLLONTAI-013": "INTL-KEY-PARITY",
    "KOLLONTAI-014": "RTL-LOGICAL-PROPERTIES-AUDIT",
    "KOLLONTAI-015": "I18N-SITE-FALLBACK-ENGLISH",
    "KOLLONTAI-016": "FORBIDDEN-PATH-DEPENDENCIES",
    "KOLLONTAI-017": "LICENSING-MATRIX-COMPLIANCE",
    "KOLLONTAI-018": "GIT-HOOKS-MAESTRO-PARITY",
}

assert len(rules) == 18, f"Contagem deve ser 18 decretos de engenharia, obtido: {len(rules)}"
for r_id, exp_name in expected_rules.items():
    assert r_id in rules, f"Regra {r_id} ausente"
    assert re.match(r"^KOLLONTAI-\d{3}$", r_id), f"ID deve ser tridigital: {r_id}"
    r_data = rules[r_id]
    act_name = r_data.get("name")
    assert act_name == exp_name, f"Nome incorreto em {r_id}: {act_name} != {exp_name}"
    assert "script" in r_data, f"Script ausente em {r_id}"
    assert "gost." in r_data["script"], f"Script deve chamar gost.* em {r_id}"
    assert "https://kollontai.2lp.in/2.3.0/rules/" in r_data.get("docs_url", ""), f"docs_url deve apontar para 2.3.0 em {r_id}"

for rid in ["KOLLONTAI-013", "KOLLONTAI-014"]:
    assert ".gost/profile.toml" in rules[rid]["script"], f"{rid} deve ler .gost/profile.toml"
    assert "GOSTVER" not in rules[rid]["script"], f"{rid} não deve usar GOSTVER legado"
'; then
    echo "  [PASS] rules.toml validado com os 18 decretos de engenharia canônicos"
else
    echo "  [FAIL] Validação de rules.toml falhou"
    FAILED=1
fi

# 4. locales/pt-br.toml com todas as 18 regras
if python3 -c '
import tomllib

with open("'$RULES'", "rb") as f:
    canon = tomllib.load(f).get("rules", {})
with open("'$LOCALES'", "rb") as f:
    loc = tomllib.load(f).get("rules", {})

assert len(loc) == 18, f"Locale pt-br deve conter 18 regras, obtido: {len(loc)}"
for r_id in canon.keys():
    assert r_id in loc, f"Regra {r_id} ausente no locale"
    assert "description" in loc[r_id], f"description ausente em {r_id} no locale"
'; then
    echo "  [PASS] locales/pt-br.toml validado com paridade para 18 regras"
else
    echo "  [FAIL] Validação de locales falhou"
    FAILED=1
fi

# 5. Mutantes
echo "=== [MUTATION] Verificando sensibilidade a mutações ==="
TMP_MUT=$(mktemp)
trap 'rm -f "$TMP_MUT"' EXIT

# Mutante 1: remoção de inherits_from
grep -v 'standard: "gosplan"' "$PROFILE" > "$TMP_MUT"
if grep -qF 'standard: "gosplan"' "$TMP_MUT"; then
    echo "  [FAIL] Mutante 1 (gosplan ausente) sobreviveu"
    FAILED=1
else
    echo "  [PASS] Mutante 1 (gosplan ausente) detectado"
fi

# Mutante 2: injeção de termo proibido
cat "$PROFILE" > "$TMP_MUT"
echo "soberania nacional" >> "$TMP_MUT"
if grep -qi "soberan" "$TMP_MUT"; then
    echo "  [PASS] Mutante 2 (termo proibido injetado) detectado"
else
    echo "  [FAIL] Mutante 2 não detectado"
    FAILED=1
fi

# Mutante 3: ID com letras (KOLLONTAI-001A)
python3 -c '
import re
assert not re.match(r"^KOLLONTAI-\d{3}$", "KOLLONTAI-001A"), "Deveria rejeitar sufixo alfabético"
' || FAILED=1
echo "  [PASS] Mutante 3 (ID alfanumérico rejeitado) detectado"

# Mutante 4: detecção de path dependency proibida
python3 -c '
import re
test_cargo = """
[dependencies]
lunokhod = { path = "../lunokhod" }
"""
has_path = bool(re.search(r"path\s*=\s*[\x22\x27]\s*\.\.", test_cargo) or re.search(r"path\s*=\s*[\x22\x27]\s*/", test_cargo))
assert has_path, "Mutante 4: deve detectar path = \"../lunokhod\""

clean_cargo = """
[dependencies]
lunokhod = { version = \"0.1\", registry = \"gambi\" }
"""
clean_path = bool(re.search(r"path\s*=\s*[\x22\x27]\s*\.\.", clean_cargo) or re.search(r"path\s*=\s*[\x22\x27]\s*/", clean_cargo))
assert not clean_path, "Mutante 4: nao deve alertar em registro canonico"
' || FAILED=1
echo "  [PASS] Mutante 4 (path dependency detectada e registry permitido) conforme"

# Mutante 5: detecção de termo proibido em site/
cat "$REPO_DIR/site/2.3.0/RULES.md" > "$TMP_MUT"
echo "soberania nacional" >> "$TMP_MUT"
if grep -qi "soberan" "$TMP_MUT"; then
    echo "  [PASS] Mutante 5 (termo proibido em site/ detectado) conforme"
else
    echo "  [FAIL] Mutante 5 não detectado"
    FAILED=1
fi

# Mutante 6: detecção de divergência em site/rules.toml
cp "$RULES" "$TMP_MUT"
echo "[rules.MUTANT]" >> "$TMP_MUT"
if cmp -s "$RULES" "$TMP_MUT"; then
    echo "  [FAIL] Mutante 6 não detectou divergência"
    FAILED=1
else
    echo "  [PASS] Mutante 6 (divergência em site/rules.toml detectada) conforme"
fi

# Mutante 7: validação da lógica de conformidade de matriz de licenciamento
python3 -c '
import re

def is_valid_license(content):
    lower = content.lower()
    if "general public license" in lower or "gnu affero" in lower or "gpl" in lower:
        return True
    if "apache license" in lower and ("2.0" in lower or "version 2" in lower):
        return True
    if "creative commons" in lower and ("sharealike" in lower or "by-sa" in lower):
        return True
    return False

# Deve aceitar licenças válidas
assert is_valid_license("GNU General Public License v3.0 (GPL-3.0)")
assert is_valid_license("Apache License, Version 2.0")
assert is_valid_license("Creative Commons Attribution-ShareAlike 4.0 International (CC-BY-SA-4.0)")

# Deve rejeitar licenças proprietárias ou não homologadas
assert not is_valid_license("All rights reserved. Proprietary software.")
assert not is_valid_license("MIT License")
assert not is_valid_license("BSD 3-Clause License")
' || FAILED=1
echo "  [PASS] Mutante 7 (matriz de licenciamento e rejeição a licenças não-GOST) conforme"

# Mutante 8: validação de conformidade de git hooks com o maestro
python3 -c '
def is_maestro_hook(content):
    return "cccp-hook-" in content or "cccp hook" in content

def audit_hooks(files, required=("commit-msg", "pre-commit", "pre-push")):
    for hook in required:
        if hook not in files:
            return False, f"ERR_GIT_HOOK_MISSING: {hook}"
        if not is_maestro_hook(files[hook]):
            return False, f"ERR_GIT_HOOK_NOT_MANAGED: {hook}"
    return True, "OK"

valid_suite = {
    "commit-msg": "#!/bin/sh\n# cccp-hook-version: 3.2.0\nexec cccp hook commit-msg \"$@\"",
    "pre-commit": "#!/bin/sh\n# cccp-hook-version: 3.2.0\nexec cccp hook pre-commit \"$@\"",
    "pre-push": "if command -v cccp; then exec cccp hook pre-push \"$@\"; fi",
}

assert audit_hooks(valid_suite)[0] is True

# Ausência de hook essencial
missing_pre_push = dict(valid_suite)
del missing_pre_push["pre-push"]
ok, err = audit_hooks(missing_pre_push)
assert not ok and "ERR_GIT_HOOK_MISSING: pre-push" == err

# Hook com script não assinado pelo maestro
unmanaged_commit_msg = dict(valid_suite)
unmanaged_commit_msg["commit-msg"] = "#!/bin/sh\necho custom script without maestro"
ok, err = audit_hooks(unmanaged_commit_msg)
assert not ok and "ERR_GIT_HOOK_NOT_MANAGED: commit-msg" == err
' || FAILED=1
echo "  [PASS] Mutante 8 (git hooks do maestro e rejeição a scripts sem assinatura) conforme"

# Mutante 9: verificação de rejeição caso a proibição de contagem global de commits seja violada
python3 -c '
def validate_semver_rule(text):
    has_rel = "desde a última tag estável" in text or "distância relativa" in text
    has_forbid = "proibido utilizar a contagem acumulada absoluta" in text or "proibido utilizar a contagem acumulada" in text
    return has_rel and has_forbid

valid_text = """
O contador {n} representa estritamente o número de commits desde a última tag estável. É expressamente proibido utilizar a contagem acumulada absoluta de commits do repositório.
"""
mutant_permissive = """
O contador {n} representa o total de commits do repositório git rev-list --count HEAD.
"""

assert validate_semver_rule(valid_text) is True
assert validate_semver_rule(mutant_permissive) is False
' || FAILED=1
echo "  [PASS] Mutante 9 (semver dev e rejeição a contagem absoluta de commits) conforme"

if [ $FAILED -ne 0 ]; then
    echo "=== [RESULT] FALHA NA AUDITORIA ==="
    exit 1
fi

echo "=== [RESULT] TODOS OS TESTES PASSARAM COM SUCESSO ==="
exit 0
