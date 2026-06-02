#!/bin/bash

PROJECT_DIR="/Users/dasheng/Desktop/电商Brain/02-运营店铺"
KB_DIR="/Users/dasheng/Desktop/电商Brain-AI-Knowledge"
LOG_FILE="$KB_DIR/logs/manual_sync.log"

mkdir -p "$KB_DIR/logs"

TIMESTAMP="$(date '+%Y-%m-%d %H:%M:%S')"
SYNC_OK=0
VALIDATE_OK=0

# ── 终端显示头部 ──────────────────────────────────────────────
echo ""
echo "======================================"
echo "  AI Knowledge Base 手动同步"
echo "  时间：$TIMESTAMP"
echo "======================================"
echo ""

# ── 追加写入日志的辅助函数 ────────────────────────────────────
log() {
  echo "$1"
  echo "$1" >> "$LOG_FILE"
}

# ── 日志分隔符 ────────────────────────────────────────────────
{
  echo ""
  echo "========== 手动同步开始 $TIMESTAMP =========="
  echo "  项目目录：$PROJECT_DIR"
  echo "  知识库目录：$KB_DIR"
} >> "$LOG_FILE"

# ── 进入项目目录 ──────────────────────────────────────────────
if [ ! -d "$PROJECT_DIR" ]; then
  log "❌ 错误：找不到项目目录 $PROJECT_DIR"
  echo "" >> "$LOG_FILE"
  echo "  请确认路径是否正确，或项目是否已移动。"
  echo ""
  read -n 1 -s -r -p "按任意键关闭窗口..."
  exit 1
fi

cd "$PROJECT_DIR"

# ── 步骤一：同步知识库 ────────────────────────────────────────
echo "【步骤 1/2】正在同步知识库..."
echo ""
echo "--- sync 输出 ---" >> "$LOG_FILE"

python3 scripts/sync_ai_knowledge_base.py 2>&1 | tee -a "$LOG_FILE"
SYNC_OK=${PIPESTATUS[0]}

echo "" >> "$LOG_FILE"

if [ "$SYNC_OK" -eq 0 ]; then
  echo ""
  echo "✅ 同步完成"
  echo "  ✅ 同步完成" >> "$LOG_FILE"
else
  echo ""
  echo "❌ 同步失败（退出码 $SYNC_OK）"
  echo "  ❌ 同步失败（退出码 $SYNC_OK）" >> "$LOG_FILE"
fi

echo ""

# ── 步骤二：校验知识库 ────────────────────────────────────────
echo "【步骤 2/2】正在校验知识库..."
echo ""
echo "--- validate 输出 ---" >> "$LOG_FILE"

python3 scripts/validate_ai_knowledge_base.py 2>&1 | tee -a "$LOG_FILE"
VALIDATE_OK=${PIPESTATUS[0]}

echo "" >> "$LOG_FILE"

if [ "$VALIDATE_OK" -eq 0 ]; then
  echo ""
  echo "✅ 校验完成（全部通过）"
  echo "  ✅ 校验完成" >> "$LOG_FILE"
else
  echo ""
  echo "⚠️  校验发现问题（退出码 $VALIDATE_OK），请查看上方输出"
  echo "  ⚠️  校验发现问题（退出码 $VALIDATE_OK）" >> "$LOG_FILE"
fi

# ── 结尾汇总 ──────────────────────────────────────────────────
END_TIME="$(date '+%Y-%m-%d %H:%M:%S')"
echo ""
echo "======================================"

if [ "$SYNC_OK" -eq 0 ] && [ "$VALIDATE_OK" -eq 0 ]; then
  echo "  🎉 全部完成，无错误"
elif [ "$SYNC_OK" -ne 0 ]; then
  echo "  ❌ 同步失败，请检查终端输出"
else
  echo "  ⚠️  同步成功，校验有警告（非阻断性）"
fi

echo ""
echo "  日志文件：$LOG_FILE"
echo "======================================"

{
  echo "  同步状态：$([ $SYNC_OK -eq 0 ] && echo '成功' || echo '失败')"
  echo "  校验状态：$([ $VALIDATE_OK -eq 0 ] && echo '通过' || echo '有警告/错误')"
  echo "========== 手动同步结束 $END_TIME =========="
  echo ""
} >> "$LOG_FILE"

echo ""
read -n 1 -s -r -p "按任意键关闭窗口..."
echo ""
