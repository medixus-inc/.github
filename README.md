# Medixus .github

このリポジトリは、株式会社Medixus の GitHub Organization 全体で利用するデフォルトファイルを管理するためのリポジトリです。

Medixus は、医療アクセスをより速く、迷いなく、安全につなぐためのソフトウェアと運営標準をつくります。この `.github` リポジトリでは、各プロダクトリポジトリに共通する貢献ルール、セキュリティポリシー、Issue / Pull Request テンプレート、Organization Profile、Workflow Template を管理します。

> 注意: `.github` リポジトリは Organization 全体のデフォルトとして使われるため、公開前提の情報だけを置きます。事業計画、患者情報、医療機関との契約情報、未公開の資本政策、個人情報、セキュリティ上の詳細は置かないでください。

## 目的

- Organization の見え方を整え、採用・協業・OSS 利用者に Medixus の方向性を伝える
- 各リポジトリで最低限守るべき開発・セキュリティ・医療情報保護の基準をそろえる
- Issue / Pull Request の品質を上げ、設計・安全性・レビューの抜け漏れを減らす
- 新規リポジトリ作成時に使える CI テンプレートを提供する

## 含まれるファイル

```text
.
├── README.md
├── CODE_OF_CONDUCT.md
├── CODEOWNERS
├── CONTRIBUTING.md
├── GOVERNANCE.md
├── SECURITY.md
├── SUPPORT.md
├── .gitignore
├── profile/
│   └── README.md
├── .github/
│   ├── PULL_REQUEST_TEMPLATE.md
│   ├── FUNDING.yml
│   ├── dependabot.yml
│   └── ISSUE_TEMPLATE/
│       ├── bug_report.yml
│       ├── documentation.yml
│       ├── feature_request.yml
│       ├── safety_compliance.yml
│       └── config.yml
├── workflow-templates/
│   ├── medixus-node-typescript-ci.yml
│   ├── medixus-node-typescript-ci.properties.json
│   ├── medixus-python-ci.yml
│   └── medixus-python-ci.properties.json
├── scripts/
│   └── setup-labels.sh
└── docs/
    ├── BRAND_AND_PUBLIC_COMMUNICATION.md
    ├── MEDICAL_DATA_AND_AI_POLICY.md
    ├── NEW_REPOSITORY_CHECKLIST.md
    ├── RELEASE_GATES.md
    ├── REPOSITORY_CLASSIFICATION.md
    ├── REPOSITORY_LABELS.md
    └── adr/
        ├── README.md
        └── 0000-template.md
```

## 初回セットアップ

1. GitHub Organization `medixus-inc` に `.github` という名前の **public** リポジトリを作成する
2. このフォルダ内のファイルをリポジトリルートへ配置する
3. `CODEOWNERS` は現在の Organization チーム構成に合わせて、以下の3チームだけを参照する
   - `@medixus-inc/admin`
   - `@medixus-inc/engineers`
   - `@medixus-inc/infra`
   - 将来的に専任チームを作る場合は、`security` / `medical-safety` / `compliance` などへ owner を分割する
4. 共通ラベルを作成する: `bash scripts/setup-labels.sh medixus-inc/.github`(詳細は `docs/REPOSITORY_LABELS.md`)
5. Organization 設定で、少なくとも次を有効化する
   - 2FA 必須化
   - Secret scanning / push protection
   - Dependabot alerts
   - Private vulnerability reporting
   - Branch protection rules
6. `info@medixus.co.jp` および(任意で)`security@medixus.co.jp` のメール窓口が稼働していることを確認する
7. 各プロダクトリポジトリでは、必要に応じてこのデフォルトを上書きする。新規リポ作成時は `docs/NEW_REPOSITORY_CHECKLIST.md` を参照

## 運用原則

### 1. Safety by Design

医療安全、個人情報保護、セキュリティ、規制適合を後付けにしない。Issue、設計、実装、レビュー、リリースの各段階で確認する。

### 2. Doctor First

AI は医師を置き換えるものではなく、医師が診療・判断・説明に集中するための支援として扱う。

### 3. Patient Flow

予約、問診、診療、検査、会計、薬局連携、再診までの患者導線を一気通貫で設計する。

### 4. Standardization

属人的な運用ではなく、再現可能なプロダクト・オペレーション・レビュー標準をつくる。

### 5. Integrity

短期的に見栄えがよくても、医療の信用や患者安全を毀損する実装・表現・データ利用は避ける。

## このリポジトリに置かないもの

- 実患者データ、問診データ、検査結果、診療録、処方情報
- 医師、患者、従業員、候補者の個人情報
- API キー、秘密鍵、トークン、認証情報
- 未公開の資本政策、契約条件、交渉中の提携情報
- 脆弱性の再現手順や攻撃コード
- 公開前の医療広告・法務判断の詳細

## 更新ルール

- Organization 全体に影響する変更は Pull Request で行う
- セキュリティ、医療情報、AI 出力、医療広告表現に関わる変更は、通常のコードレビューとは別に該当領域のレビューを入れる
- 公開リポジトリであることを前提に、機密性のある事業情報を含めない
