import { createClient } from '@supabase/supabase-js'
const url = import.meta.env.VITE_SUPABASE_URL?.trim() || ''
const key = import.meta.env.VITE_SUPABASE_ANON_KEY?.trim() || import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY?.trim() || ''
const valid = /^https:\/\/.+/.test(url) && key.length > 20 && !url.includes('YOUR_') && !key.includes('YOUR_')
export const supabaseConfigured = valid
export const supabase = valid ? createClient(url,key,{auth:{persistSession:true,autoRefreshToken:true,detectSessionInUrl:true}}) : null
