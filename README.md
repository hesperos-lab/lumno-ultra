# Lumno Ultra

[English](./README.md) | [简体中文](./README.zh-CN.md)

**Lumno Ultra** is a local-first browser command bar and personal workbench New Tab extension for Chrome, Edge, and Chromium browsers — built on top of the open-source [Lumno](https://github.com/kubai087/lumno-extension) extension (GPL-3.0).

It pairs Lumno's fast Spotlight command overlay (`Cmd/Ctrl + Shift + K`) with a full **Personal Workbench Dashboard**, **one-click Bookmark Collector popup (`Cmd/Ctrl + Shift + S`)**, **link health diagnostics**, and **optional Bring-Your-Own (BYO) Supabase cloud sync**.

---

## Highlights

- **100% Local-First & Privacy-Safe Out of the Box**: Zero hardcoded servers, zero telemetry, zero bundled keys. Every category and bookmark lives safely in your browser's `chrome.storage.local` + `localStorage` from second one.
- **Optional BYO Supabase Sync (60-Second Setup)**: Want multi-device sync? Click **本地模式 / Local Mode** on the bottom status bar, paste your own free [Supabase](https://supabase.com) Project URL & Publishable/Anon Key, run the built-in SQL schema (`docs/supabase_schema.sql`), and sync directly to your own Postgres database.
- **JSON Backup & Restore**: Export and restore your full workbench as plain JSON anytime — even without any cloud database.
- **Dual Mode New Tab**: Switch between the full **Workbench Dashboard** (categories, drag-and-drop sorting, LAN/VPN/Proxy badges, click heat ranking, `Cmd/Ctrl + K` Spotlight search, dead-link checker, category shuttle transfer & merge) and Lumno's classic **Zen** New Tab.
- **One-Click Collector Popup**: Press `Cmd/Ctrl + Shift + S` (or click the toolbar icon) to capture the active tab's title, favicon, meta description, and network environment tag straight into your workbench.

---

## Install

### Option A: Load Pre-built Release (Recommended)

1. Download `lumno-store-v1.1.0.zip` from [GitHub Releases](https://github.com/hesperos-lab/lumno-ultra/releases).
2. Unzip it to a permanent folder.
3. Open `chrome://extensions` or `edge://extensions` and enable **Developer mode**.
4. Click **Load unpacked** and select the extracted folder.

### Option B: Build from Source

```bash
npm install
npm run build:react
npm run check
npm run package:store
```

- Load the repo root directly in `chrome://extensions` (Developer mode → **Load unpacked**), or
- Upload `dist/lumno-store-v1.1.0.zip` to Chrome Web Store / Microsoft Edge Add-ons.

---

## Optional: Enable Your Own Supabase Cloud Sync

Lumno Ultra ships with **no hardcoded Supabase credentials**. To enable cross-device sync using your own free Supabase project:

1. Create a free project at [supabase.com](https://supabase.com).
2. Open **SQL Editor** in your Supabase dashboard and run [`docs/supabase_schema.sql`](./docs/supabase_schema.sql).
3. Copy your **Project URL** (`https://<your-project>.supabase.co`) and **Publishable / Anon Key** from **Project Settings → API**.
4. Open a New Tab in Lumno Ultra, click **本地模式** on the bottom-left status bar, paste your URL & Key, click **测试连接 (Test Connection)**, then **保存并启用云同步 (Save & Sync)**.
5. Your credentials stay exclusively inside your local browser storage (`chrome.storage.local`).

---

## Ecosystem & Links

- **Hesperos Independent Software Matrix**: [hesperosai.com](https://hesperosai.com/)
- **Docs & Guides**: [hesperosai.com/docs](https://hesperosai.com/docs)
- **Related Obsidian & Research Tools**: [WikiLoom (MIT)](https://github.com/hesperos-lab/wikiloom) · [MindLoom](https://mindloom.hesperosai.com/) ([GitHub](https://github.com/hesperos-lab/mindloom)) · [Zotero Assistant](https://za.hesperosai.com/) ([GitHub](https://github.com/hesperos-lab/zotero-assistant)) · [WePress](https://wepress.sukli.top/) ([GitHub](https://github.com/hesperos-lab/wepress))
- **Hesperos Remote MCP Suite**: `https://mcp.hesperosai.com/mcp` (Global) · `https://mcp.sukli.top/mcp` (Mainland China)

## License & Upstream Attribution

Lumno Ultra is released under the **GNU General Public License v3.0** ([`LICENSE`](./LICENSE)), inheriting and respecting the GPL-3.0 license of the upstream project:

- Upstream project: [kubai087/lumno-extension](https://github.com/kubai087/lumno-extension) by [@kubai087](https://github.com/kubai087)
- Icons: [Remix Icon](https://remixicon.com/)

All modifications, workbench features, popup collector, and BYO Supabase sync code in this fork are likewise licensed under GPL-3.0.
