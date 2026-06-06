#!/bin/bash
# 🚀 /ship — 一键安装脚本
# 用法: bash install.sh [global|local]

set -e

MODE=${1:-local}
SKILL_URL="https://raw.githubusercontent.com/play1216/claude-code-ship/main/.claude/commands/ship.md"

echo "🚀 正在安装 /ship — 部署检查官..."
echo ""

if [ "$MODE" = "global" ]; then
    TARGET_DIR="$HOME/.claude/commands"
    echo "📦 安装模式：全局（所有项目可用）"
else
    TARGET_DIR=".claude/commands"
    echo "📦 安装模式：本地（仅当前项目）"
fi

mkdir -p "$TARGET_DIR"

if command -v curl &> /dev/null; then
    curl -sL -o "$TARGET_DIR/ship.md" "$SKILL_URL"
elif command -v wget &> /dev/null; then
    wget -qO "$TARGET_DIR/ship.md" "$SKILL_URL"
else
    echo "❌ 需要 curl 或 wget，请手动安装"
    exit 1
fi

echo ""
echo "✅ 安装完成！"
echo ""
echo "使用方法："
echo "  /ship                 # 检查当前目录"
echo "  /ship my-project/     # 检查指定项目"
echo "  /ship src/            # 只检查源码"
echo ""
echo "🚀 不修完别想跑。"
