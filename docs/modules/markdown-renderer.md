# Markdown 渲染层设计

本页说明 `src/markdown/` 模块的职责边界、Token 体系、双视图映射方式与限制，面向项目维护者。

## 当前设计

### 职责边界

Markdown 渲染层完全独立编写，严格对齐 GitHub 官方 Primer Light Default（`.markdown-body`）渲染规范，负责 Reading View（`.markdown-rendered`）与 Live Preview（`.markdown-source-view.mod-cm6`）的全部笔记排版样式，以及 Obsidian 扩展语法的视觉融合。

### 模块文件

| 文件 | 覆盖范围 |
| --- | --- |
| `src/markdown/tokens.css` | GitHub Primer Light Default 语义色（`--gh-*`）、字体栈、排版度量、Prettylights 语法色及 Obsidian 内置 Markdown 变量绑定 |
| `src/markdown/base.css` | 正文基准排版（`16px` / `1.5` 行高）、段落间距、链接、加粗（`600`）/斜体/删除线、`<kbd>`、`<details>`、上下标 |
| `src/markdown/headings.css` | `h1`–`h6` 字号比例、`font-weight: 600`、`line-height: 1.25`、`h1`/`h2` 底边框及 Live Preview 对齐 |
| `src/markdown/code.css` | 行内代码、围栏代码块（`#f6f8fa` 底、`16px` 内边距、`6px` 圆角、`85%` 字号）、复制按钮及 Prism / CM6 语法高亮 |
| `src/markdown/lists-tables.css` | 有序/无序列表及三级序号（`decimal` → `lower-roman` → `lower-alpha`）、任务列表（已完成不加删除线）、表格边框与偶数行斑马纹、水平分割线（`0.25em`）、图片与脚注 |
| `src/markdown/quotes-alerts.css` | 引用块（`0.25em` 左边框 `#d1d9e0`）、5 种 GitHub Alerts（无底色左竖条 + 语义色标题与图标）及非 GFM Callout 融合样式 |
| `src/markdown/obsidian-extensions.css` | Inline Title、双链（含未解析链接）、Topic 胶囊标签、Properties 卡片、嵌入块与高亮 |

### 限制

- 所有规则均限定在 `.theme-light` 作用域下，不覆盖暗色模式。
- Live Preview 中的表格编辑组件（`.cm-table-widget`）保留 Obsidian 原生 `display: table` 交互结构，不强制改为 `display: block`。

## 任务索引

- [任务 001：构建 Obsidian GitHub Strict Light 主题](../tasks/001-20261222-obsidian-github-theme.md)：从零编写全部 7 个 GitHub Light Default Markdown 模块。
- [任务 002：修复实时预览表格换行、间距及全模式数字序号颜色](../tasks/002-20261222-live-preview-tables-and-list-markers.md)：修复 Live Preview 表格双重内边距与自动换行，并将全模式列表序号统一为 GitHub 正文主色。
