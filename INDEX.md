# 项目地图

本页汇总 `GitHub Strict Light` 主题的技术栈、架构分层、模块导航与全局约束，供项目维护者与贡献者快速定位源码和文档。

## 项目简介与技术栈

本项目为 Obsidian 社区主题仓库，仅支持 GitHub Light Default 浅色模式。源码按职责分为应用外壳层与 Markdown 渲染层，通过原生 PowerShell 脚本合并生成根目录 `theme.css`。

- **样式语言**：标准 CSS（自定义属性 + Obsidian Reading View / CodeMirror 6 选择器）
- **构建与校验**：PowerShell 5.1+（`scripts/build.ps1`、`scripts/validate.ps1`），零外部运行时依赖
- **交付产物**：根目录 `manifest.json` 与 `theme.css`

## 模块导航

| 模块 | 职责 | 设计文档 | 代码路径 |
| --- | --- | --- | --- |
| 应用外壳层 | 浅色模式应用界面变量与非 Markdown UI 组件 | [ui-shell.md](docs/modules/ui-shell.md) | `src/00-header.css`、`src/ui/` |
| Markdown 渲染层 | 独立实现的 GitHub Primer Light Default 排版与 Obsidian 扩展 | [markdown-renderer.md](docs/modules/markdown-renderer.md) | `src/markdown/` |
| 构建与校验脚本 | 合并模块输出 `theme.css` 并执行静态一致性校验 | [任务 001](docs/tasks/001-20261222-obsidian-github-theme.md) | `scripts/build.ps1`、`scripts/validate.ps1` |

## 全局约束与术语

- **仅支持浅色模式**：本主题仅覆盖 `.theme-light`（GitHub Light Default），禁止引入 `.theme-dark` 规则。
- **分层隔离**：`src/ui/` 仅承载复用自上游的界面外壳样式，禁止混入 Markdown 排版或 Callout 选择器；`src/markdown/` 独立编写，不参考任何第三方 Obsidian 主题的 Markdown 样式。
- **依赖隔离**：如未来引入外部构建或检查工具，必须安装至项目根目录 `.tool/` 下，禁止污染本机全局环境。
- **关键术语**：
  - **Reading View**：Obsidian 阅读视图，核心容器为 `.markdown-preview-view` / `.markdown-rendered`。
  - **Live Preview**：Obsidian 实时预览编辑视图，基于 CodeMirror 6，核心容器为 `.markdown-source-view.mod-cm6`。
  - **GitHub Alerts**：GitHub Flavored Markdown 官方定义的 5 类提示块（`NOTE`、`TIP`、`IMPORTANT`、`WARNING`、`CAUTION`）。
