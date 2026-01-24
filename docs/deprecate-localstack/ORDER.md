# LocalStack 廃止と SAM 移行の指針

## 目的

- ローカル開発基盤を LocalStack 依存から外し、AWS SAM を中心に据える。
- 既存のローカル資源 (S3/DynamoDB/SQS) を SAM のテンプレート (CloudFormation) に集約し、環境差分を最小化する。

## 現状整理 (リポジトリ内)

- LocalStack 起動: `docker/compose.yml` + `scripts/bootstrap-local.sh`
- 起動時に作られる資源
  - S3: `arbindex-raw`, `arbindex-normalized`
  - DynamoDB: `arbindex-items` (pk, sk)
  - SQS: `arbindex-ingest`

## 方針 (LocalStack 廃止 / SAM へ移行)

1. SAM をインフラ定義の正とする
   - `template.yaml` (または `template.yml`) を追加し、S3/DynamoDB/SQS を定義する。
   - これ以降、LocalStack 用 init スクリプトは更新しない。

2. ローカル開発は SAM + AWS dev 環境へ寄せる
   - SAM は Lambda/API のローカル実行に強いが、S3/DynamoDB/SQS の完全なローカル代替は提供しない。
   - そのため、基本運用は dev 用 AWS アカウント (または専用スタック) へ `sam deploy`/`sam sync` で合わせる。

3. LocalStack の停止と削除
   - `docker/compose.yml` / `docker/localstack/` / `scripts/bootstrap-local.sh` は段階的に廃止する。
   - README/Makefile の LocalStack 依存も順次削除する。

## 具体的な移行手順 (案)

1. `template.yaml` を作成し、以下を定義
   - S3: `arbindex-raw`, `arbindex-normalized`
   - DynamoDB: `arbindex-items` (pk/sk, PAY_PER_REQUEST)
   - SQS: `arbindex-ingest`
2. `samconfig.toml` を追加し、dev 用のスタック名・リージョン・S3 バケットを固定化
3. 開発用コマンドを置き換え
   - 旧: `make bootstrap-local` (LocalStack)
   - 新: `sam build` → `sam deploy` または `sam sync --watch`
4. README の内容を調整
5. LocalStack 関連のファイルを削除

## 運用ガイドライン

- AWS_PROFILE/AWS_REGION を .env.local に集約し、`sam` コマンドで読み込む。
- `sam deploy --guided` は初回のみ。2回目以降は `sam deploy` でよい。
- 開発中は `sam sync --watch` を推奨 (差分自動反映)。

## 完了条件

- LocalStack を使うコマンドが README/Makefile から消えている
- `template.yaml` から全てのローカル資源が再現できる
- `sam deploy` で dev 環境が再構築できる
