# Foxy GitHub Pages (`gh-pages`)

本分支仅存放 [Foxy](https://github.com/CalsRanna/foxy) 单页官网静态文件，与 `main` 主分支完全隔离，避免官网改动触发 Dart/Flutter CI 与 Nightly 客户端构建。

## 目录结构

- `index.html` — 单页结构与元信息
- `assets/styles.css` — 暖石深/浅双主题与 5 套应用预设样式（对齐 `foxy_ui` 主题令牌）
- `assets/app.js` — 交互工作台预览、55 模块全景、本地 Web Crypto SHA-256 校验、更新日志筛选及 GitHub Releases 实时同步
- `assets/favicon.svg`、`assets/icon-192.png`、`assets/og-cover.jpg` — 图标与分享封面

## 自动同步机制

页面打开时会自动请求 `https://api.github.com/repos/CalsRanna/foxy/releases?per_page=10`，实时更新：

- 稳定版与 Nightly 最新下载链接、日期与文件体积
- 近期发布包的 SHA-256 校验值清单
- 更新日志内容与变更分类

若遇到网络受限或 GitHub API 限流，会自动回退至页面内置的最新快照（当前基线为 `v1.5.2`）。

## 替换为实机截图

将高清实机截图放入 `assets/screenshots/`（如 `workbench.png`、`agent.png`、`health.png`、`mpq.png`），并在 `assets/app.js` 的 `SCREENSHOTS_CONFIG` 中填入相对路径即可自动替换对应标签的交互预览。
