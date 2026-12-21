# GitHub Strict Light

English | [简体中文](README.zh-CN.md)

A strict **GitHub Light Default** theme for Obsidian. The application UI shell adapts the light-mode chrome from [krios2146/obsidian-theme-github](https://github.com/krios2146/obsidian-theme-github) (MIT License), while the Markdown rendering layer is authored independently from scratch to strictly match GitHub Primer Light Default (`.markdown-body`) specifications across both Reading View and Live Preview.

![GitHub Strict Light Preview](docs/assets/preview.jpg)

## Features

- **Strict GitHub Light Default Typography**: Covers both Reading View and Live Preview with GitHub's system sans-serif stack (`16px` / `1.5` line-height), H1–H6 scale with bottom borders on `h1` and `h2`, inline code, fenced code blocks with GitHub Prettylights Light syntax highlighting, blockquotes, lists and task lists, zebra-striped tables, horizontal rules, footnotes, `<kbd>`, and `<details>`.
- **Native GitHub Alerts**: Maps Obsidian's `[!note]`, `[!tip]`, `[!important]`, `[!warning]`, and `[!caution]` callouts to GitHub's borderless left-accent bar and semantic heading colors.
- **Cohesive Obsidian Extensions**: Internal wikilinks (including unresolved links), tags (GitHub Topic pill style), Properties cards, embeds, highlights, and Inline Title follow the GitHub Primer Light Default visual language.
- **Light Mode Only**: Targets `.theme-light` exclusively to keep styling focused and predictable.
- **Zero-Dependency Build**: Modular CSS sources under `src/` compiled and validated with native PowerShell 5.1+ scripts—no Node.js or external runtime required.

## Installation

### From Obsidian Community Themes

1. Open **Settings → Appearance → Themes** in Obsidian and click **Manage**.
2. Search for **GitHub Strict Light**, then click **Install and use**.
3. Set **Base color scheme** to **Light** (this theme supports light mode only).

### Manual Installation

1. Download `manifest.json` and `theme.css` from the [latest GitHub Release](https://github.com/YuriRevinor/GitHub-Strict-Light/releases/latest) (or copy them from the repository root).
2. Create the directory `<your-vault>/.obsidian/themes/GitHub Strict Light/` and place both files inside.
3. In Obsidian, open **Settings → Appearance**, set **Base color scheme** to **Light**, and select **GitHub Strict Light**.

> Tip: You can copy [docs/examples/gfm-showcase.md](docs/examples/gfm-showcase.md) into your vault to inspect GFM and Obsidian syntax rendering.

## Build & Validation

After editing any module under `src/`, run from the repository root:

```powershell
.\scripts\build.ps1
.\scripts\validate.ps1
```

- `scripts/build.ps1` concatenates the 10 ordered modules under `src/` into the root `theme.css`.
- `scripts/validate.ps1` verifies `manifest.json`, CSS syntax balance, light-mode boundaries, UI/Markdown layer isolation, `--gh-*` custom property definitions, and build synchronization.

## Documentation

- [Project Index & Module Map](INDEX.md)
- [GFM & Obsidian Syntax Showcase](docs/examples/gfm-showcase.md)
- [Changelog](CHANGELOG.md)
- [Roadmap](docs/roadmap.md)

## License & Credits

Released under the [MIT License](LICENSE). The application UI shell (`src/ui/`) is derived from [krios2146/obsidian-theme-github](https://github.com/krios2146/obsidian-theme-github) (MIT License, Copyright (c) 2023 Vladimir Kidyaev) and stripped down to light-mode UI chrome only; the Markdown rendering layer (`src/markdown/`) is independently authored for this project.
