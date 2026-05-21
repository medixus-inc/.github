# Repository Classification

Medixus Organization のリポジトリ分類です。リポジトリ作成時、公開範囲、権限、データ保持、レビュー体制を判断するために使います。

## Class 0: Public / non-sensitive

公開してよいコード、ドキュメント、テンプレート。

Examples:

- OSS utility
- Public documentation
- Public profile and community health files
- Sample projects using synthetic data only

Controls:

- Public repository allowed
- No patient data or confidential business information
- Standard PR review
- Security policy required

## Class 1: Private / non-sensitive

社内開発用だが、医療情報や機密契約情報を含まないもの。

Examples:

- Internal tooling
- Prototype without sensitive data
- Design docs without confidential details

Controls:

- Private repository
- Least privilege access
- Branch protection
- Dependabot / secret scanning

## Class 2: Restricted / confidential business information

未公開の事業計画、提携、法務、資本政策、採用、価格、内部運用などを含む可能性があるもの。

Examples:

- Business operations tooling
- Internal strategy documents
- Contract-adjacent workflows
- Partner integration planning

Controls:

- Private repository
- Team-based access approval
- No external collaborators without approval
- Stronger review for public release or screenshots
- No AI tool input without classification review

## Class 3: Highly restricted / medical or regulated data adjacent

患者情報、医療情報、診療録、問診、検査、処方、同意、監査ログ、本番運用に近い情報を扱う、または扱う可能性があるもの。

Examples:

- Patient intake systems
- Clinical workflow systems
- Medical data pipelines
- Audit log systems
- AI summarization of clinical content
- Billing / claims / consent workflows

Controls:

- Private repository
- Minimal access, named approvers, periodic access review
- Security + privacy + medical safety review required
- Synthetic data only in repository
- Production secrets prohibited
- Data retention and logging policy required
- Threat model required before production use
- Release gate required

## Classification changes

分類を下げる場合、たとえば Class 2 から Class 0 へ公開する場合は、以下を確認してください。

- Git history に機密情報がない
- Issue / Pull Request / Discussion に機密情報がない
- README、docs、screenshots に機密情報がない
- Secrets scanning を実行した
- 関係者レビューを受けた
