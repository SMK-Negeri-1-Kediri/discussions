#!/bin/sh
# Cek dokumen ruang diskusi. Dipakai CI Woodpecker dan bisa dijalankan lokal:
#   sh scripts/check-docs.sh
set -u
fail=0
required="README.md LICENSE AGENTS.md CONTRIBUTING.md CODE_OF_CONDUCT.md SECURITY.md SUPPORT.md .gitignore .gitattributes .woodpecker.yaml scripts/check-docs.sh .github/ISSUE_TEMPLATE/config.yml .github/ISSUE_TEMPLATE/bug.md .github/ISSUE_TEMPLATE/fitur.md .github/ISSUE_TEMPLATE/audit.md .github/DISCUSSION_TEMPLATE/q-a.yml .github/DISCUSSION_TEMPLATE/general.yml .github/DISCUSSION_TEMPLATE/ideas.yml .github/DISCUSSION_TEMPLATE/show-and-tell.yml scripts/check-links.sh docs/peninjauan-ci.md docs/runbook-moderasi.md"
for f in $required; do
  if [ ! -s "$f" ]; then echo "MISSING/EMPTY: $f"; fail=1; continue; fi
  if [ -n "$(tail -c 1 "$f")" ]; then echo "NO-TRAILING-NEWLINE: $f"; fail=1; fi
done
grep -q "SMK Negeri 1 Kediri" README.md || { echo "README tanpa identitas sekolah"; fail=1; }
grep -q "MIT License" LICENSE || { echo "LICENSE bukan MIT"; fail=1; }
grep -q "^Copyright (c)" LICENSE || { echo "LICENSE tanpa baris copyright"; fail=1; }
if [ -d .github/workflows ]; then echo "GitHub Actions workflow ditemukan; CI repo ini Woodpecker saja"; fail=1; fi
grep -q "^blank_issues_enabled: false" .github/ISSUE_TEMPLATE/config.yml || { echo "config.yml: blank issue belum dimatikan"; fail=1; }
for t in .github/ISSUE_TEMPLATE/bug.md .github/ISSUE_TEMPLATE/fitur.md .github/ISSUE_TEMPLATE/audit.md; do
  for key in "name:" "about:" "title:" "labels:"; do
    grep -q "^$key" "$t" || { echo "FRONTMATTER $key hilang: $t"; fail=1; }
  done
  grep -q "Bukti (wajib)" "$t" || { echo "Template tanpa bagian Bukti (wajib): $t"; fail=1; }
done
# Tautan relatif antar-dokumen harus menunjuk berkas yang ada.
for f in README.md AGENTS.md CONTRIBUTING.md CODE_OF_CONDUCT.md SECURITY.md SUPPORT.md; do
  [ -f "$f" ] || continue
  for link in $(grep -oE '\]\([^)]+\)' "$f" | sed 's/^](//; s/)$//'); do
    case "$link" in http://*|https://*|mailto:*|'#'*) continue ;; esac
    target=$(printf '%s' "$link" | cut -d'#' -f1)
    [ -n "$target" ] || continue
    if [ ! -e "$target" ]; then echo "BROKEN-LINK: $f -> $link"; fail=1; fi
  done
done
# Pola secret yang jelas tidak boleh tercommit di dokumen (script ini dikecualikan
# karena memuat polanya sendiri). Nilai yang cocok tidak dicetak.
pat='ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|BEGIN [A-Z ]*PRIVATE KEY'
for f in $required; do
  [ "$f" = "scripts/check-docs.sh" ] && continue
  [ -f "$f" ] || continue
  if grep -Eq "$pat" "$f"; then echo "SECRET-PATTERN: $f"; fail=1; fi
done

grep -q "Pamer Karya" README.md || err "padanan kategori Bahasa Indonesia hilang di README"
grep -q "USULAN, belum disahkan" docs/runbook-moderasi.md || err "runbook moderasi harus ditandai usulan"
# image CI ter-pin digest dan trigger hanya push/PR
grep -Eq 'image: alpine:[0-9]+\.[0-9]+@sha256:[0-9a-f]{64}' .woodpecker.yaml || { echo ".woodpecker.yaml: image alpine belum ter-pin digest"; fail=1; }
grep -q 'event: \[push, pull_request\]' .woodpecker.yaml || { echo ".woodpecker.yaml: filter event push/pull_request hilang"; fail=1; }
# outline heading README: tepat satu H1, level tidak melompat
awk '/^#{1,6} / { n=length($1); if (n==1) h1++; if (prev && n>prev+1) bad=1; prev=n } END { exit !(h1==1 && !bad) }' README.md || { echo "outline heading README rusak"; fail=1; }
if [ "$fail" -eq 0 ]; then echo "check-docs ok"; fi
exit "$fail"
