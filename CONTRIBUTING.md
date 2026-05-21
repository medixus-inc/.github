# Contributing to Medixus repositories

Medixus への貢献に関心を持っていただきありがとうございます。医療領域のソフトウェアでは、機能の速さだけでなく、患者安全、個人情報保護、セキュリティ、監査可能性、説明責任が重要です。

このガイドは、Medixus Organization 内のリポジトリに共通する基本ルールです。各リポジトリに独自の `CONTRIBUTING.md` がある場合は、そちらを優先してください。

## Before you start

- 既存の Issue / Pull Request を確認してください
- 大きな変更は、実装前に Issue または Discussion で意図を共有してください
- セキュリティ脆弱性は公開 Issue に書かず、`SECURITY.md` に従ってください
- 実患者データ、個人情報、診療情報、秘密情報は絶対に投稿しないでください

## What not to include

Issue、Pull Request、Discussion、コメント、ログ、スクリーンショット、テストデータ、AI プロンプトには、以下を含めないでください。

- 氏名、住所、電話番号、メールアドレス、生年月日などの個人情報
- 問診内容、診療録、検査結果、処方情報、保険情報
- API キー、トークン、秘密鍵、Cookie、セッション情報
- 未公開の契約情報、資本政策、提携情報、法務判断
- 脆弱性の攻撃手順や悪用可能な PoC

## Development workflow

1. Issue を作成または既存 Issue に参加する
2. 変更範囲、意図、リスク、代替案を確認する
3. ブランチを作成する
4. テスト、lint、型チェック、セキュリティ確認を実施する
5. Pull Request を作成する
6. レビューコメントに対応し、必要に応じて設計判断を記録する

推奨ブランチ名:

```text
feature/<short-description>
fix/<short-description>
docs/<short-description>
security/<short-description>
refactor/<short-description>
```

## Commit messages

読みやすい履歴を保つため、可能な範囲で Conventional Commits 風の形式を使ってください。

```text
feat: add appointment status timeline
fix: prevent duplicate patient intake submission
docs: clarify security reporting process
refactor: split billing workflow service
test: add triage summary unit tests
```

## Pull Request checklist

Pull Request では、少なくとも以下を確認してください。

- [ ] 変更の目的と背景を書いた
- [ ] 変更範囲を小さく保った
- [ ] テスト、lint、型チェックを実行した
- [ ] 実患者データ、個人情報、秘密情報が含まれていない
- [ ] 画面変更がある場合、スクリーンショットまたは説明を添えた
- [ ] データベース変更、マイグレーション、互換性への影響を説明した
- [ ] セキュリティ、医療安全、AI 出力、医療広告表現への影響を確認した
- [ ] ロールバック方法または影響範囲を説明した

## Healthcare and AI review

以下に該当する変更は、通常のコードレビューに加えて追加レビューを行ってください。

- 問診、診療前サマリ、トリアージ、医師向け推奨表示に関わる変更
- AI のプロンプト、モデル、評価、ログ保存、学習利用に関わる変更
- 患者情報、医療情報、認証、権限、監査ログに関わる変更
- 医療広告、患者向け表現、LP、通知文面に関わる変更
- 会計、レセプト、診療録、同意管理に関わる変更

## AI-assisted contributions

AI ツールを使ってコード、ドキュメント、テスト、翻訳を作成しても構いません。ただし、以下を守ってください。

- 実患者データ、個人情報、秘密情報を AI ツールに入力しない
- AI が生成したコードのライセンス、依存関係、セキュリティを確認する
- 医療判断、規制、法務、安全性に関わる記述を AI 出力だけで確定しない
- 大きな生成物は Pull Request に「AI tool used」と明記する

## Tests

各リポジトリの README に従ってテストを実行してください。共通の考え方は以下です。

- 患者導線、権限、監査ログ、同意管理、エラー処理を優先的にテストする
- テストデータは合成データを使う
- エッジケース、タイムゾーン、二重送信、リトライ、権限境界を確認する

## Documentation

仕様、設計判断、運用手順、既知の制約は、Issue / Pull Request だけでなくドキュメントにも残してください。医療領域では「なぜそうしたか」が後から追えることが重要です。
