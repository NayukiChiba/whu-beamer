# WHU Beamer 维护指南

## 按任务找入口

| 任务 | 先读 | 修改边界 |
| --- | --- | --- |
| 题目、作者、单位、日期、画幅、风格和 Logo | `slide.tex` | 只调整主题选项和元数据即可，保留旧稿兼容 |
| 调整章节 | `slide.tex` 的 `\include`、`pages/chapter1.tex` 至 `chapter4.tex` | 依次是组织方式、公式与图表、计划、定理与代码。`chapter0.tex` 未启用 |
| 文献及结束页 | `ref/ref.bib`、`pages/reference.tex`、`pages/thanks.tex` | 保留 `\supercite` 与 `\printbibliography[heading=none]`，长文献用 `allowframebreaks` |
| 改模板 | `WHU-Beamer.sty` | 查 `\DeclareOptionBeamer`、`\setbeamertemplate`、`\newtcbtheorem` 和 `\lstdefinestyle` |
| 图和代码 | `images/`、`codes/` | 预览图在 `preview/`，不参与排版 |

入口顺序是封面、目录、四章、文献、致谢。`\maketitle` 在帧外会自动创建封面。`\cmd`、`\env` 为入口定义的教学宏，清理示例时先检查调用位置。

## 版式约定

- `slide.tex` 显式指定 `Style=academic,Logo=auto`。学术风用深蓝、浅灰、无校园背景、细线进度。封面题目、元数据和可选 Logo 整体居中，标题内层 minipage 也要居中。无标识时封面不留图片空位，正文不读取校徽。旧稿省略 `Style` 时默认 `whu`，保留校园剪影和樱花。
- `Logo=none` 同时隐藏封面和页眉图片。自选路径在两处等比缩放。`IconColor` 决定页眉明暗和自动校徽，自选图片保持原色。`ThemeColor` 显式覆盖预设。画布只由 `aspectratio=1610` 或 `169` 控制。
- 保持宋体正文、黑体标题、TeX Gyre Termes、Termes Math 与论文示例一致。保留 `serif`、`professionalfonts`、`no-math` 和 `unicode-math` 的 `bold-style=ISO`。普通页眉约 6 mm，页脚含进度条约 5.3 mm。长文字优先提供短题目、短单位和短章节名。
- `\section` 自动生成过渡页，`\section*` 不参与编号目录。目录的 `\inserttocsectionnumber` 与 `\inserttocsubsectionnumber` 形成 1、2、2.1 这样的层级。`\inserttableofcontent` 依赖 `.toc` 和 `.aux` 的 `\whu@toccount`。保留选项拼写 `ContentMuticols`，双栏按章切分，不能拆散小节。
- `defn`、`theo`、`coro`、`exm` 接收标题和标签后缀。代码帧中含逐字内容时用 `[fragile]`。`markdown` 控制底色、间距和语法高亮，`customc`、`customasm` 复用它。同步检查内嵌和外部代码。
- 代码与行内 `\texttt` 的等宽字体按 Menlo、Source Code Pro、默认等宽字体的顺序选择。用户可以在 `slide.tex` 内用 `\setmonofont` 覆盖。更改时检查第 10、14、19 页的命令、混排代码和缩进。
- macOS 通过 `scripts/biber-macos.sh` 正常调用 Biber。遇到特定 lipo 报错才在 `build/` 提取临时原生副本。其他报错需按原始原因诊断。

## 构建和交付

这是独立 Git 仓库。先看 `git status --short` 和目标文件的已有改动。路径相对于本仓库根目录，源文件用 UTF-8。用户使用说明和可编译短例在 [README.md](README.md)。

```sh
latexmk slide.tex
grep -nE '(^!|Error:|Missing character|Font Warning|Overfull|undefined|multiply defined)' build/slide.log
git diff --check
git status --short -uall
```

- `.latexmkrc` 设置 XeLaTeX、输出目录和 `build/pages/`。默认文献工具是 Biber。无参数 `latexmk` 等价于编译默认入口。类、主题或依赖变化后用 `latexmk -g`，以最后一轮日志为准。`grep` 无匹配时退出码为 1。
- VS Code 读取 `.vscode/settings.json`。保持编辑器输出和终端一致。新建子文件时可加 `% !TeX root = ../slide.tex`。若增加多层 `\include` 目录，同步创建对应辅助目录。
- `build/` 只跟踪 `build/slide.pdf`。日志、章节辅助文件、缓存、临时测试 PDF 均应被忽略。用 `git check-ignore build/pages/chapter1.aux build/test.pdf` 验证，勿强制暂存整个目录。保留插图和源 PDF。
- 修改主题或示例后，使用默认入口重新生成预览。检查敏感信息与页面效果。其他配置在独立副本测试，避免覆盖默认 PDF。未要求发布预览时，留意重编带来的二进制差异。
- 不随仓库分发字体。缺字先核对日志中的字体文件与 README 的 `kpsewhich` 检查项。变更公开命令或依赖时，更新说明，并将 README 第一个完整 LaTeX 代码块另存到副本的 `quickstart.tex`，运行 `latexmk quickstart.tex`。
- 需要提交时按构建、功能、文档和预览拆分，使用 Conventional Commits 标题和中文正文。报告实际执行的测试、未覆盖分支和剩余警告。

## 视觉回归

1. 默认示例目前为 22 个 PDF 页面、21 帧。`\pause` 产生额外页面。检查 `build/slide.blg` 是否有 Biber 错误和未解析键。
2. 查看第 2 页目录、公式、分栏、代码、参考文献和最后一页。检查 2.1 至 2.3 与标题的缩进、细页眉、进度条和段落换行。
3. 变更主题时覆盖 16∶10 单栏、16∶9 双栏、武大自动校徽、隐藏校徽、自选图片和无 `Style` 的旧调用。通用风应能在没有校徽及校园背景的副本里编译。
4. 公共外观改变后从最终 PDF 重绘 README 对应的 JPEG。先核实页码。`whu-preview.jpeg` 和 `whusakura.jpeg` 分别展示校园封面和粉色双栏目录。
