# GitHub Strict Light

面向 Obsidian 的 GitHub Light Default 风格主题。应用界面外壳复用 `krios2146/obsidian-theme-github`（MIT 协议）的浅色界面样式，Markdown 渲染层完全独立编写，严格对齐 GitHub 官方 Primer Light Default `.markdown-body` 渲染规范。

## 核心特性

- **严格对齐 GitHub Light Default 排版**：覆盖 Reading View 与 Live Preview 双视图的正文字体栈（`16px` / 行高 `1.5`）、六级标题比例与 `h1`/`h2` 底边框、行内代码、围栏代码块与 GitHub Prettylights Light 语法高亮、引用块、列表与任务列表、表格斑马纹、水平分割线、脚注、`<kbd>` 及 `<details>`。
- **原生 GitHub Alerts 映射**：将 Obsidian 的 `[!note]`、`[!tip]`、`[!important]`、`[!warning]`、`[!caution]` Callout 还原为 GitHub 原生无底色左竖条与语义色标题样式。
- **Obsidian 扩展融合**：双链（含未解析链接）、标签（GitHub Topic 胶囊风格）、Properties 卡片、嵌入块、高亮与 Inline Title 均按 GitHub Primer Light Default 视觉语言统一呈现。
- **零本机污染构建**：采用模块化 CSS 源码与原生 PowerShell 脚本构建，无需全局安装 Node.js 或其他运行时。

## 安装与使用

1. 在目标 Obsidian 仓库中创建目录 `.obsidian/themes/GitHub Strict Light/`。
2. 将本项目根目录的 `manifest.json` 与 `theme.css` 复制到该目录。
3. 在 Obsidian 中打开 **设置 → 外观**，将基础配色设为**浅色**，并启用主题 **GitHub Strict Light**。
4. 可将 [gfm-showcase.md](docs/examples/gfm-showcase.md) 复制到仓库中，对照检查各项 GFM 与 Obsidian 语法的渲染效果。

## 构建与校验

修改 `src/` 下的任意样式模块后，在项目根目录执行：

```powershell
.\scripts\build.ps1
.\scripts\validate.ps1
```

- `scripts/build.ps1` 按固定顺序合并 `src/` 下的 10 个模块并输出根目录 `theme.css`。
- `scripts/validate.ps1` 校验 `manifest.json`、CSS 语法平衡、浅色模式边界、UI/Markdown 分层隔离、自定义属性定义完整性及产物同步状态。

## 文档导航

- [项目地图与模块导航](INDEX.md)
- [GFM 与 Obsidian 语法渲染对照样板](docs/examples/gfm-showcase.md)
- [路线图](docs/roadmap.md)

## 许可与致谢

本项目采用 [MIT License](LICENSE) 发布。应用外壳层（`src/ui/`）基于 [krios2146/obsidian-theme-github](https://github.com/krios2146/obsidian-theme-github)（MIT License，Copyright (c) 2023 Vladimir Kidyaev）剥离并精简为纯浅色 UI 外壳；Markdown 渲染层（`src/markdown/`）为本项目独立编写。
