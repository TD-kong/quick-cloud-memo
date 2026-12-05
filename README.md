# quick-cloud-memo

React + TypeScript + Vite + Tailwind CSS + Supabase の個人用オンラインメモ帳です。GitHub Pages向けのGitHub Actionsワークフローを同梱しています。

## セットアップ

1. Supabaseでプロジェクトを作成します。
2. SupabaseのSQL Editorで `supabase/schema.sql` を実行します。
3. Supabase Dashboard → Database → Publications で `notes` を `supabase_realtime` に追加します。
4. Authentication → URL Configuration の Site URL / Redirect URLs に GitHub Pages のURL（例 `https://ユーザー名.github.io/リポジトリ名/`）を登録します。
5. GitHubリポジトリの Settings → Secrets and variables → Actions → New repository secret で次を登録します。
   - `VITE_SUPABASE_URL`: Supabase Project URL
   - `VITE_SUPABASE_ANON_KEY`: Supabase anon / publishable key（`VITE_SUPABASE_PUBLISHABLE_KEY` でも可）
6. `main` ブランチへ push すると `.github/workflows/deploy.yml` がビルド・デプロイします。
7. GitHubリポジトリの Settings → Pages → Build and deployment の Source を **GitHub Actions** にします。

## ローカル実行

```bash
npm install
cp .env.example .env.local
# .env.local にSupabase URLと公開キーを設定
npm run dev
```

## ビルド

```bash
npm ci
npm run build
```

出力先は `dist/` です。Viteの `base: './'` によりサブパス配信に対応します。

## セキュリティ

- ブラウザに設定するのは Supabase URL と anon / publishable key のみです。
- **service_role キーをフロントエンドやGitHub Secretsに登録しないでください。**
- データ保護は `supabase/schema.sql` のRLSポリシーでユーザー単位に制限します。

## 実装メモ

現在の実装には、メール/パスワード認証、メモCRUDと論理削除、1.2秒デバウンス保存、ピン留め、検索・タグ・ソート、カード/リスト切替、Markdown/GFMプレビュー、Realtime購読、JSON出力とマージ取込、テーマ切替、ヘルプ、モバイル/PCレイアウトを含みます。Supabaseのメール確認設定によっては、新規登録後に確認メールが送信されます。
