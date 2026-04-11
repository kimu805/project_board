---
description: アプリの変更差分を検知してヘルプページを部分更新する
---

# ヘルプページ更新手順

## 前提

既存のヘルプページが `docs/manual/manual.md`、画像が `docs/manual/images/` に存在することを前提とします。
存在しない場合は `/create_help` を先に実行してください。

## Step1 変更箇所の特定

以下のコマンドで、前回のマニュアル更新以降に変更されたファイルを特定してください。

```bash
# manual.md の最終更新コミット以降の変更ファイルを確認
git log --oneline docs/manual/manual.md | head -1
# 上記で得たコミットハッシュを使って変更ファイルを取得
git diff <上記ハッシュ>..HEAD --name-only
```

取得したファイルリストを以下のマッピング表と照合し、**更新が必要なセクションと画像**を特定してください。

| 変更ファイルのパターン | 更新対象セクション | 再取得する画像 |
|---|---|---|
| `app/views/sessions/*` `app/views/users/*` | 3. 認証機能 | `login.png` `signup.png` |
| `app/views/layouts/application*` | 4. ヘッダーナビゲーション | `header.png` |
| `app/views/projects/index*` `app/javascript/controllers/client_toggle*` | 5. 案件一覧, 6. 検索・絞り込み, 7. 企業名表示切替 | `projects_index.png` `search_form.png` `client_toggle.png` |
| `app/views/projects/show*` | 8. 案件詳細表示 | `project_show.png` |
| `app/views/projects/new*` `app/views/projects/_form*` | 9. 案件の登録 | `project_new.png` |
| `app/views/projects/edit*` `app/views/projects/_form*` | 10. 案件の編集 | `project_edit.png` |
| `app/javascript/controllers/memo*` | 12. メモのインライン編集 | `memo_edit.png` |
| `app/views/projects/timeline*` | 13. 参画期間タイムライン | `timeline.png` |
| `config/routes.rb` | 2. 画面遷移の全体像（本文のASCII図のみ、画像なし） | なし |
| `app/models/project.rb`（enumやバリデーション変更） | 関連する登録・編集セクションの入力仕様 | 必要に応じて |

変更がUIに影響しないもの（テスト、マイグレーションのみ等）であれば、更新は不要です。その場合はその旨をユーザーに伝えて終了してください。

## Step2 画面キャプチャの再取得

Step1 で「再取得する画像」が1枚以上ある場合、**playwright-screen-capture** エージェントを起動してください。

エージェントへの指示には以下を含めてください。
- 取得対象の画像ファイル名（Step1 で特定したものだけ）
- アプリURL: `http://localhost:3000`
- ログイン情報: `dev@example.com` / `password`（開発環境の場合）
- 保存先: `docs/manual/images/`
- 既存ファイルは上書きしてよい

## Step3 マニュアル本文の更新

Step1 で特定した「更新対象セクション」について、以下を行ってください。

1. `docs/manual/manual.md` を読み込む
2. 変更されたファイルの内容（ビュー・コントローラー・モデル等）を読み込んで、実際の変更内容を把握する
3. 該当セクションの**操作手順・表示項目・エラー内容**を現在のコードに合わせて修正する
4. 新たに追加された機能がある場合は、適切な位置に新セクションを追加する
5. 削除された機能がある場合は、該当セクションを削除する
6. 画像参照パスは既存の形式（`images/ファイル名.png`）を維持する

## Step4 体裁チェック

更新した箇所について、以下を確認してください。

- ユーザーマニュアルの記載と画面キャプチャの内容が一致しているか（ボタン名・項目名・手順の整合性）
- 文体・表記が他のセクションと統一されているか
- 手順の番号・表の形式が崩れていないか

## 作業完了時の報告

以下をユーザーに報告してください。

1. 変更検知されたファイル一覧
2. 更新したセクション
3. 再取得した画像ファイル名
4. 特記事項（新機能追加・機能削除など）
