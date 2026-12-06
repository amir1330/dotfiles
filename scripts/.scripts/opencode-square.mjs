// opencode-square.mjs — install the DMS palette + square-corner CSS into the
// running OpenCode desktop app.
//
// The app is an Electron bundle inside a root-owned asar, so nothing on disk
// is patched. Instead the app is started with `--inspect=<port>` and this
// script talks to the main process over the Node inspector protocol. The main
// process then owns a stylesheet watcher: it inserts the CSS into every
// renderer and re-inserts it whenever the file changes, so palette updates are
// applied live without restarting the app. The inspector is closed afterwards.
//
// Usage: node opencode-square.mjs <inspect-port> <css-file>

import { readFileSync } from "node:fs";

const port = process.argv[2] || "9245";
const cssPath = process.argv[3];

if (!cssPath) {
  console.error("usage: opencode-square.mjs <inspect-port> <css-file>");
  process.exit(2);
}

// Validate the file before doing anything.
readFileSync(cssPath, "utf8");

const bootstrap = `(() => {
  const req = process.mainModule.require;
  const fs = req("fs");
  const { app, webContents } = req("electron");
  const cssPath = ${JSON.stringify(cssPath)};
  const state = globalThis.__ocTheme || (globalThis.__ocTheme = { keys: new Map(), timer: null, hooked: false });

  const read = () => {
    try { return fs.readFileSync(cssPath, "utf8"); } catch { return ""; }
  };

  const apply = async (wc) => {
    if (!wc || wc.isDestroyed()) return;
    const css = read();
    if (!css) return;
    const prev = state.keys.get(wc.id);
    if (prev) {
      state.keys.delete(wc.id);
      try { await wc.removeInsertedCSS(prev); } catch {}
    }
    try {
      const key = await wc.insertCSS(css);
      state.keys.set(wc.id, key);
    } catch {}
  };

  const applyAll = () => {
    for (const wc of webContents.getAllWebContents()) {
      if (wc.isDestroyed()) continue;
      const type = wc.getType ? wc.getType() : "window";
      if (type !== "window" && type !== "webview") continue;
      apply(wc);
    }
  };

  if (!state.hooked) {
    state.hooked = true;
    app.on("web-contents-created", (event, wc) => {
      wc.on("did-finish-load", () => apply(wc));
      wc.on("did-navigate-in-page", () => apply(wc));
    });
    try {
      fs.watch(cssPath, () => {
        clearTimeout(state.timer);
        state.timer = setTimeout(applyAll, 120);
      });
    } catch {}
  }

  applyAll();
  return "oc-theme-ok";
})()`;

function evaluate(ws, id, expression) {
  return new Promise((resolve) => {
    const timer = setTimeout(() => resolve({ error: "timeout" }), 5000);
    const onMessage = (event) => {
      let data;
      try { data = JSON.parse(String(event.data)); } catch { return; }
      if (data.id !== id) return;
      clearTimeout(timer);
      ws.removeEventListener("message", onMessage);
      resolve(data);
    };
    ws.addEventListener("message", onMessage);
    ws.send(JSON.stringify({
      id,
      method: "Runtime.evaluate",
      params: { expression, returnByValue: true, awaitPromise: true },
    }));
  });
}

async function findTarget() {
  for (let attempt = 0; attempt < 120; attempt++) {
    try {
      const res = await fetch(`http://127.0.0.1:${port}/json/list`);
      const list = await res.json();
      const target = list.find((t) => t.webSocketDebuggerUrl);
      if (target) return target;
    } catch {}
    await new Promise((r) => setTimeout(r, 250));
  }
  return null;
}

const target = await findTarget();
if (!target) {
  console.error("opencode-square: inspector not reachable on port " + port);
  process.exit(1);
}

const result = await new Promise((resolve) => {
  const ws = new WebSocket(target.webSocketDebuggerUrl);
  let settled = false;
  const finish = (value) => {
    if (settled) return;
    settled = true;
    try { ws.close(); } catch {}
    resolve(value);
  };
  ws.onopen = async () => {
    const res = await evaluate(ws, 1, bootstrap);
    const value = res?.result?.result?.value;
    if (value !== "oc-theme-ok") {
      finish({ ok: false, detail: JSON.stringify(res).slice(0, 400) });
      return;
    }
    // Theme is installed inside the app; the inspector is no longer needed.
    await evaluate(ws, 2, "try { process.mainModule.require('inspector').close(); 'closed' } catch (e) { String(e) }");
    finish({ ok: true });
  };
  ws.onerror = () => finish({ ok: false, detail: "websocket error" });
  setTimeout(() => finish({ ok: false, detail: "connect timeout" }), 15000);
});

if (!result.ok) {
  console.error("opencode-square: injection failed: " + (result.detail || "unknown"));
  process.exit(1);
}

console.log("opencode-square: theme installed");
