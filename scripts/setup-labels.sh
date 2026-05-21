#!/usr/bin/env bash
# scripts/setup-labels.sh
#
# Medixus Organization 共通ラベルを指定リポジトリに一括作成 / 更新します。
# ラベル定義の Single Source of Truth は docs/REPOSITORY_LABELS.md です。
# 変更時は両方を合わせて更新してください。
#
# Usage:
#   bash scripts/setup-labels.sh <org>/<repo>
#
# Examples:
#   bash scripts/setup-labels.sh medixus-inc/.github
#   bash scripts/setup-labels.sh medixus-inc/medixus-os
#
# Requirements:
#   - GitHub CLI (gh) がインストール済み: https://cli.github.com/
#   - gh auth login で認証済み
#   - 対象リポジトリへの admin もしくは write 権限

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <org>/<repo>" >&2
  echo "Example: $0 medixus-inc/.github" >&2
  exit 1
fi

REPO="$1"

if ! command -v gh >/dev/null 2>&1; then
  echo "Error: GitHub CLI (gh) が見つかりません。" >&2
  echo "  https://cli.github.com/ からインストールしてください。" >&2
  exit 1
fi

# ラベル定義: name|color|description
# 色は GitHub のカラーコード(# は不要)。説明は半角カンマを含まないこと。
LABELS=(
  # Required: GitHub default の上書き
  "bug|d73a4a|Something isn't working"
  "enhancement|a2eeef|New feature or request"
  "documentation|0075ca|Improvements or additions to documentation"
  # Required: Medixus 独自
  "needs-triage|fbca04|Awaiting maintainer triage"
  "safety|b60205|Medical or clinical safety concern"
  "compliance|5319e7|Privacy, medical advertising, or regulatory compliance"
  # Recommended
  "security|b60205|Security-related but not a vulnerability report"
  "medical-review|b60205|Requires medical safety reviewer"
  "compliance-review|5319e7|Requires compliance reviewer"
  "dependencies|0366d6|Dependency updates"
  "github-actions|000000|GitHub Actions workflow and automation updates"
  "breaking-change|d93f0b|Contains breaking changes"
  "discussion|cccccc|Discussion before action"
)

echo "Target repository: ${REPO}"
echo "Creating or updating ${#LABELS[@]} labels..."
echo ""

FAILED=0

for entry in "${LABELS[@]}"; do
  IFS='|' read -r name color description <<< "${entry}"
  printf "  %-20s " "${name}"
  if gh label create "${name}" \
      --repo "${REPO}" \
      --color "${color}" \
      --description "${description}" \
      --force >/dev/null 2>&1; then
    echo "OK"
  else
    echo "FAILED" >&2
    FAILED=1
  fi
done

if [[ "${FAILED}" -ne 0 ]]; then
  echo "" >&2
  echo "One or more labels failed to create or update." >&2
  exit 1
fi

echo ""
echo "Done. Verify with: gh label list --repo ${REPO}"
