// vite.config.js
import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'

export default defineConfig({
  // sustituye 'nombre-del-repo' por el repo real
  base: '/secret-friend/',
  plugins: [vue()]
})
