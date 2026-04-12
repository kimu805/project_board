---
description: プロジェクトのヘルプページを作成する
---

# 対象プロジェクト
現在のルート直下のプロジェクト

# 事前準備

## サーバー確認
`http://localhost:3000` が応答するか確認してください。起動していない場合は以下で起動してください。

```bash
bin/rails server -d
```

## このアプリの固定情報（各エージェント起動時に必ず渡すこと）
- **URL**: `http://localhost:3000`
- **ログイン**: `dev@example.com` / `password`
- **スクリーンショット保存先**: `docs/manual/images/`
- **マニュアル保存先**: `docs/manual/manual.md`

# ヘルプページ作成手順

## Step1 操作カタログの作成

**catalogエージェント**を起動してください。

プロンプトには以下を明示してください：
- 読み込むファイル: `config/routes.rb`、`app/controllers/projects_controller.rb`、`app/controllers/sessions_controller.rb`、`app/controllers/users_controller.rb`、`app/models/project.rb`、`app/views/projects/` 以下全ビュー、`docs/design.md`
- 出力はMarkdown形式で `docs/manual/catalog.md` に保存すること
- 確認なしで即座に実行すること

## Step2 ユーザーマニュアルの作成

**manualエージェント**を起動してください。

プロンプトには以下を明示してください：
- カタログファイル: `docs/manual/catalog.md`（Step1で生成済み。必ずこのファイルを読み込んでからマニュアルを作成すること）
- 保存先: `docs/manual/manual.md`（`docs/manual/` ディレクトリに保存）
- 画像プレースホルダーの形式: `![画面名](images/画面名.png)`（後でキャプチャに差し替える）
- 確認なしで即座に実行すること

## Step3 画面キャプチャの取得

**playwright-screen-captureエージェント**を起動してください。

プロンプトには以下を明示してください：
- URL: `http://localhost:3000`（既に起動済み）
- ログイン: `dev@example.com` / `password`
- 保存先: `docs/manual/images/`
- Step2で生成した `docs/manual/manual.md` に含まれる `images/xxx.png` の参照を全て読み取り、対応するスクリーンショットを取得する
- **ユーザーから事前承認済み。確認なしで即座に実行すること**

## Step4 ユーザーマニュアルと画面キャプチャの融合

Step3で取得できた画像ファイルの一覧を確認し、マニュアル内のプレースホルダーと照合してください。
- 取得できた画像 → そのまま維持
- 取得できなかった画像（`overview_flow.png` など自動取得不可のもの）→ 該当行を削除

## Step5 体裁チェック

以下の観点でユーザーマニュアル全体を整えてください。
- 「目的」と「トラブルシューティング」が記載されているか。
- 適切な箇所に適切な画面キャプチャが差し込まれているか。
- ユーザーマニュアルの記載と画面キャプチャの内容が一致しているか（ボタン名・項目名・手順の整合性）。
- 誰が読んでも同じように理解できるか。
- 文章に統一感があるか。

# 作成場所

`docs/manual/` ディレクトリに作成
