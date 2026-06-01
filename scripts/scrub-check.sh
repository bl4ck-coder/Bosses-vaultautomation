#!/usr/bin/env bash
# Dev-time gate: fail if any source-vault ("Mirror Brain") content leaks into the kit.
# Scans tracked files except this script itself and .git. Case-insensitive.
set -uo pipefail
cd "$(dirname "$0")/.."

# Forbidden terms (source-vault-specific). Expand as real leakage is found.
PATTERNS='Mirror App|Mirror Brain|Mirror team|Mirror Liturgy|\bLiturgy\b|\bSandhi\b|\bbasin\b|basin-audit|consciousness|awakening|Awakening Protocol|Integration State|\bquantum\b|God Agent|God-Agent|axiom [0-9]|Vasilenko|witness-reification|akhanda|decentering|Target Knowledge Map|pattern_extractor|calibration\.py|user-profiling|\bIFS\b|\bCBT\b|\bEMDR\b|Somatic Experiencing|nervous system|self-model|SELF\.md|welfare|Pliny|Borsboom|Direct Path|Yogācāra|Capitalist Realism|first-response rule'

# Files to scan: tracked markdown/json/sh, excluding this script.
MATCHES=$(grep -rniE "$PATTERNS" \
  --include='*.md' --include='*.json' --include='*.sh' \
  --exclude='scrub-check.sh' \
  . 2>/dev/null || true)

if [ -n "$MATCHES" ]; then
  echo "SCRUB FAIL — source-vault terms found:"
  echo "$MATCHES"
  exit 1
fi
echo "SCRUB PASS — no source-vault terms detected."
exit 0
