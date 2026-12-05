-- publicスキーマの使用権限
GRANT USAGE ON SCHEMA public TO authenticated;

-- notesテーブルの操作権限
GRANT SELECT, INSERT, UPDATE, DELETE
ON TABLE public.notes
TO authenticated;

--確認
SELECT
    has_table_privilege('authenticated', 'public.notes', 'SELECT') AS notes_select,
    has_table_privilege('authenticated', 'public.notes', 'INSERT') AS notes_insert,
    has_table_privilege('authenticated', 'public.notes', 'UPDATE') AS notes_update,
    has_table_privilege('authenticated', 'public.notes', 'DELETE') AS notes_delete;
