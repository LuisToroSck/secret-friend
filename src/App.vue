<script setup>
import WishlistGrid from './components/WishlistGrid.vue'
import MusicPlayer from './components/MusicPlayer.vue'
import Decorations from './components/Decorations.vue'
import WhatsAppButton from './components/WhatsAppButton.vue'
</script>

<template>
  <div class="app-wrap">
    <header class="hero">
      <div class="hero-inner">
        <h1>Amigo Secreto Monte Jr. 2025</h1>
        <p class="lead">Aquí están los deseos de los participantes.</p>
        <p class="lead">Si quieres agregar un deseo, contacta al whatsapp.</p>
      </div>
    </header>

    <Decorations />
    <MusicPlayer />

    <main>
      <WishlistGrid />
    </main>

    <WhatsAppButton />

    <footer class="footer">Pronto se anunciará el día de la entrega de los regalos.</footer>
    <footer class="footer">Organiza una entrega bonita — ¡Felices fiestas!</footer>
  </div>
</template>

<style scoped>
.app-wrap { color: inherit }
.hero {
  padding: 2rem 0 1rem;
  display: flex;
  justify-content: center;
}
.hero-inner { max-width: 880px }
.lead { color: rgba(255,255,255,0.8); margin-top: 0.4rem }
.footer { margin-top: 1.5rem; color: rgba(255,255,255,0.5); font-size: 0.95rem }

@media (prefers-color-scheme: light) {
  .lead { color: #354b5b }
}
</style>
