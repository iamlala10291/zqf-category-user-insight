#!/usr/bin/env bash
# 醉清风「看用户」品类洞察 Skill —— macOS / Linux 一键安装脚本
# 功能：将当前目录安装到本机 ~/.agents/skills/ 与 ~/.claude/skills/（如存在）

set -euo pipefail

SKILL_NAME="zqf-category-user-insight"
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"

# 安装到单个目标目录的辅助函数
install_to_root() {
  local root_dir="$1"
  local target_dir="$root_dir/$SKILL_NAME"
  mkdir -p "$root_dir"
  rm -rf "$target_dir"
  mkdir -p "$target_dir"
  cp -R "$SRC_DIR/SKILL.md" "$SRC_DIR/README.md" "$SRC_DIR/README_客服伙伴试用指南.md" "$SRC_DIR/references" "$SRC_DIR/assets" "$target_dir/"
  echo "已安装到：$target_dir"
}

install_to_root "$HOME/.agents/skills"

if [[ -d "$HOME/.claude" ]]; then
  install_to_root "$HOME/.claude/skills"
fi

echo "安装完成！重启 AI 工具会话即可自动识别 $SKILL_NAME。"
