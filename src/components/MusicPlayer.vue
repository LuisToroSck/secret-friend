<script setup>
import { ref, onMounted } from 'vue'

// Cargar todas las pistas en /src/assets/music usando Vite
const modules = import.meta.glob('/src/assets/music/*', { eager: true })
const tracks = Object.values(modules).map((m) => {
  const url = m.default || m
  const parts = String(url).split('/')
  const filename = decodeURIComponent(parts[parts.length - 1])
  const title = filename.replace(/\.[^/.]+$/, '')
  return { url, title }
})

const current = ref(tracks.length ? Math.floor(Math.random() * tracks.length) : 0)
const audio = ref(null)
const isPlaying = ref(false)
const autoplayBlocked = ref(false)

function setSrc() {
  if (!audio.value || !tracks.length) return
  audio.value.src = tracks[current.value].url
}

function play() {
  if (!audio.value) return
  const p = audio.value.play()
  if (p && p.then) {
    p.then(() => {
      isPlaying.value = true
      autoplayBlocked.value = false
    }).catch(() => {
      // autoplay blocked by browser
      isPlaying.value = false
      autoplayBlocked.value = true
    })
  } else {
    isPlaying.value = true
  }
}
function pause() {
  if (!audio.value) return
  audio.value.pause()
  isPlaying.value = false
}
function toggle() {
  isPlaying.value ? pause() : play()
}
function nextRandom() {
  if (!tracks.length) return
  let idx = current.value
  if (tracks.length === 1) return
  while (idx === current.value) idx = Math.floor(Math.random() * tracks.length)
  current.value = idx
  setSrc()
  // autoplay when switching
  play()
}

onMounted(() => {
  if (!audio.value) return
  setSrc()
  audio.value.volume = 0.8
  audio.value.onended = nextRandom
  // Try autoplay once on mount. Browsers may block autoplay with sound.
  const p = audio.value.play()
  if (p && p.then) {
    p.then(() => { isPlaying.value = true }).catch(() => { autoplayBlocked.value = true })
  }
})
</script>

<template>
  <div class="music-player">
    <audio ref="audio" preload="metadata"></audio>

    <div class="mp-info">
      <div class="mp-title">🎵 {{ tracks[current].title || 'Sin pista' }}</div>
      <div class="mp-sub">Reproductor ambiente — usa "Siguiente" para canción aleatoria</div>
    </div>

    <div class="mp-controls-row">
      <button class="mp-btn" @click="toggle">{{ isPlaying ? 'Pausa' : 'Reproducir' }}</button>
      <button class="mp-btn primary" @click="nextRandom">Siguiente</button>
    </div>

    <div v-if="autoplayBlocked" class="autoplay-block">
      El navegador bloqueó la reproducción automática con sonido. Haz clic en "Reproducir" para activar el audio.
    </div>
  </div>
</template>

<style scoped>
.music-player {
  margin: 1rem auto 0;
  max-width: 880px;
  background: linear-gradient(180deg, rgba(255,255,255,0.03), rgba(255,255,255,0.01));
  border: 1px solid rgba(255,255,255,0.04);
  padding: 0.6rem 0.9rem;
  border-radius: 12px;
  box-shadow: 0 8px 20px rgba(0,0,0,0.28);
}
.mp-info { text-align:center; margin-bottom:0.6rem }
.mp-title { font-weight:700; font-size:1.05rem }
.mp-sub { font-size:0.9rem; color: rgba(255,255,255,0.78); margin-top:0.2rem }
.mp-controls-row { display:flex; gap:0.6rem; justify-content:center }
.mp-btn { padding:0.45rem 0.9rem; border-radius:8px; border:1px solid transparent; background:#1a1a1a; color:inherit; cursor:pointer }
.mp-btn.primary { background: linear-gradient(90deg,#7b3  , #4fdbb0); color:#042; font-weight:700 }
.mp-btn:active{ transform: translateY(1px) }
.autoplay-block { margin-top:0.6rem; font-size:0.85rem; color: rgba(255,255,255,0.7); text-align:center }

@media (prefers-color-scheme: light) {
  .music-player { background: #fff; border: 1px solid rgba(0,0,0,0.06); box-shadow: 0 6px 16px rgba(0,0,0,0.06) }
  .mp-sub { color: #4b5862 }
}
</style>
