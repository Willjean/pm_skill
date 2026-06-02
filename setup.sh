#!/usr/bin/env bash
# 在「新电脑」上运行：把本仓库的 skill 与设计文档软链到 Cursor / 项目所需的固定位置。
# 用法： bash setup.sh
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local target="$1" linkpath="$2"
  mkdir -p "$(dirname "$linkpath")"
  if [ -e "$linkpath" ] && [ ! -L "$linkpath" ]; then
    mv "$linkpath" "$linkpath.bak.$(date +%s)"
    echo "已备份原有：$linkpath -> *.bak.*"
  fi
  ln -sfn "$target" "$linkpath"
  echo "✓ $linkpath -> $target"
}

# 1) 全局 Skill
link "$REPO/skills/tcl-design-system" "$HOME/.cursor/skills/tcl-design-system"

# 2) 设计文档（被 skill / 规则按绝对路径引用，路径须与主机一致）
link "$REPO/design-system" "$HOME/Documents/02TCL光伏/05运营平台/06AItool/01design-system"

echo
echo "完成。重启 Cursor 后，做 UI/前端/原型 时会自动加载 tcl-design-system 技能。"
