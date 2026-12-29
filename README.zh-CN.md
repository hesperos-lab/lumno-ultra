# Lumno Ultra

[English](./README.md) | [简体中文](./README.zh-CN.md)

**Lumno Ultra** 是一款面向 Chrome / Edge / Chromium 浏览器的**本地优先（Local-First）**聚焦命令栏与个人数字工作台新标签页扩展，基于开源项目 [Lumno (`kubai087/lumno-extension`)](https://github.com/kubai087/lumno-extension)（GPL-3.0）二次开发。

它在保留 Lumno 极速命令浮层（`Cmd/Ctrl + Shift + K`）与禅意新标签页的同时，新增了**个人工作台看板**、**一键网页收藏弹窗（`Cmd/Ctrl + Shift + S`）**、**死链健康体检**以及**可配置的自有 Supabase 云同步（BYO Supabase）**。

---

## 核心特性

- **100% 本地优先，零硬编码密钥**：代码库内不包含任何作者私有数据库地址、密钥或个人书签。安装后开箱即用，分类与书签直接存储在本地 `chrome.storage.local`，隐私完全可控。
- **可选自有 Supabase 云同步（60 秒配置）**：需要多台电脑同步时，点击底部状态栏的「**本地模式**」按钮，填入你自己的免费 [Supabase](https://supabase.com) Project URL 与 Publishable / Anon Key，一键复制内置建表 SQL 执行即可开启云端实时同步。
- **支持纯本地 JSON 导出 / 导入备份**：即使不配置任何云服务，也能随时导出或恢复全部工作台数据。
- **工作台核心能力**：
  - 左侧分类拖拽排序、右键重命名/合并、分类穿梭批量迁移
  - `Cmd/Ctrl + K` 工作台全局极速检索、高频常访榜与最近添加榜
  - 网络环境标签（公网 / 需代理 / 公司 VPN / 局域网 NAS）与防误判死链体检中心
  - 工具栏弹窗一键采集当前网页标题、Favicon 与 Meta 描述

---

## 安装方式

### 方式一：直接下载预编译安装包（推荐）

1. 前往 [GitHub Releases](https://github.com/hesperos-lab/lumno-ultra/releases) 下载 `lumno-store-v1.1.0.zip`。
2. 解压到本地固定文件夹。
3. 打开 `chrome://extensions` 或 `edge://extensions`，开启右上角「**开发者模式**」。
4. 点击「**加载已解压的扩展程序**」，选择解压后的目录即可使用。

### 方式二：从源码自行构建与打包商店 Zip

```bash
npm install
npm run build:react
npm run check
npm run package:store
```

- 开发者加载：在浏览器扩展管理页加载项目根目录；
- 商店上架包：`npm run package:store` 会自动清理开发调试代码并生成可直接提交至 Chrome Web Store / Edge Add-ons 的 `dist/lumno-store-v1.1.0.zip`。

---

## 可选：接入你自己的 Supabase 云同步

本扩展**不预置任何服务端账号或数据库**。如需跨设备同步：

1. 前往 [supabase.com](https://supabase.com) 创建一个免费项目。
2. 在 Supabase 控制台打开 **SQL Editor**，粘贴并执行 [`docs/supabase_schema.sql`](./docs/supabase_schema.sql)（也可在扩展弹窗内一键复制）。
3. 在 **Project Settings → API** 复制你的 **Project URL**（`https://<your-project>.supabase.co`）与 **Publishable / Anon Key**。
4. 在新标签页左下角状态栏点击「**本地模式**」，填入 URL 和 Key，点击「**测试连接**」通过后点「**保存并启用云同步**」。
5. 你的配置仅保存在本机浏览器本地存储中，不会发送到任何第三方服务器。

---

## 生态与延伸阅读

- **Hesperos 独立软件工具矩阵**：[hesperosai.com](https://hesperosai.com/)
- **Hesperos 实战文档中心**：[hesperosai.com/docs](https://hesperosai.com/docs)
- **关联科研与知识管理工具**：[WikiLoom (MIT)](https://github.com/hesperos-lab/wikiloom) · [MindLoom](https://mindloom.hesperosai.com/zh/)（[国内站](https://mindloom.sukli.top/) / [GitHub](https://github.com/hesperos-lab/mindloom)）· [Zotero Assistant](https://za.hesperosai.com/)（[GitHub](https://github.com/hesperos-lab/zotero-assistant)）· [WePress](https://wepress.sukli.top/)（[GitHub](https://github.com/hesperos-lab/wepress)）
- **Hesperos 远程 MCP 套件**：`https://mcp.sukli.top/mcp`（国内直连）· `https://mcp.hesperosai.com/mcp`（全球端点）

## 开源协议与致谢

本项目严格遵循上游项目的 **GNU General Public License v3.0 (GPL-3.0)** 协议开源（详见 [`LICENSE`](./LICENSE)）：

- 上游项目：[kubai087/lumno-extension](https://github.com/kubai087/lumno-extension)（原作者 [@kubai087](https://github.com/kubai087)）
- 图标库：[Remix Icon](https://remixicon.com/)

本项目新增的工作台看板、采集弹窗及可配置云同步模块同样以 GPL-3.0 协议开放源代码。
