-- ① RLSの有効状態を確認
SELECT
    tablename,
    rowsecurity
FROM pg_tables
WHERE schemaname = 'public'
  AND tablename = 'notes';

-- ② RLSポリシーの設定内容を確認
SELECT
    tablename,
    policyname,
    cmd,
    roles,
    qual,
    with_check
FROM pg_policies
WHERE schemaname = 'public'
  AND tablename = 'notes'
ORDER BY tablename, policyname;

-- ③ authenticatedユーザーのテーブル権限を確認
SELECT
    has_table_privilege('authenticated', 'public.notes', 'SELECT') AS notes_select,
    has_table_privilege('authenticated', 'public.notes', 'INSERT') AS notes_insert;
