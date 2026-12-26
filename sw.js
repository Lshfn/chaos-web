// Keeps CHAOS available offline and makes repeat visits instant.
// Change VERSION whenever any file listed below changes.
const VERSION = "chaos-4";
const FILES = [
  "./", "chaos.jsdos?v=2", "js-dos/js-dos.js", "js-dos/js-dos.css",
  "js-dos/emulators/emulators.js", "js-dos/emulators/wdosbox.js",
  "js-dos/emulators/wdosbox.wasm", "js-dos/emulators/wlibzip.js",
  "js-dos/emulators/wlibzip.wasm"
];
self.addEventListener("install", e => {
  e.waitUntil(caches.open(VERSION).then(c => 
    // "no-cache" rechecks with the server, so an outdated copy is never saved.
    c.addAll(FILES.map(f => new Request(f, { cache: "no-cache" })))).then(() => self.skipWaiting()));
});
self.addEventListener("activate", e => {
  e.waitUntil(caches.keys()
    .then(keys => Promise.all(keys.filter(k => k.startsWith("chaos-") && k !== VERSION).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});
self.addEventListener("fetch", e => {
  if (e.request.method !== "GET" || new URL(e.request.url).origin !== location.origin) return;
  const cached = () => caches.open(VERSION).then(c => c.match(e.request));
  e.respondWith(e.request.mode === "navigate"
    ? fetch(e.request.url, { cache: "no-cache" }).catch(cached)
    : cached().then(hit => hit || fetch(e.request)));
});
