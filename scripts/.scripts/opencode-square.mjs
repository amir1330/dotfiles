// opencode-square.mjs — inject a CSS override into a running Electron app
// through the Chrome DevTools Protocol.
//
// Usage: node opencode-square.mjs <port> <css-file>
//
// Re-injects on every new document (Page.addScriptToEvaluateOnNewDocument), so
// SPA route changes and reloads keep the styles, and polls for new targets
// (the app opens a renderer per window).

import { readFileSync } from "node:fs";

const port = process.argv[2] || "9333";
const cssPath = process.argv[3];
const css = readFileSync(cssPath, "utf8");

const injector = (source) => `(() => {
  const install = () => {
    if (!document.documentElement) return;
    let el = document.getElementById("__oc_square");
    if (!el) { el = document.createElement("style"); el.id = "__oc_square"; }
    el.textContent = ${JSON.stringify(source)};
    document.documentElement.appendChild(el);
  };
  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", install, { once: true });
  } else {
    install();
  }
  new MutationObserver(install).observe(document.documentElement, { childList: true });
})();`;

const seen = new Set();

async function targets() {
  try {
    const res = await fetch(`http://127.0.0.1:${port}/json/list`);
    return await res.json();
  } catch {
    return [];
  }
}

function attach(url) {
  return new Promise((resolve) => {
    let ws;
    try {
      ws = new WebSocket(url);
    } catch {
      return resolve();
    }
    let id = 0;
    const send = (method, params = {}) =>
      ws.readyState === 1 && ws.send(JSON.stringify({ id: ++id, method, params }));
    ws.onopen = () => {
      send("Page.enable");
      send("Page.addScriptToEvaluateOnNewDocument", { source: injector(css) });
      send("Runtime.evaluate", { expression: injector(css) });
      resolve();
    };
    ws.onerror = () => resolve();
  });
}

async function tick() {
  const list = await targets();
  for (const t of list) {
    if (t.type !== "page" || !t.webSocketDebuggerUrl) continue;
    if (seen.has(t.webSocketDebuggerUrl)) continue;
    seen.add(t.webSocketDebuggerUrl);
    await attach(t.webSocketDebuggerUrl);
  }
}

// keep the set from growing forever if the window is recreated
setInterval(async () => {
  const list = await targets();
  const live = new Set(list.map((t) => t.webSocketDebuggerUrl).filter(Boolean));
  for (const u of seen) if (!live.has(u)) seen.delete(u);
}, 30_000);

await tick();
setInterval(tick, 3000);
