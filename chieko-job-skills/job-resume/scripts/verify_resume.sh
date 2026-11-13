#!/usr/bin/env bash
# 简历 markdown 质量校验：em dash/箭头、Joplin HTML 残留、反斜杠转义、重复联系方式
# 用法: scripts/verify_resume.sh <简历.md> [联系方式关键词，默认 '电话']
# 说明: Joplin 导出的 md 常带 joplin-table-wrapper 的 div/table 包裹、重复联系方式行、
#       反斜杠转义残留（如 主从\\哨兵\\集群）。运行本脚本确认清理干净。
set -u
FILE="${1:?用法: verify_resume.sh <简历.md> [联系方式关键词，默认 '电话']}"
KEY="${2:-电话}"
fail=0

echo "== 1. em dash/箭头检查 (应无输出) =="
grep -n '—\|→' "$FILE" && fail=1

echo "== 2. Joplin HTML/反斜杠残留 (应无输出) =="
grep -n 'joplin\|<div\|<table\|\\\\' "$FILE" && fail=1

echo "== 3. 联系方式重复检查 (应为 1) =="
cnt=$(grep -c "$KEY" "$FILE")
echo "出现次数: $cnt"
[ "$cnt" -gt 1 ] && fail=1

if [ "$fail" -eq 0 ]; then
  echo "PASS: 全部通过"
else
  echo "FAIL: 存在上述问题，请修复后重跑" >&2
  exit 1
fi
