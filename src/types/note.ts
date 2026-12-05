export type Note = { id:string; user_id:string; title:string; content:string; tags:string[]; is_pinned:boolean; created_at:string; updated_at:string; deleted_at:string|null }
export type SortOption = 'updated'|'created'|'title'
export type ViewMode = 'card'|'list'
export type ThemeMode = 'light'|'dark'|'system'
export type ExportBundle = { schemaVersion:1; exportedAt:string; notes:Note[] }
