#!/usr/bin/env bash
# 把技能安装到 agent 的技能目录。
#   ./install.sh                     全部装到 ~/.agents/skills
#   ./install.sh /path/to/skills     指定目标目录
#   ./install.sh --dry-run           只打印将执行的操作，不写入
#   ./install.sh --only job,dw       只装部分包（可选：job dw writing handoff matt humanizer pstack demolab modern-web wangchu third_party）
set -euo pipefail

TARGET="$HOME/.agents/skills"
DRY=0
ONLY=""

while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) DRY=1; shift ;;
    --only) ONLY="${2:?--only 需要参数}"; shift 2 ;;
    --only=*) ONLY="${1#--only=}"; shift ;;
    -h|--help) sed -n '2,7p' "$0"; exit 0 ;;
    *) TARGET="$1"; shift ;;
  esac
done

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
command -v rsync >/dev/null || { echo "需要 rsync" >&2; exit 1; }

want() {
  [ -z "$ONLY" ] && return 0
  case ",$ONLY," in *",$1,"*) return 0 ;; esac
  return 1
}

sync() {
  if [ "$DRY" = 1 ]; then
    echo "  [dry] rsync -a --delete $1/ $2/"
  else
    rsync -a --delete "$1/" "$2/"
  fi
}

echo "安装到 $TARGET${ONLY:+（仅 $ONLY）}"
[ "$DRY" = 1 ] && echo "（dry-run，不实际写入）"
[ "$DRY" = 1 ] || mkdir -p "$TARGET"

# 自有包
for pair in "job:chieko-job-skills" "dw:chieko-workflow-skill" "writing:chieko-writing-skill" "handoff:chieko-handoff-skill"; do
  key="${pair%%:*}"; pkg="${pair##*:}"
  want "$key" || continue
  sync "$REPO/$pkg" "$TARGET/$pkg"
  echo "  ✓ $pkg"
done

# third_party：matt（扁平展开）
if want third_party || want matt; then
  for s in "$REPO"/third_party/matt-skills-with-to-goal/*/; do
    [ -f "$s/SKILL.md" ] || continue
    name="$(basename "$s")"
    sync "$s" "$TARGET/$name"
    echo "  ✓ $name (matt)"
  done
fi

# third_party：humanizer
if want third_party || want humanizer; then
  for s in "$REPO"/third_party/humanizer-zh "$REPO"/third_party/humanizer-zh-next; do
    [ -f "$s/SKILL.md" ] || continue
    name="$(basename "$s")"
    sync "$s" "$TARGET/$name"
    echo "  ✓ $name (humanizer)"
  done
fi

# third_party：pstack（扁平展开）
if want third_party || want pstack; then
  for s in "$REPO"/third_party/pstack/*/; do
    [ -f "$s/SKILL.md" ] || continue
    name="$(basename "$s")"
    sync "$s" "$TARGET/$name"
    echo "  ✓ $name (pstack)"
  done
fi

# third_party：demolab（扁平展开）
if want third_party || want demolab; then
  for s in "$REPO"/third_party/demolab/*/; do
    [ -f "$s/SKILL.md" ] || continue
    name="$(basename "$s")"
    sync "$s" "$TARGET/$name"
    echo "  ✓ $name (demolab)"
  done
fi

# third_party：wangchu-reporting（技能本体在 skill/）
if want third_party || want wangchu; then
  s="$REPO/third_party/wangchu-reporting/skill"
  if [ -f "$s/SKILL.md" ]; then
    sync "$s" "$TARGET/wangchu-reporting"
    echo "  ✓ wangchu-reporting"
  fi
fi

# third_party：modern-web-guidance（单技能目录）
if want third_party || want modern-web || want modern-web-guidance; then
  s="$REPO/third_party/modern-web-guidance"
  if [ -f "$s/SKILL.md" ]; then
    sync "$s" "$TARGET/modern-web-guidance"
    echo "  ✓ modern-web-guidance"
  fi
fi

echo "完成。重启或刷新 agent 会话后技能生效。"
