# Architecture Decision Records (ADR)

Medixus Organization 内で重要な技術判断・運用判断を記録する場所です。
GOVERNANCE.md で ADR を推奨しており、各プロダクトリポジトリは
このディレクトリの規約に準拠してください。

## ADR とは

ADR は、ある時点でなぜその判断をしたかを記録する短い文書です。
未来の自分・新規メンバー・レビュアー・監査者が判断の文脈を追えるようにします。

## いつ ADR を書くか

以下のような変更は ADR を残してください。

- アーキテクチャ・設計上の重要な選択(例: モノリス vs マイクロサービス)
- データモデル・スキーマの方針決定
- 認証 / 認可 / 暗号化方式の選択
- 外部サービス・SaaS・AI API の採用
- 医療情報・個人情報の保存・連携・ログ方針
- 医療安全・規制適合に関わる判断
- リスクを既知のままリリースする判断(GOVERNANCE.md の Risk acceptance も合わせて記録)

機能仕様や実装手順は ADR ではなく、設計ドキュメントや Pull Request で記録します。

## 配置場所

| リポジトリ | 配置 |
| --- | --- |
| `.github`(本リポ) | `docs/adr/NNNN-short-title.md` |
| 各プロダクトリポ | `docs/adr/NNNN-short-title.md` |

リポジトリをまたぐ判断は、`.github` リポに置きます。
特定プロダクトに閉じた判断は、そのプロダクトリポに置きます。

## ファイル名

```text
NNNN-short-title.md
```

- `NNNN` は 4 桁の連番(`0001`, `0002`, ...)
- `short-title` は半角小文字 + ハイフン、5 単語以内
- 例: `0001-adopt-pnpm-as-package-manager.md`, `0002-store-audit-logs-in-separate-system.md`

## テンプレート

[`0000-template.md`](./0000-template.md) をコピーして、新しい ADR を作成してください。

## ステータス

| Status | 意味 |
| --- | --- |
| `Proposed` | 議論中、確定前 |
| `Accepted` | 採用し、有効 |
| `Deprecated` | 採用していたが古くなった。代替案へのリンクを記載 |
| `Superseded by ADR-NNNN` | 別の ADR に置き換えられた |

ADR は **後から書き換えない** ことが原則です。古くなった場合は、新しい ADR を書いて
古い ADR の Status を更新します。これにより、判断の歴史が辿れます。
