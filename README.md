# 考研数学 I 习题整理

使用 LaTeX 整理《张宇基础30讲》的课后习题和《张宇1000题》的各章习题。目前《张宇基础30讲》已录入高等数学第 1–18 讲 181 道题、线性代数第 1–6 讲 76 道题、概率论与数理统计第 1–6 讲 86 道题，共 343 道题。《张宇1000题》仍是待录入框架。题目不含答案或解析。

## 目录

```text
.
├── common/
│   ├── exercises.sty                    # 共用数学排版与 exercise 环境
│   └── basic30-handout.sty              # 基础30讲的页眉、标题页与留白命令
├── handouts/
│   ├── 张宇基础30讲(课后习题)/
│   │   ├── main.tex                     # 目录与编译入口
│   │   ├── assets/                      # 题目需要的图片
│   │   ├── 高等数学/
│   │   │   ├── content.tex              # 按讲次顺序引入文件
│   │   │   └── chapters/                # 第01讲.tex 至第18讲.tex
│   │   ├── 线性代数/                 # 第01讲.tex 至第06讲.tex
│   │   └── 概率论与数理统计/         # 第01讲.tex 至第06讲.tex
│   └── 张宇1000题/
├── skills/math-exercise-screenshots/    # 后续截图录入 skill
├── scripts/build.sh                     # 构建入口
├── build/                               # 临时编译文件
└── dist/                                # 输出 PDF
```

## 基础30讲的版式与录入

`main.tex` 先显示独立封面，居中排版黑色的“张宇基础30讲”“2027”“基础习题精练”，然后显示目录。每讲以 `\LectureTitlePage{学科}{第N讲}{讲次标题}{题数}` 开始，学科名、讲次和原书标题显示在独立标题页；目录中的讲次标题后标注「N题」，并列出各学科及全书总题数。题目从下一页开始。每题使用 `\begin{exercise}{原书题号}` 与 `\end{exercise}`；每页最多两题，第一题后写 `\lfive\lfive` 留出答题空间，第二题后写 `\newpage`。讲次以单题结束时，也在该题后留白并换页。

封面三行文字均为黑色。内页沿用原有配色：页眉左侧绿色文字显示当前讲次，右侧作者名和右下角页码为青色，讲次标题为紫色；顶部有分割线。不使用页眉页脚背景图，也不显示“基础习题精炼”小标题。样式定义见 `common/basic30-handout.sty`。

新增讲次时，在对应学科的 `chapters/` 下建立 `第NN讲.tex`，再按顺序加入该学科的 `content.tex`。若题目需要配图，将图片放在本题集的 `assets/` 中并从 TeX 引用。

后续提供题目截图并要求继续录入时，按 [截图录入 skill](skills/math-exercise-screenshots/SKILL.md) 使用 `/home/yunxi-zhu/projects/MathFormula2Tex` 转写、拆分讲次并校验。调用阿里 API 需要可用的国内代理；API Key 由转换项目的 `.env` 读取。

《张宇1000题》仍使用其现有的 `\chapter{标题}` 章节结构和共用 `exercise` 环境。

## 构建

需要 XeLaTeX 和 latexmk。在仓库根目录运行：

```bash
./scripts/build.sh basic30   # 只构建基础30讲
./scripts/build.sh thousand  # 只构建1000题
./scripts/build.sh all       # 构建两份 PDF
./scripts/build.sh check     # 构建并检查输出存在
```

输出位于 `dist/`。安装了 `make` 时，也可运行对应的 `make basic30`、`make thousand`、`make all` 和 `make check`。
