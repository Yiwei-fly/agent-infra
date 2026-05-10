#!/bin/bash
# Agent 配置备份脚本
# 使用方法: ./backup.sh [destination_dir]
# 默认备份到 ~/agent-infra-backup/$(date +%Y%m%d)

set -euo pipefail

DEST="${1:-$HOME/agent-infra-backup/$(date +%Y%m%d)}"
mkdir -p "$DEST"

echo "=== Agent Infra Backup ==="
echo "备份到: $DEST"
echo ""

# OpenClaw 配置（不含 API Key）
echo "[1/3] 导出配置..."
cp "$HOME/.openclaw/openclaw.json" "$DEST/openclaw.json"
echo "  ✓ openclaw.json"

# Agent 工作目录
echo "[2/3] 导出工作目录..."
WORKSPACE="$HOME/.openclaw/workspace-deepseek"
if [ -d "$WORKSPACE" ]; then
    mkdir -p "$DEST/workspace-deepseek"
    cp "$WORKSPACE"/*.md "$DEST/workspace-deepseek/" 2>/dev/null || true
    cp -r "$WORKSPACE/memory" "$DEST/workspace-deepseek/" 2>/dev/null || true
    echo "  ✓ workspace-deepseek/"
fi

# 共享工作区
SHARED="$HOME/.openclaw/workspace-shared"
if [ -d "$SHARED" ]; then
    cp -r "$SHARED" "$DEST/" 2>/dev/null || true
    echo "  ✓ workspace-shared/"
fi

# Skill 清单（只记清单不复制二进制）
echo "[3/3] 导出 Skill 清单..."
ls "$HOME/.agents/skills/" 2>/dev/null > "$DEST/skills-inventory.txt"
echo "  ✓ $(wc -l < "$DEST/skills-inventory.txt") skills 已记录"

echo ""
echo "=== 备份完成 ==="
echo "总计: $(du -sh "$DEST" | cut -f1)"
