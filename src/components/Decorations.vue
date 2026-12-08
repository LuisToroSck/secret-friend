<script setup>
import { reactive } from 'vue'

const flakes = Array.from({ length: 36 }).map(() => ({
  left: (Math.random() * 100).toFixed(2),
  delay: (Math.random() * -20).toFixed(2),
  duration: (8 + Math.random() * 12).toFixed(2),
  size: (6 + Math.random() * 14).toFixed(2),
  opacity: (0.4 + Math.random() * 0.7).toFixed(2)
}))

const colors = ['#ff6b6b', '#ffd166', '#6bf2c7', '#8ec6ff', '#ffd6f0']
const bulbs = Array.from({ length: 14 }).map((_, i) => ({
  left: Math.round((i / 13) * 100),
  color: colors[i % colors.length],
  delay: (Math.random() * 2).toFixed(2)
}))

const state = reactive({ flakes, bulbs })

function flakeStyle(f) {
  return {
    left: f.left + '%',
    width: f.size + 'px',
    height: f.size + 'px',
    opacity: f.opacity,
    animationDelay: f.delay + 's',
    animationDuration: f.duration + 's'
  }
}
</script>

<template>
  <div class="decorations" aria-hidden>
    <div class="lights">
      <span v-for="(b, i) in state.bulbs" :key="i" class="bulb" :style="{ left: b.left + '%', background: b.color, animationDelay: b.delay + 's' }"></span>
      <svg class="wire" viewBox="0 0 100 10" preserveAspectRatio="none"><path d="M0 6 C20 0 40 12 60 6 C80 0 100 8 120 6" stroke="rgba(255,255,255,0.12)" stroke-width="0.5" fill="none"/></svg>
    </div>

    <div class="snow">
      <span v-for="(f, i) in state.flakes" :key="i" class="flake" :style="flakeStyle(f)"></span>
    </div>

    <div class="tree" title="Árbol navideño" role="img">
      <svg viewBox="0 0 64 96" xmlns="http://www.w3.org/2000/svg" width="80" height="120">
        <g>
          <ellipse cx="32" cy="88" rx="10" ry="6" fill="#7b5e34"/>
          <rect x="28" y="76" width="8" height="12" fill="#4b2f14"/>
          <path d="M32 8 L8 56 L56 56 Z" fill="#0b7a2a"/>
          <path d="M32 24 L12 64 L52 64 Z" fill="#0f8c37"/>
          <circle cx="28" cy="44" r="2.6" fill="#ffd166"/>
          <circle cx="36" cy="36" r="2.2" fill="#ff6b6b"/>
          <circle cx="22" cy="56" r="2.2" fill="#8ec6ff"/>
        </g>
      </svg>
    </div>
  </div>
</template>

<style scoped>
.decorations { position: fixed; inset: 0; pointer-events: none; z-index: 60 }
.lights { position: absolute; top: 8px; left: 0; right: 0; height: 48px; }
.wire { position: absolute; left: 0; right: 0; top: 22px; height: 18px; opacity: 0.8 }
.bulb { position: absolute; top: 6px; width: 12px; height: 18px; border-radius: 8px; box-shadow: 0 6px 10px rgba(0,0,0,0.45); transform-origin: center; animation: bulbGlow 2.4s ease-in-out infinite; border: 1px solid rgba(255,255,255,0.06) }

@keyframes bulbGlow {
  0% { filter: brightness(0.7); transform: translateY(0) }
  50% { filter: brightness(1.45); transform: translateY(-2px) }
  100% { filter: brightness(0.7); transform: translateY(0) }
}

.snow { position: absolute; inset: 0; overflow: hidden; }
.flake { position: absolute; top: -10vh; background: rgba(255,255,255,0.9); border-radius: 999px; filter: drop-shadow(0 6px 10px rgba(0,0,0,0.25)); animation-name: fall; animation-timing-function: linear; animation-iteration-count: infinite }

@keyframes fall {
  0% { transform: translateY(-10vh) rotate(0deg) }
  100% { transform: translateY(110vh) rotate(360deg) }
}

.tree { position: fixed; left: 12px; bottom: 12px; opacity: 0.95; transform: translateZ(0); pointer-events: none }

@media (prefers-color-scheme: light) {
  .bulb { box-shadow: 0 4px 10px rgba(0,0,0,0.12) }
  .wire path { stroke: rgba(0,0,0,0.06) }
}

</style>
