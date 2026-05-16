
import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
import WindiCSS from 'vite-plugin-windicss'

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [
    vue(),
    WindiCSS(),
  ],
  server: {
    port: 3225, // Based on project dir 525 -> 3225, but rule says 3207 for 207?
    // Project folder is 525, so I'll use 3525 for frontend and 8525 for backend.
    proxy: {
      '/api': {
        target: 'http://backend:8525',
        changeOrigin: true,
      }
    }
  }
})
