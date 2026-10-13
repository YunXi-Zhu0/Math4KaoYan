#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

build_document() {
  local target=$1
  local source_dir=$2
  local output=$3
  local output_dir="$repo_root/build/$target"
  mkdir -p "$output_dir" "$repo_root/dist"
  (
    cd "$repo_root/$source_dir"
    TEXINPUTS="$repo_root/common//:" \
      latexmk -r "$repo_root/.latexmkrc" -xelatex -halt-on-error \
      -outdir="$output_dir" -jobname="$target" main.tex
  )
  cp "$output_dir/$target.pdf" "$repo_root/dist/$output"
}

command=${1:-all}
case "$command" in
  all)
    "$0" basic30
    "$0" thousand
    ;;
  basic30)
    build_document basic30 'handouts/张宇基础30讲(基础习题精练)' '张宇基础30讲-基础习题精练.pdf'
    ;;
  thousand)
    build_document thousand 'handouts/张宇1000题' '张宇1000题.pdf'
    ;;
  check)
    "$0" all
    test -s "$repo_root/dist/张宇基础30讲-课后习题.pdf"
    test -s "$repo_root/dist/张宇1000题.pdf"
    printf 'build checks passed\n'
    ;;
  clean)
    rm -rf "$repo_root/build" "$repo_root/dist"
    ;;
  *)
    printf 'unknown build target: %s\n' "$command" >&2
    exit 2
    ;;
esac
