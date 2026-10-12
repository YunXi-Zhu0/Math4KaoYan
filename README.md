# 考研数学 I 习题整理

使用 LaTeX 整理《张宇基础30讲》的课后习题和《张宇1000题》的各章习题。本仓库目前只有框架，没有录入具体题目或解答。

## 目录

```text
.
├── common/exercises.sty                 # 共用排版与题目环境
├── handouts/
│   ├── 张宇基础30讲(课后习题)/
│   │   ├── main.tex                     # 编译入口
│   │   ├── assets/                      # 统一存放本题集图片
│   │   ├── 高等数学/
│   │   │   ├── content.tex              # 本学科章节清单
│   │   │   └── chapters/                # 第1讲、第2讲……
│   │   ├── 线性代数/                     # 同样的结构
│   │   └── 概率论与数理统计/             # 同样的结构
│   └── 张宇1000题/                       # 同样的学科与图片结构
├── scripts/build.sh                     # 构建入口
├── build/                               # 临时编译文件
└── dist/                                # 输出 PDF
```

## 录入题目

1. 在对应题集的 `学科/chapters/` 中为每讲或每章建立一个 `.tex` 文件，文件以 `\chapter{标题}` 开头。
2. 在该学科的 `content.tex` 中按原书顺序加入 `\input{学科/chapters/文件名}`。
3. 每题用 `\begin{exercise}{原书题号}` 与 `\end{exercise}` 包裹，保留原书题号。
4. 图片统一放在对应题集的 `assets/` 中，在章节文件里引用。

具体讲次、章节标题与数量以实际使用的版本为准；当前没有预填可能不准确的目录。

## 构建

需要 XeLaTeX 和 latexmk。在仓库根目录运行：

```bash
make all          # 构建两份 PDF
make basic30      # 只构建基础30讲
make thousand     # 只构建1000题
make check        # 构建并检查输出存在
make clean        # 清理编译产物
```

输出位于 `dist/`。也可直接执行 `./scripts/build.sh all`。
