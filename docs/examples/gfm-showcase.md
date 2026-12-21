---
title: GitHub Strict Light 渲染对照样板
tags:
  - github
  - obsidian-theme
  - gfm
status: draft
---

# 一级标题（H1 — 2em 带底边框）

本页用于核验 `GitHub Strict Light` 主题在 Obsidian Reading View 与 Live Preview 下对 GitHub Flavored Markdown 与 Obsidian 扩展语法的渲染还原度。

## 二级标题（H2 — 1.5em 带底边框）

### 三级标题（H3 — 1.25em）

#### 四级标题（H4 — 1em）

##### 五级标题（H5 — 0.875em）

###### 六级标题（H6 — 0.85em 弱化色）

## 正文与内联格式

标准正文采用 GitHub 系统无衬线字体栈，`16px` 字号与 `1.5` 行高。支持 **粗体（600）**、*斜体*、~~删除线~~、==Obsidian 高亮==、`行内代码`、按键 <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>P</kbd>、外部链接 [GitHub](https://github.com)、已解析双链 [[README]]、未解析双链 [[尚未创建的笔记]] 与内联标签 #primer-light。

## 引用块与 GitHub Alerts

> 这是一段标准引用块，左侧为 `0.25em` 的 `#d1d9e0` 竖条，文字采用弱化色 `#59636e`。
>
> > 嵌套引用块示例。

> [!NOTE]
> Useful information that users should know, even when skimming content.

> [!TIP]
> Helpful advice for doing things better or more easily.

> [!IMPORTANT]
> Key information users need to know to achieve their goal.

> [!WARNING]
> Urgent info that needs immediate user attention to avoid problems.

> [!CAUTION]
> Advises about risks or negative outcomes of certain actions.

> [!example] 非 GFM Callout 融合示例
> 其余 Obsidian Callout 沿用 Primer 浅灰底色与圆角卡片样式。

## 代码块与语法高亮

```ts
// GitHub Prettylights Light Default 语法高亮示例
interface ThemeConfig {
  readonly name: string;
  version: number;
  strict: boolean;
}

export function formatTitle(cfg: ThemeConfig): string {
  const prefix = cfg.strict ? "Strict" : "Standard";
  return `${prefix}: ${cfg.name} v${cfg.version}`;
}
```

## 列表与任务列表

1. 一级有序列表
   1. 二级有序列表（`lower-roman`）
      1. 三级有序列表（`lower-alpha`）
2. 第二项
   - 嵌套无序列表项 A
   - 嵌套无序列表项 B

- [x] 已完成任务（GitHub 风格默认不加删除线）
- [ ] 待完成任务

## 表格

| 元素 | GitHub Light Default 规范 | 说明 |
| --- | --- | --- |
| 正文字号 | `16px` / `line-height: 1.5` | 基准阅读排版 |
| 表格边框 | `1px solid #d1d9e0` | 单元格内边距 `6px 13px` |
| 偶数行底色 | `#f6f8fa` | 经典斑马纹 |
| 行内代码 | `85%` / `6px` 圆角 | `rgba(129, 139, 152, 0.12)` |

## 分割线、折叠块与脚注

---

<details>
<summary>点击展开折叠内容（details / summary）</summary>

折叠块内的正文与 `行内代码` 样式保持一致。

</details>

这是一段带有脚注引用的正文[^1]。

[^1]: 脚注区域顶部带 `1px` 分割线，字号 `12px`，文字使用弱化色。
