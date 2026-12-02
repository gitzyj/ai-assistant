#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target_root="${CODEX_HOME:-$HOME/.codex}/skills"
skills=(
  'dev-steward'
  'product-analyst'
  'product-designer'
  'dev-engineer'
  'dev-reviewer'
  'qa-verifier'
)

mkdir -p "$target_root"

for skill in "${skills[@]}"; do
  source_path="$repo_root/skills/$skill"
  target_path="$target_root/$skill"

  if [[ ! -f "$source_path/SKILL.md" ]]; then
    printf '缺少技能入口文件：%s\n' "$source_path/SKILL.md" >&2
    exit 1
  fi

  if [[ -L "$target_path" && "$(readlink "$target_path")" == "$source_path" ]]; then
    printf '已安装：%s\n' "$skill"
    continue
  fi

  if [[ -e "$target_path" || -L "$target_path" ]]; then
    printf '拒绝覆盖已有路径：%s\n' "$target_path" >&2
    exit 1
  fi

  ln -s "$source_path" "$target_path"
  printf '安装完成：%s -> %s\n' "$skill" "$source_path"
done

printf '请新建 Codex 聊天以重新加载已安装的技能。\n'

