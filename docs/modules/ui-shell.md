# 应用外壳层设计

本页说明 `src/ui/` 模块的职责边界、上游来源与限制，面向项目维护者。

## 当前设计

### 职责边界

应用外壳层负责 Obsidian 桌面端除笔记正文之外的界面元素样式，涵盖侧边栏、文件导航、标签页、标题栏、状态栏、弹窗、输入框、滚动条、按钮及 Kanban / Hover Editor 插件界面。

本层样式剥离自 [krios2146/obsidian-theme-github](https://github.com/krios2146/obsidian-theme-github)（MIT License），并执行以下裁剪：

- 仅保留浅色模式（`.theme-light`）与通用应用变量，移除全部 `.theme-dark`、色盲变体与 Style Settings 注释块。
- 移除全部 Markdown 排版变量与规则（标题、段落、代码块、引用块、Callout、表格、列表、链接、标签等），由 [Markdown 渲染层](markdown-renderer.md) 独立接管。

### 文件结构

- `src/00-header.css`：主题头部声明与上游 MIT 归属说明。
- `src/ui/tokens-light.css`：应用外壳 `body` 通用变量与 `.theme-light` 浅色基础色板。
- `src/ui/components.css`：按钮、输入框聚焦态、Kanban 插件与 Hover Editor 弹窗样式。

### 限制

- 仅适配浅色模式；切换到 Obsidian 深色模式时不提供暗色外壳配色。
- `src/ui/` 禁止包含 `.markdown-rendered`、`.HyperMD-` 或 `.callout` 选择器，由 `scripts/validate.ps1` 自动校验。

## 任务索引

- [任务 001：构建 Obsidian GitHub Strict Light 主题](../tasks/001-20261222-obsidian-github-theme.md)：从上游剥离浅色应用外壳并建立独立模块边界。
