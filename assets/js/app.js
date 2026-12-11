/* PAPERIE LIBRARY — jam dan tanggal realtime WIB */
(() => {
  const dateElement = document.getElementById('live-date');
  const clockElement = document.getElementById('live-clock');

  if (!dateElement || !clockElement) return;

  const dateFormatter = new Intl.DateTimeFormat('id-ID', {
    timeZone: 'Asia/Jakarta',
    weekday: 'long',
    day: '2-digit',
    month: 'long',
    year: 'numeric'
  });

  const timeFormatter = new Intl.DateTimeFormat('id-ID', {
    timeZone: 'Asia/Jakarta',
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit',
    hourCycle: 'h23'
  });

  const updateDateTime = () => {
    const now = new Date();
    dateElement.textContent = dateFormatter.format(now);
    clockElement.textContent = timeFormatter.format(now) + ' WIB';
  };

  // Jalankan langsung saat script dimuat, lalu sinkronkan setiap detik.
  updateDateTime();
  window.setInterval(updateDateTime, 1000);

  // Perbarui segera ketika pengguna kembali ke tab.
  document.addEventListener('visibilitychange', () => {
    if (!document.hidden) updateDateTime();
  });
})();
