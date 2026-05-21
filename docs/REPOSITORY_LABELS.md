# Repository Labels

Medixus Organization の Issue / Pull Request で使う共通ラベル定義です。
Issue テンプレート(`.github/ISSUE_TEMPLATE/`)はこれらのラベルを自動付与する想定です。
新規リポジトリ作成時、または既存リポジトリで Issue テンプレートを使う前に、
このリストのラベルを作成してください。

GitHub の仕様上、Issue テンプレートで `labels` を指定する場合、対象リポジトリに
そのラベルが存在しない場合は付与されません。

参考: <https://docs.github.com/communities/using-templates-to-encourage-useful-issues-and-pull-requests/configuring-issue-templates-for-your-repository#configuring-the-template-chooser>

## Required labels

すべての Medixus リポジトリで必ず作成してください。

| Name | Color | Description | 用途 |
| --- | --- | --- | --- |
| `bug` | `#d73a4a` | Something isn't working | bug_report.yml |
| `enhancement` | `#a2eeef` | New feature or request | feature_request.yml |
| `documentation` | `#0075ca` | Improvements or additions to documentation | documentation.yml |
| `needs-triage` | `#fbca04` | Awaiting maintainer triage | 全テンプレート共通 |
| `safety` | `#b60205` | Medical / clinical safety concern | safety_compliance.yml |
| `compliance` | `#5319e7` | Privacy, medical advertising, or regulatory compliance | safety_compliance.yml |

`bug` / `enhancement` / `documentation` は GitHub が新規リポ作成時に自動付与する
デフォルトラベルです。色や説明文を上書きしたい場合のみ、明示的に作成してください。

## Recommended labels

Medixus の運用上、追加で推奨するラベルです。チームで合意の上で導入してください。

| Name | Color | Description | 用途 |
| --- | --- | --- | --- |
| `security` | `#b60205` | セキュリティ関連だが脆弱性報告ではないもの | 内部リファクタや改善 |
| `medical-review` | `#b60205` | Medical safety reviewer 必須 | GOVERNANCE.md 連動 |
| `compliance-review` | `#5319e7` | Compliance reviewer 必須 | 同上 |
| `dependencies` | `#0366d6` | Dependency updates | dependabot 連動 |
| `github-actions` | `#000000` | GitHub Actions workflow and automation updates | dependabot 連動 |
| `breaking-change` | `#d93f0b` | Breaking change を含む | リリースノート |
| `discussion` | `#cccccc` | 議論・方向性確認 | ADR を起こす前段階 |
| `wontfix` | `#ffffff` | 対応しない判断をしたもの | GitHub default |
| `duplicate` | `#cfd3d7` | 既存 Issue/PR と重複 | GitHub default |
| `good first issue` | `#7057ff` | 新規コントリビュータ向け | GitHub default |
| `help wanted` | `#008672` | コントリビュータを歓迎 | GitHub default |

## ラベルの作成方法

### Option 1: GitHub CLI で一括作成(推奨)

リポジトリのルートで以下を実行します。

```bash
# medixus-inc/.github に対して
bash scripts/setup-labels.sh medixus-inc/.github

# 各プロダクトリポに対して
bash scripts/setup-labels.sh medixus-inc/medixus-os
bash scripts/setup-labels.sh medixus-inc/medixus-os-infra
```

詳細は [`scripts/setup-labels.sh`](../scripts/setup-labels.sh) を参照。

### Option 2: GitHub Web UI で個別作成

リポジトリの **Issues → Labels → New label** から、上記表に従って 1 つずつ作成します。
リポジトリ数が少ない初期はこれでも可。

### Option 3: ラベル同期 GitHub Actions(将来検討)

リポジトリが 5 個以上に増えたら、`labels.yml` を Single Source of Truth として
全リポに自動同期するワークフローを検討してください。

代表的な OSS Action:

- [crazy-max/ghaction-github-labeler](https://github.com/crazy-max/ghaction-github-labeler)
- [EndBug/label-sync](https://github.com/EndBug/label-sync)

## ラベル変更時のフロー

1. 本ドキュメントを Pull Request で更新する
2. レビュー後 main にマージ
3. [`scripts/setup-labels.sh`](../scripts/setup-labels.sh) を更新
4. 各リポに `bash scripts/setup-labels.sh <org/repo>` を再実行
   (`--force` フラグで既存ラベルの色・説明文も上書き)

## Issue テンプレートで使われているラベルとの対応

| テンプレート | 自動付与されるラベル |
| --- | --- |
| `bug_report.yml` | `bug`, `needs-triage` |
| `feature_request.yml` | `enhancement`, `needs-triage` |
| `documentation.yml` | `documentation`, `needs-triage` |
| `safety_compliance.yml` | `safety`, `compliance`, `needs-triage` |

これらのラベルが対象リポに存在しないと、Issue 作成時にラベルが付かないだけで
テンプレート自体は動作します。ただし triage がしづらくなるため、必ず事前作成を推奨します。

## 関連ドキュメント

- [NEW_REPOSITORY_CHECKLIST.md](./NEW_REPOSITORY_CHECKLIST.md)
- [GOVERNANCE.md](../GOVERNANCE.md)
- [scripts/setup-labels.sh](../scripts/setup-labels.sh)
