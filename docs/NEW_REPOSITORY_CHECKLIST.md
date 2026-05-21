# New Repository Checklist

Medixus Organization で新しいリポジトリを作成するときのチェックリストです。

## 1. Repository basics

- [ ] リポジトリ名は短く、目的が分かる
- [ ] Public / Private の判断を行った
- [ ] Description を設定した
- [ ] Topics を設定した
- [ ] README.md を追加した
- [ ] ライセンスの要否を判断した。Org デフォルトではライセンスは配布されないため、必要な場合は各リポジトリに追加する

## 2. Classification

`docs/REPOSITORY_CLASSIFICATION.md` に従って分類してください。

- [ ] Class 0: Public / non-sensitive
- [ ] Class 1: Private / non-sensitive
- [ ] Class 2: Restricted / confidential business information
- [ ] Class 3: Highly restricted / medical or regulated data adjacent

Class 2 以上は、公開設定、権限、ログ、データ保持、外部連携を慎重に確認してください。

## 3. Access control

- [ ] Admin 権限を最小限にした
- [ ] CODEOWNERS を設定した、または設定不要の理由を README に書いた
- [ ] Branch protection を有効化した
- [ ] Pull Request review を必須化した
- [ ] Status checks を必須化した
- [ ] Force push を禁止した
- [ ] Secret scanning / push protection を有効化した
- [ ] 共通ラベルを作成した(`docs/REPOSITORY_LABELS.md` 参照、または `scripts/setup-labels.sh <org/repo>` を実行)

## 4. Security and privacy

- [ ] `SECURITY.md` を確認した
- [ ] Private vulnerability reporting を有効化した
- [ ] Dependabot alerts を有効化した
- [ ] Dependabot security updates を検討した
- [ ] Secrets を GitHub Secrets / external secret manager で管理する設計にした
- [ ] 実患者データ、医療情報、個人情報を置かない方針を README に明記した

## 5. CI/CD

- [ ] Organization workflow template を選択した
- [ ] Test / lint / type check を PR で実行する
- [ ] デプロイ権限を最小化した
- [ ] 本番環境へのリリースには environment protection を設定した

## 6. Healthcare / AI review

該当する場合は追加確認してください。

- [ ] 問診、診療前サマリ、AI 出力、医師向け支援表示がある
- [ ] 患者向け文言、医療広告表現、通知がある
- [ ] 同意管理、診療録、レセプト、会計、薬局連携がある
- [ ] 医療情報や個人情報の保存、閲覧、外部連携がある
- [ ] 医療安全、法務、プライバシー、セキュリティのレビュー担当者を決めた

## 7. README minimum contents

README には最低限以下を書いてください。

- What this repository is
- What it is not
- Setup
- Development commands
- Test commands
- Security and privacy notes
- Release / deployment notes, if applicable
- Maintainers

## 8. Documentation

- [ ] 重要な設計・運用判断は ADR に記録する(`.github` リポの [`docs/adr/`](./adr/) または該当リポの `docs/adr/`)
- [ ] 公開リポジトリの場合、`docs/BRAND_AND_PUBLIC_COMMUNICATION.md` の表現ガイドに沿っているか確認した
- [ ] AI / 医療表現を含む場合、`docs/MEDICAL_DATA_AND_AI_POLICY.md` のレビュートリガーに該当しないか確認した
