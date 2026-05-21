# Governance

このドキュメントは、Medixus Organization の GitHub リポジトリにおける意思決定、役割、レビューの基本方針を定義します。各リポジトリに独自のガバナンスがある場合は、そちらを優先します。

## Principles

- 患者安全、個人情報保護、セキュリティをスピードより優先する
- 医師の判断を代替するように見える AI 表現・機能は慎重に扱う
- 重要な設計判断は記録し、後から追跡できるようにする
- 権限、責任、承認者を明確にする
- 公開リポジトリには公開可能な情報だけを置く

## Roles

### Maintainer

- リポジトリの方向性、優先順位、レビュー体制を管理する
- Issue / Pull Request のラベル、マイルストーン、リリースを管理する
- 必要に応じて追加レビューを割り当てる

### Code owner

- 特定領域の設計、品質、保守性に責任を持つ
- 破壊的変更、依存関係追加、権限変更、データ構造変更をレビューする

### Security reviewer

- 認証、認可、Secrets、監査ログ、依存関係、クラウド設定をレビューする
- 脆弱性報告のトリアージに参加する

### Medical / clinical safety reviewer

- 問診、トリアージ、AI サマリ、患者向け文言、医師向け支援表示、同意管理に関わる変更をレビューする
- AI が診断・治療判断を代替するように見えないか確認する

### Compliance / privacy reviewer

- 個人情報、医療情報、ログ、データ保存、外部委託、医療広告表現に関わる変更をレビューする

### 現在の GitHub team mapping

現時点の GitHub Organization には `admin` / `engineers` / `infra` の3チームだけを作成しているため、上記ロールは次のように運用します。

| Governance role | Current GitHub team |
| --- | --- |
| Maintainer / Code owner | `@medixus-inc/engineers`、領域により `@medixus-inc/admin` |
| Security reviewer | `@medixus-inc/infra` + `@medixus-inc/admin` |
| Medical / clinical safety reviewer | `@medixus-inc/admin` |
| Compliance / privacy reviewer | `@medixus-inc/admin`、データ・権限・監査ログに関わる場合は `@medixus-inc/infra` も参加 |

専任体制ができたら、`security` / `medical-safety` / `compliance` などのチームを追加し、`CODEOWNERS` を分割してください。

## Decision making

通常の変更は、担当メンテナと code owner の承認で進めます。以下に該当する変更は、追加承認が必要です。

| Change | Required review |
| --- | --- |
| 認証・認可・権限変更 | Security reviewer |
| 患者情報・医療情報の保存・閲覧・連携 | Security + Compliance / privacy reviewer |
| AI プロンプト・AI 出力・医師向け支援表示 | Medical / clinical safety reviewer |
| 患者向け文言・LP・通知・広告表現 | Medical / clinical safety + Compliance reviewer |
| 診療録、レセプト、会計、同意管理 | Medical / clinical safety + Compliance reviewer |
| 本番リリースやデータ移行 | Maintainer + Security reviewer |

## Risk acceptance

リスクを既知のままリリースする場合は、Pull Request または ADR に以下を記録します。

- リスク内容
- 影響範囲
- 緩和策
- 代替案
- 受容理由
- 期限または再評価タイミング
- 承認者

## ADRs

重要な技術判断は ADR、Architecture Decision Record、として記録することを推奨します。

推奨ファイル名:

```text
docs/adr/0001-short-title.md
```

最低限含める項目:

- Context
- Decision
- Alternatives considered
- Consequences
- Security / privacy impact
- Medical safety impact, if applicable

## Repository lifecycle

新規リポジトリ作成時は `docs/NEW_REPOSITORY_CHECKLIST.md` を確認してください。アーカイブする場合は、README にステータス、代替リポジトリ、サポート終了日を明記してください。
