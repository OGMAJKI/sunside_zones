const card = document.getElementById('zone-card');
const statusEl = document.getElementById('zone-status');
const timeEl = document.getElementById('zone-time');
const nameEl = document.getElementById('zone-name');
const streetRow = document.getElementById('street-row');
const streetEl = document.getElementById('street-name');

let hideTimer = null;

window.addEventListener('message', (event) => {
    const data = event.data;
    if (!data || data.action !== 'showZone') return;

    const duration = Number(data.duration) || 4500;

    statusEl.textContent = data.status || '';
    nameEl.textContent = data.zone || '';

    timeEl.textContent = data.time || '';
    timeEl.style.display = data.time ? 'inline' : 'none';

    const hasStreet = Boolean(data.street);
    streetEl.textContent = data.street || '';
    streetRow.style.display = hasStreet ? 'flex' : 'none';

    card.style.setProperty('--accent', data.accent || '#FF4D94');
    card.style.setProperty('--accent-2', data.accent2 || '#FFB84D');
    card.style.setProperty('--glow', data.glow || 'rgba(255, 77, 148, 0.35)');

    card.classList.remove('top-left', 'top-center', 'top-right', 'visible');
    card.classList.add(data.position || 'top-center');

    void card.offsetWidth;
    card.classList.add('visible');

    if (hideTimer) clearTimeout(hideTimer);
    hideTimer = setTimeout(() => {
        card.classList.remove('visible');
    }, duration);
});
