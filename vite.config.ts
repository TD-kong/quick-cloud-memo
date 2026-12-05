import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'
export default defineConfig({
    plugins: [react()],
    base: '/quick-cloud-memo/',
    build: {
        outDir: 'dist',
        emptyOutDir: true
    }
});