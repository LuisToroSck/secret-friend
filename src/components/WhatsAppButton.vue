<script setup>
const phone = '943516265' // Reemplaza por tu número en formato internacional sin '+' ni espacios (ej: 521234567890)
const defaultMessage = 'Agregame este regalo por favor'
const message = encodeURIComponent(defaultMessage)
const url = `https://wa.me/${phone}?text=${message}`

function openChat() {
  window.open(url, '_blank')
}
</script>

<template>
  <button class="wa-btn" @click="openChat" aria-label="Contactar por WhatsApp">
    <svg width="22" height="22" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg" aria-hidden>
      <path d="M20.52 3.48A11.88 11.88 0 0 0 12 0C5.373 0 .04 5.33.04 12c0 2.117.555 4.187 1.608 6.03L0 24l6.17-1.59A11.94 11.94 0 0 0 12 24c6.627 0 11.96-5.373 11.96-12 0-1.972-.48-3.83-1.44-5.44z" fill="#25D366"/>
      <path d="M17.54 14.17c-.29-.15-1.72-.85-1.99-.95-.27-.1-.46-.15-.66.15s-.76.95-.93 1.15c-.17.2-.34.23-.63.08-.29-.15-1.22-.45-2.33-1.44-.86-.76-1.44-1.7-1.61-1.99-.17-.29-.02-.45.13-.6.14-.14.29-.34.44-.51.15-.17.2-.29.29-.48.1-.19 0-.36-.05-.5-.05-.15-.66-1.59-.91-2.18-.24-.57-.49-.49-.66-.5l-.56-.01c-.19 0-.5.07-.76.36-.27.29-1.03 1.01-1.03 2.47 0 1.45 1.05 2.86 1.2 3.06.15.2 2.08 3.28 5.04 4.6 2.96 1.31 2.96.87 3.49.82.53-.05 1.72-.69 1.97-1.36.24-.66.24-1.22.17-1.34-.07-.12-.27-.19-.57-.34z" fill="white"/>
    </svg>
    <span class="label">WhatsApp</span>
  </button>
</template>

<style scoped>
.wa-btn {
  position: fixed;
  right: 18px;
  bottom: 18px;
  z-index: 90;
  width: 56px;
  height: 56px;
  border-radius: 999px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  background: linear-gradient(180deg,#25D366,#128C7E);
  color: white;
  border: none;
  box-shadow: 0 8px 22px rgba(0,0,0,0.35);
  cursor: pointer;
  transition: transform 150ms ease, box-shadow 150ms ease;
  pointer-events: auto;
}
.wa-btn:hover { transform: translateY(-4px); box-shadow: 0 14px 36px rgba(0,0,0,0.45) }
.wa-btn svg { display:block }
.label { display: none }

/* show label on wider screens */
@media (min-width: 540px) {
  .wa-btn { width: auto; padding: 0.5rem 0.9rem; border-radius: 999px; }
  .label { display: inline-block; font-weight:700; margin-left:6px }
}

@media (prefers-color-scheme: light) {
  .wa-btn { box-shadow: 0 8px 20px rgba(0,0,0,0.12) }
}
</style>
