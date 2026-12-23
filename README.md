# Foxy GitHub Pages (`gh-pages`)

本分支仅存放 [Foxy](https://github.com/CalsRanna/foxy) 单页官网静态文件，与 `main` 主分支完全隔离，避免官网改动触发 Dart/Flutter CI 与 Nightly 客户端构建。

## 自动同步机制

页面打开时会自动请求 `https://api.github.com/repos/CalsRanna/foxy/releases?per_page=10`，实时更新：
- 稳定版与 Nightly 最新下载链接及文件体积
- 所有近期发布包的 SHA-256 校验值清单
- 更新日志内容

若遇到网络受限或 GitHub API 限流，会自动回退至页面内置的最新快照，无需手动干预。

## 替换为实机截图

将高清实机截图放入 `assets/screenshots/`（如 `items.png`、`agent.png`、`health.png`、`mpq.png`），并在 `index.html` 的 `SCREENSHOTS_CONFIG` 中填入对应路径即可自动替换对应标签的交互预览。
