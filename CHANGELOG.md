# 更新日志

本文件记录 `GitHub Strict Light` 的主要版本变化。版本号遵循[语义化版本 2.0.0](https://semver.org/lang/zh-CN/)。

## 0.1.0 - 2026-12-22

首个公开版本，提供面向 Obsidian 的 GitHub Light Default 浅色主题。

### 新功能

- **GitHub Light Default 浅色应用外壳**：适配 Obsidian 浅色模式应用界面，仅覆盖 `.theme-light` 配色与控件样式。
- **GitHub Primer Markdown 排版**：独立实现 Reading View 与 Live Preview 双视图排版，覆盖正文字体栈（`16px` / 行高 `1.5`）、六级标题与 `h1`/`h2` 底边框、行内代码、围栏代码块与 GitHub Prettylights Light 语法高亮、引用块、列表与任务列表、表格斑马纹、水平分割线、脚注、`<kbd>` 及 `<details>`。
- **原生 GitHub Alerts 样式**：将 Obsidian 的 `[!note]`、`[!tip]`、`[!important]`、`[!warning]`、`[!caution]` Callout 映射为 GitHub 原生无底色左竖条与语义色标题样式。
- **Obsidian 扩展元素适配**：按 GitHub Primer Light Default 视觉语言统一呈现双链（含未解析链接）、标签（GitHub Topic 胶囊风格）、Properties 卡片、嵌入块、高亮与 Inline Title。
- **最低版本要求**：支持 Obsidian `1.5.0` 及以上版本。
