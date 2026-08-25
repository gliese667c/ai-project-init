#!/usr/bin/env bash
set -euo pipefail

# ai-project-init 安装脚本
#
# 用法:
#   ./install.sh                    # 安装到 $PREFIX（默认 ~/.local/bin）
#   PREFIX=/usr/local/bin ./install.sh
#   ./install.sh uninstall          # 卸载
#   ./install.sh -h                 # 帮助

VERSION="1.0.0"
PREFIX="${PREFIX:-$HOME/.local/bin}"

die() { echo "install.sh: $*" >&2; exit 1; }

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/ai-project-init"
[[ -f "$SRC" ]] || die "找不到 $SRC"

case "${1:-}" in
  uninstall)
    rm -f "$PREFIX/ai-project-init"
    echo "已卸载: $PREFIX/ai-project-init"
    exit 0
    ;;
  -h|--help)
    echo "用法: ./install.sh [uninstall]"
    echo "默认安装到 \$PREFIX（默认 \$HOME/.local/bin），可用环境变量 PREFIX 覆盖"
    exit 0
    ;;
esac

mkdir -p "$PREFIX"
install -m 0755 "$SRC" "$PREFIX/ai-project-init"
echo "已安装: $PREFIX/ai-project-init (v$VERSION)"

case ":$PATH:" in
  *":$PREFIX:"*) ;;
  *) echo "提示: $PREFIX 不在 PATH，可执行: export PATH=\"$PREFIX:\$PATH\"" ;;
esac
