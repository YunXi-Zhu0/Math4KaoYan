# 考研数学 I 习题整理

使用 LaTeX 整理《张宇基础30讲》的课后习题和《张宇1000题》的各章习题。《张宇基础30讲》共录入 343 道题；《张宇1000题（数学一·试题册）》共录入 1299 道题，其中基础篇 555 题、强化篇 656 题、综合篇 88 题。两份讲义均不含答案或解析。

## 目录

```text
.
├── common/
│   ├── exercises.sty                    # 共用数学排版与 exercise 环境
│   ├── basic30-handout.sty              # 基础30讲的页眉、标题页与留白命令
│   └── thousand-handout.sty             # 1000题的分篇标题、页眉与题目留白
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
│       ├── main.tex                     # 目录与编译入口
│       ├── assets/                      # 原书题图裁片
│       ├── 高等数学/                    # 基础篇与强化篇章节
│       ├── 线性代数/                    # 基础篇与强化篇章节
│       ├── 概率论与数理统计/            # 基础篇与强化篇章节
│       └── 综合篇/                      # 三套模拟卷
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

## 张宇1000题的版式与录入

`handouts/张宇1000题/main.tex` 按基础篇、强化篇、综合篇组织目录；基础篇和强化篇再按高等数学、线性代数、概率论与数理统计分科，综合篇包含三套模拟卷。目录显示各篇、各科、各章题数，总计 71 个章节文件、1299 道题。每篇、每科和每章均有独立标题页，题目页每页最多排两题并预留演算空间。

每章题目位于对应学科的 `chapters/` 目录，使用 `\begin{exercise}{原书题号}` 与 `\end{exercise}`。原题中的坐标图、统计表和几何示意图裁切后存入 `handouts/张宇1000题/assets/`，由章节 TeX 文件引用。样式定义见 `common/thousand-handout.sty`。

## 构建

需要 XeLaTeX 和 latexmk。在仓库根目录运行：

```bash
./scripts/build.sh basic30   # 只构建基础30讲
./scripts/build.sh thousand  # 只构建1000题
./scripts/build.sh all       # 构建两份 PDF
./scripts/build.sh check     # 构建并检查输出存在
```

输出位于 `dist/`。安装了 `make` 时，也可运行对应的 `make basic30`、`make thousand`、`make all` 和 `make check`。
