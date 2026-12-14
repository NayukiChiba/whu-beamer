# WHU Beamer 学术汇报模板

适用于组会、学术报告与论文答辩。默认使用 16∶10 画布、深蓝标题、浅灰页眉和细线进度条，无校徽和校园背景。中英文正文与公式沿用 WHU 学位论文示例的字体组合。只需在 [slide.tex](slide.tex) 中调整 `Style` 和 `Logo`，即可换回武大风格或使用自选标识。

[查看完整示例 PDF](build/slide.pdf) · [快速开始](#快速开始) · [安装与字体](#字体与-macos-环境) · [文件地图](#文件地图) · [封面与主题](#封面与主题) · [目录与章节](#目录与章节) · [内容排版](#内容排版) · [参考文献](#参考文献) · [验收与排错](#验收与排错) · [预览](#预览)

![默认主题封面](preview/cover-preview.jpeg)

## 快速开始

在 Mac 上安装 MacTeX 后，打开终端，进入包含 `slide.tex` 的目录。第一次先编译原样示例，确认环境可用。

```sh
latexmk
open build/slide.pdf
```

[build/slide.pdf](build/slide.pdf) 同时是本地输出和 Git 跟踪的公开预览。发布前核对实际内容，其他构建产物均被忽略。

默认示例有 4 个编号章节。封面后是目录，末尾是参考文献和致谢。演示时直接打开 `build/slide.pdf` 全屏放映即可。

**把示例换成自己的报告**

1. 在 [slide.tex](slide.tex) 修改标题、作者、单位、日期。先保留导言区的 `\cmd` 和 `\env`，部分示例页会用到它们。
2. 在 `pages/` 下创建 `methods.tex` 等章节文件。用 `\include{pages/methods}` 替换不需要的章节引入行。每个文件从 `\section` 或 `frame` 开始。
3. 替换图、表、数据和引用。检查 [致谢页](pages/thanks.tex) 中的结束语。没有参考文献时，可同时移除正文引用和 `\include{pages/reference}`。
4. 运行 `latexmk`，依次核对目录、页脚、动画顺序和投影画幅。

### 可独立编译的最小报告

以下内容可另存为根目录的 `quickstart.tex`，运行 `latexmk quickstart.tex`，打开 `build/quickstart.pdf`。它复用本仓库的主题、图片和文献。后续片段按各节说明放入对应位置。

```latex
\documentclass[aspectratio=1610]{beamer}
\usepackage[Style=academic,Logo=auto,ContentMuticols=false]{WHU-Beamer}
\title[图表示学习]{图表示学习中的注意力机制}
\subtitle{课题组文献汇报}
\author[张三]{张三}
\institute[计算机科学系]{计算机科学系}
\date{\today}
\begin{document}
\maketitle
\begin{frame}{目录}
  \inserttableofcontent
\end{frame}
\section{研究问题}
\begin{frame}{如何度量邻居的重要性}
  图上的注意力模型可以为邻居分配不同权重。\supercite{lee2019attention}
\end{frame}
\section{方法}
\begin{frame}{加权聚合}
  \[
    \symbf{h}_i = \sum_{j\in\mathcal{N}(i)} \alpha_{ij}\symbf{x}_j
  \]
\end{frame}
\input{pages/reference}
\input{pages/thanks}
\end{document}
```

## 字体与 macOS 环境

项目通过 TeX 发行版加载字体，仓库不附带字体文件。建议安装 [MacTeX](https://www.tug.org/mactex/) 并使用 XeLaTeX。使用完整的 TeX Live 或 MacTeX 时通常无需将字体另行安装到系统字体册。

| 用途 | 默认字体 | TeX Live 包 |
| --- | --- | --- |
| 中文正文、标题、楷体和仿宋 | FandolSong、FandolHei、FandolKai、FandolFang | [fandol](https://ctan.org/pkg/fandol) |
| 英文正文、数字及粗斜体 | TeX Gyre Termes | [tex-gyre](https://ctan.org/pkg/tex-gyre) |
| 数学公式 | TeX Gyre Termes Math | [tex-gyre-math](https://ctan.org/pkg/tex-gyre-math)、[unicode-math](https://ctan.org/pkg/unicode-math) |

在终端检查编译工具和主要字库。每一项都应返回路径。

```sh
command -v latexmk xelatex biber
kpsewhich FandolSong-Regular.otf
kpsewhich FandolHei-Bold.otf
kpsewhich texgyretermes-regular.otf
kpsewhich texgyretermes-math.otf
```

若 macOS 找不到编译工具，确认 `/Library/TeX/texbin` 位于 `PATH` 中，重新打开终端和编辑器。若某个字体检查没有输出，可通过 TeX Live Utility 安装表中的对应包。使用系统级 MacTeX 且需要管理员权限时，也可执行以下命令。

```sh
sudo /Library/TeX/texbin/tlmgr install fandol tex-gyre tex-gyre-math unicode-math
```

安装后在项目根目录运行 `latexmk -g`。若正文中的少数字仍然空缺，在日志中搜索 `Missing character`，检查相应字体是否收录了这些字。

### 终端与 VS Code

以包含 `slide.tex` 和 [`.latexmkrc`](.latexmkrc) 的文件夹为根目录。复制项目时带上隐藏文件。所有源文件使用 UTF-8，图片和文献路径相对于根目录，文件名大小写应保持一致。

| 操作 | 在根目录运行 |
| --- | --- |
| 编译默认入口 | `latexmk` 或 `latexmk slide.tex` |
| 保存后自动更新，按 Control + C 结束 | `latexmk -pvc slide.tex` |
| 更改宏包或字体后强制重编 | `latexmk -g slide.tex` |
| 清理常见辅助文件并保留 PDF | `latexmk -c slide.tex` |
| 在 Mac 上打开成品 | `open build/slide.pdf` |

1. 在 VS Code 打开整个项目文件夹，安装 LaTeX Workshop。打开 [`slide.tex`](slide.tex)，从命令面板选择 “LaTeX Workshop: Build with recipe”，使用 `latexmk (XeLaTeX)`。
2. [工作区设置](.vscode/settings.json) 指向 `build/`。从子文件编译时，可在 `pages/` 下的文件首行加 `% !TeX root = ../slide.tex`。如果找不到 `latexmk`，先在编辑器内置终端核对 `command -v latexmk`。
3. 编译结束后打开 PDF 预览。开启了 SyncTeX，可在源码与 PDF 间定位。若另有自动构建工具，避免它与 `latexmk -pvc` 同时写入同一输出目录。

`build/slide.log` 是排版日志，`build/slide.blg` 是处理文献时的日志，`build/pages/` 保存分章辅助文件。[Git 忽略规则](.gitignore) 只放行指定的 PDF 预览，排除其他构建文件。需要交源文件时可省去这个目录，保留模板、正文、资源和构建配置。

本主题需要 `beamer`、`ctex`、`biblatex`、Biber、`tcolorbox`、`listings`、TikZ 和 `cncolours` 等。精简发行版缺包时，先用 `kpsewhich cncolours.sty` 一类命令定位。可用 `tlmgr search --global --file '/cncolours.sty'` 查询提供该文件的包，再安装查询结果中的包名。

## 文件地图

| 要做的事 | 文件 | 说明 |
| --- | --- | --- |
| 改题目、画幅、增删章节 | [slide.tex](slide.tex) | 整份报告的入口 |
| 改全局字体、颜色和版面 | [WHU-Beamer.sty](WHU-Beamer.sty) | 主题、目录、进度条、代码与定理样式 |
| 查正文实例 | [概览](pages/chapter1.tex)、[公式图表](pages/chapter2.tex)、[计划表](pages/chapter3.tex)、[定理与代码](pages/chapter4.tex) | `pages/chapter0.tex` 未被默认入口加载 |
| 改文献和结束页 | [ref/ref.bib](ref/ref.bib)、[参考文献](pages/reference.tex)、[致谢](pages/thanks.tex) | 文献数据与显示位置分别维护 |
| 放资源 | [images/](images/)、[codes/](codes/) | 校徽、背景、论文插图和外部源码 |
| 维护项目 | [AGENTS.md](AGENTS.md)、[scripts/](scripts/)、[preview/](preview/) | AI 工作指引、构建脚本和 README 截图 |

## 封面与主题

在 `slide.tex` 顶部的 `\usepackage[...]{WHU-Beamer}` 中选择风格与 Logo。保留一个主题加载命令即可。

| 希望得到的效果 | 选项组合 |
| --- | --- |
| 默认通用学术风，无标识 | `Style=academic,Logo=auto` |
| 通用风格配自己的标识 | `Style=academic,Logo=images/my-logo.pdf` |
| 武大深青色、自动校徽、校园背景与樱花进度 | `Style=whu,Logo=auto` |
| 保留校园背景，去掉校徽 | `Style=whu,Logo=none` |
| 武大风格配深色自选标识 | `Style=whu,Logo=images/my-logo.png,IconColor=dark` |

封面的题目、副标题、作者、单位与日期沿同一条中轴线居中。可选 Logo 位于标题上方，隐藏后不占位置。长题目可在语义边界用 `\\` 分成两行，并用 `\title[短标题]{完整题目}` 为页眉保留短标题。

自选图片放在 `images/`，可选 PDF、PNG、JPG。路径相对于项目根目录，建议文件名不含空格或逗号。封面与普通页页眉会等比缩放同一文件，封面最高 10 mm，页眉最高 4.2 mm。图片周围留白较多时先裁去空白。`Logo=none` 同时隐藏两个位置。`Logo=auto` 在通用风格下无需任何学校标识资源。作者、单位和题目仍由 `\author`、`\institute` 和 `\title` 独立控制。

旧稿若没有 `Style` 选项，主题沿用武大风格。用下面两行替换 `slide.tex` 开头的对应两行，即可得到宽屏、浅色页眉、深色校徽和双栏目录。

```latex
\documentclass[aspectratio=169]{beamer}
\usepackage[Style=whu,Logo=auto,ThemeColor=whusakura,IconColor=dark,ContentMuticols=true]{WHU-Beamer}
```

| 位置 | 设置 | 作用 |
| --- | --- | --- |
| 文档类 | `aspectratio=1610` 或 `169` | 16∶10 或 16∶9，主题按实际画布选择背景 |
| 主题 | `ThemeColor` | 可覆盖主色，通用风默认 `academicblue`，武大风默认 `whucyan`。还可选 `whusakura`、`thupurple`、`scured`、`scublue`、`scugreen`、`scuyellow`、`scugrey` |
| 主题 | `IconColor=light` 或 `dark` | `light` 使用深色页眉，`dark` 使用浅色页眉。自动校徽会配套切换，自选图片保持原色 |
| 主题 | `ContentMuticols=false` 或 `true` | 单栏或双栏，选项名保留原有拼写 `Muticols` |

旧稿中的 `AspectRatio` 可移除。`BlockDisplay`、`LanguageMode`、`ColorDisplay` 仅保留旧接口，当前没有独立的版面效果。

- `\title[短题目]{完整题目}` 在封面展示完整题目，章节页和无章节时的页眉使用短题目。`\subtitle{...}` 可省略。`\date{2026 年 12 月}` 可替换动态日期。
- `\author[张三等]{张三、李四}` 和 `\institute[武汉大学]{武汉大学计算机学院}` 的短形式显示在页脚，封面和默认致谢页显示完整形式。
- `\maketitle` 放在 `\begin{document}` 后会自行创建封面。普通内容使用 `frame`。自定义无页眉页脚的过渡页可用 `\begin{frame}[plain]`。
- 页眉高约 6 mm，进度条与页脚合计约 5.3 mm。页脚默认显示“当前帧 / 总帧数”。在导言区写 `\setframeofframes{of}` 可更换分隔符。`plain` 隐藏页眉页脚，仍可计入帧数。

## 目录与章节

`\inserttableofcontent` 放在目录帧内。它读取前一轮编译产生的目录和章节计数。新增、删减或重排章节后，让 `latexmk` 结束再查看。不要手填章节编号。

```latex
\section[实验]{实验设计与结果分析}
\subsection[数据]{数据来源与预处理}
\begin{frame}{采样与划分}
  \framesubtitle{训练集与测试集分开处理}
  \begin{itemize}
    \item 按时间划分样本。
    \pause
    \item 仅从训练集估计标准化参数。
  \end{itemize}
\end{frame}
```

- 普通 `\section` 自动生成带编号的章节过渡页。方括号里的短标题用于页眉，花括号里的完整标题进入目录。`\subsection` 显示在所属章节下。`\section*{参考文献}` 不生成编号过渡页，也不占目录条目。
- 章按 `1、2、3、4` 编号，小节显示所属章号，如 `2.1、2.2、2.3`。两级编号列均宽 10 mm，章项前留 3 mm，小节前留 1 mm。双栏按章节数平分，奇数章时左栏多一章。章和所属小节一起移动，少于两章时使用单栏。
- 单章小节过多时，可把目录帧内的命令换成 `\tableofcontents[hideallsubsections]`。也可用两张帧分别写 `\tableofcontents[sections={1-3}]` 和 `\tableofcontents[sections={4-}]`，手动控制范围。
- `\pause` 会生成下一张 PDF 页面，仍属于同一帧。逐条显示还可用 `\item<2->`，占位显示用 `\uncover<2->{...}`，仅在指定步骤排版用 `\only<2>{...}`。

## 内容排版

### 中英文、公式与定理

正文使用宋体和 TeX Gyre Termes，中文标题用黑体。`professionalfonts` 保留 `unicode-math` 的数学字母设置，`bold-style=ISO` 与学位论文示例一致。用 `\symbf{x}` 表示粗体向量、`\mathbb{R}` 表示实数集。多行推导可在 `\[ ... \]` 中使用 `aligned`。

```latex
\begin{frame}{投影长度的上界}
  \begin{theo}{柯西不等式}{cauchy}
    对于 $\symbf{x},\symbf{y}\in\mathbb{R}^n$，
    \[
      |\symbf{x}^{\mathsf T}\symbf{y}|
      \leq \|\symbf{x}\|_2\,\|\symbf{y}\|_2 .
    \]
  \end{theo}
  由定理~\ref{theo:cauchy} 可得到投影长度的上界。
\end{frame}
```

四类方框均接收 `{标题}{标签后缀}`，按章节编号。定义 `defn`、定理 `theo`、推论 `coro`、例子 `exm` 对应的引用前缀依次为 `defn:`、`theo:`、`cor:`、`eg:`。无编号的内容框可用 `\begin{block}{结论} ... \end{block}`。

### 图片、分栏和三线表

```latex
\begin{frame}{按键与频率}
  \begin{columns}[T,onlytextwidth]
    \begin{column}{.46\textwidth}
      \begin{figure}
        \centering
        \includegraphics[width=.85\linewidth]{images/dtmf.pdf}
        \caption{按键布局}\label{fig:keys}
      \end{figure}
    \end{column}
    \begin{column}{.50\textwidth}
      图~\ref{fig:keys} 中每个按键对应两个频率。
      \begin{table}
        \centering
        \begin{tabular}{crr}
          \toprule
          按键 & 行频率 & 列频率 \\
          \midrule
          5 & 770 & 1336 \\
          \bottomrule
        \end{tabular}
        \caption{频率（Hz）}
      \end{table}
    \end{column}
  \end{columns}
\end{frame}
```

列宽之和小于正文宽度可给栏间留白。在栏内按 `\linewidth` 缩放，纵向偏高时再指定 `height=.48\textheight,keepaspectratio`。图表中的英文、单位和刻度应在全屏放映时仍可辨认。

### 代码与算法

代码块、行内 `\texttt` 和文件名优先使用 macOS 的 Menlo。找不到 Menlo 时，主题会尝试 TeX Live 的 Source Code Pro，再回退到 LaTeX 默认等宽字体。可运行 `kpsewhich SourceCodePro-Regular.otf` 检查第二种字体。项目无需下载或提交字体文件。

要指定其他等宽字体，取消 `slide.tex` 顶部 `\setmonofont{Menlo}[Scale=.96]` 的注释，把 `Menlo` 换成已安装的字体族名。`Scale` 控制相对字号，切换后检查最长的一行和左右分栏。显式指定字体会覆盖自动选择。

```latex
\begin{frame}[fragile]{计算平方}
\begin{lstlisting}[language=Python]
def square(x):
    return x * x
\end{lstlisting}
\end{frame}
```

`lstlisting` 和 `\lstinputlisting` 共用 Markdown 风格的浅灰背景、细边框、等宽字体与语法高亮，默认隐藏行号。用 `language=Python`、`language=C` 或 `language=TeX` 指明语言。若需逐行讲解，可加 `numbers=left,numberstyle=\tiny,xleftmargin=2em`。直接写 LaTeX 的 `lstlisting` 环境，Markdown 的三个反引号不会被识别为代码块。

逐字内容所在帧使用 `[fragile]`，结束标记 `\end{frame}` 单独占一行。读取外部代码时可在帧内使用以下任一写法。

- `\includecode[c]{codes/hello.c}` 读取 C 文件并显示路径。汇编样式为 `customasm`，对应 `\includecode[asm]{...}`。
- `\lstinputlisting[language=Python,firstline=1,lastline=8]{codes/test.py}` 只显示指定范围。长代码可分帧展示。
- 伪代码使用主题已加载的 `algorithm` 和 `algorithmic`。在 `frame` 中用 `\begin{algorithm}[H]` 固定位置，内层 `\begin{algorithmic}[1]` 开启行号，步骤用 `\STATE`。

## 参考文献

1. 将条目加入 [ref/ref.bib](ref/ref.bib)，为每条文献指定唯一键。项目已经加载该文件，新增其他库可在导言区写 `\addbibresource{ref/extra.bib}`。
2. 正文使用 `\supercite{lee2019attention}` 或 `\supercite{WHU-Beamer,lee2019attention}`。主题采用 `biblatex` 的 `numeric-comp` 和 `sorting=none`，按引用次序编号。需要正文行内引用时使用 `\cite{...}`。
3. 保留 [pages/reference.tex](pages/reference.tex) 中的 `[allowframebreaks]` 与 `\printbibliography[heading=none]`。长列表会自动续页。默认仅显示已引用条目。
4. 运行 `latexmk`。它会调用 Biber 并重新排版。文献异常先检查 `build/slide.blg` 和 `build/slide.bcf`。避免在当前项目中混用 BibTeX 的 `\bibliographystyle`。

部分 MacTeX 环境运行 `biber --version` 会报 `extracting arm64 binary with lipo failed`。本项目的 [macOS 脚本](scripts/biber-macos.sh) 优先调用系统 Biber，只有匹配相应的架构提取错误时，才在 `build/` 中临时提取并运行原生副本，退出时清理。无需替换系统文件。若提示 `biber: command not found`，请先安装 Biber 并检查路径。

## 验收与排错

在项目根目录运行以下命令。第一条应成功结束，第二条会列出值得复查的行，匹配不到时 `grep` 返回 1 属于正常现象。

```sh
latexmk -g slide.tex
grep -nE '(^!|Error:|Missing character|Font Warning|Overfull|undefined|multiply defined)' build/slide.log
```

先处理日志中最早的报错。`file.tex:行号` 指向附近的源码。`Overfull \hbox` 表示内容横向越界，`Overfull \vbox` 表示纵向越界。遇到 `??` 时，检查 `\label` 和 `\ref` 的拼写、文献键以及 `build/slide.blg`，修正后让 `latexmk` 跑完全部轮次。

| 现象 | 处理 |
| --- | --- |
| 编译后根目录多出 PDF | 进入 `slide.tex` 所在目录运行 `latexmk`，检查隐藏配置与编辑器配方 |
| 目录只有一栏或缺章 | 检查 `ContentMuticols` 拼写、实际编号章数、`build/slide.toc` 和 `build/slide.aux`，再重编 |
| 标题与校徽重叠 | 给题目、章名、小节名提供更短的可选参数 |
| 数学字形变回无衬线 | 检查字体文件、主题加载顺序和导言区重复设置的字体包 |
| 代码帧报错或丢失内容 | 加 `fragile`，检查结束行和外部文件路径 |
| PDF 页数比页脚帧数多 | 查看 `\pause` 和叠加指令。默认示例为 22 页、21 帧 |

放映前在目标画幅下查看封面、最长标题、目录两栏首行、最宽公式与表格、代码末行、文献续页和致谢页。测试翻页时，确认每次停顿都符合讲解顺序。

## 预览

| 目录 | 章节过渡 |
| --- | --- |
| ![目录](preview/contents-preview.jpeg) | ![章节](preview/section-preview.jpeg) |
| ![公式](preview/equations-preview.jpeg) | ![定理](preview/theorems-preview.jpeg) |
| ![代码](preview/codes-preview.jpeg) | ![图形](preview/figures-preview.jpeg) |
| ![参考文献](preview/reference-preview.jpeg) | ![致谢](preview/thanks-preview.jpeg) |

| 武大风格 | 武大风格的樱花粉配色 |
| --- | --- |
| ![武大封面](preview/whu-preview.jpeg) | ![樱花粉双栏目录](preview/whusakura.jpeg) |

## 致谢

本项目参考了以下主题。
- [四川大学Beamer模板](https://github.com/FvNCCR228/SCU_Beamer_Slide-demo)
- [清华大学Beamer模板](https://github.com/tuna/THU-Beamer-Theme/)
- [武汉大学主题Beamer模板](https://github.com/T0nyX1ang/WHU-BeamerTemplate/tree/v1.4.0)「特别感谢」从中移植了🌸进度条。
