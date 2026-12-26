# Foxy GitHub Pages (`gh-pages`)

本分支存放 [Foxy](https://github.com/CalsRanna/foxy) 项目首页静态文件，与 `main` 主分支完全隔离，避免官网改动触发 Dart/Flutter CI 与 Nightly 客户端构建。

## 目录结构

- `index.html` — 单页结构与元信息
- `assets/styles.css` — 原生桌面编辑风样式，内置深浅双模式与 Foxy 五套艾泽拉斯主题点缀色
- `assets/app.js` — 主题/配色切换、GitHub Releases 实时同步与实机截图替换入口
- `assets/favicon.svg`、`assets/icon-192.png`、`assets/og-cover.jpg` — 图标与分享封面

## 自动同步机制

页面打开时会自动请求 `https://api.github.com/repos/CalsRanna/foxy/releases?per_page=8`，实时更新稳定版与 Nightly 最新下载链接、文件体积及近期 3 个版本摘要。若网络受限或遭遇限流，会自动回退至内置快照（当前基线 `v1.5.2`）。

## 替换为实机截图

首屏右侧默认展示 Foxy 数据关联结构图。若后续准备了高清实机截图，将图片放到 `assets/screenshot.png`，并在 `assets/app.js` 顶部将 `HERO_SCREENSHOT` 设为 `'./assets/screenshot.png'` 即可自动替换首屏右侧主视觉。
