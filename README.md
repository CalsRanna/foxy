# Foxy GitHub Pages (`gh-pages`)

本分支存放 [Foxy](https://github.com/CalsRanna/foxy) 项目首页静态文件，与 `main` 主分支完全隔离，避免官网改动触发 Dart/Flutter CI 与 Nightly 客户端构建。

## 目录结构

- `index.html` — 单页结构与元信息
- `assets/styles.css` — 原生桌面编辑风样式，内置深浅双模式与 Foxy 五套艾泽拉斯主题点缀色
- `assets/app.js` — 主题/配色切换、GitHub Releases 实时同步与实机截图替换入口
- `assets/favicon.svg`、`assets/icon-192.png`、`assets/og-cover.jpg` — 图标与分享封面

## 自动同步机制

页面打开时会请求 `https://api.github.com/repos/CalsRanna/foxy/releases?per_page=8`，更新稳定版与 Nightly 的下载链接、文件体积和最近 3 个稳定版的摘要。请求失败或限流时，`assets/app.js` 使用内置快照。禁用 JavaScript 时，下载区保留 `index.html` 中的链接，可通过「说明」打开[最新稳定版发布页](https://github.com/CalsRanna/foxy/releases/latest)。

当前快照为稳定版 `v1.5.3` 和 Nightly `20261227-8bf107c`。发版时请同步更新 `index.html` 中的版本、日期、体积和下载链接，以及 `assets/app.js` 中的 `latestStable`、`latestNightly` 和 `recentReleases`。

## 替换为实机截图

首屏右侧默认展示 Foxy 数据关联结构图。若后续准备了高清实机截图，将图片放到 `assets/screenshot.png`，并在 `assets/app.js` 顶部将 `HERO_SCREENSHOT` 设为 `'./assets/screenshot.png'` 即可自动替换首屏右侧主视觉。
