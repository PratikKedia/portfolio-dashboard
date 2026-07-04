# Portfolio Live Dashboard — deploy on GitHub Pages (free)

A single static page that shows your portfolio live (value, P&L, per-account, cumulative holdings, and sell-tier liquidity), pulling ~15-min-delayed prices from **Yahoo Finance** through free public CORS proxies. **No Kite login, no server, no cost.**

This folder contains everything you need:
- `index.html` — the dashboard (your holdings are embedded in it)
- `.nojekyll` — tells GitHub Pages to serve the file as-is

---

## Deploy in ~3 minutes

### Option A — all in the browser (no git needed)
1. Go to <https://github.com/new> and create a **new public repository**, e.g. `portfolio-dashboard`. (Free GitHub Pages needs a public repo — you said that's fine.)
2. On the new repo page, click **“uploading an existing file”** (or **Add file → Upload files**).
3. Drag in **`index.html`** and **`.nojekyll`** from this folder. Click **Commit changes**.
4. Go to **Settings → Pages**.
5. Under **Build and deployment → Source**, pick **Deploy from a branch**. Set **Branch: `main`**, **Folder: `/ (root)`**, click **Save**.
6. Wait ~1 minute, refresh the Pages settings page. Your dashboard is live at:
   **`https://<your-username>.github.io/portfolio-dashboard/`**
   Open that on your phone or desktop, bookmark it — done.

### Option B — git command line
```bash
cd Portfolio_Dashboard_Site
git init && git add . && git commit -m "portfolio dashboard"
git branch -M main
git remote add origin https://github.com/<your-username>/portfolio-dashboard.git
git push -u origin main
```
Then do steps 4–6 above (Settings → Pages → Deploy from branch → main / root).

---

## Using it
- It auto-refreshes every 60s (toggle in the top bar) and has a manual **Refresh** button.
- Prices are **~15 min delayed** (Yahoo) and come via a public proxy. If you ever see the orange “offline” banner, hit **Refresh** or reopen — a proxy was momentarily down. It falls back to the last saved prices (Fri 19-Jun) and marks those with a small `s`.
- **Zerodha remains your source of truth for actual trades.** This is a monitoring view, not an order screen — it never places trades.

## Updating it later
Your **holdings (quantities + avg cost)** and the **fallback prices** are baked into `index.html`. When they change (you buy/sell, or you want a fresher price baseline), just ask me to regenerate `index.html`, then re-upload it to the repo (drag-drop over the old file, or `git push`). GitHub Pages updates within a minute.

## Notes / limits
- Public repo = the page (and your embedded quantities) is viewable by anyone who finds the URL. You chose public/as-is; if that changes, swap in dummy quantities or move to a host with login.
- If a *specific* stock’s price looks very wrong (not just a few rupees of delay), its Yahoo symbol may be mismatched — tell me which and I’ll fix that one line.
- Want it more robust (no public proxies, fresher data)? A tiny backend on Render/Vercel (free tiers) can proxy Yahoo server-side — ask and I’ll add a `server.js` + config.
