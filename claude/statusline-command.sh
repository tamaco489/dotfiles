#!/bin/bash
input=$(cat)

MODEL=$(echo "$input" | jq -r '.model.display_name')
DIR=$(echo "$input" | jq -r '.workspace.current_dir')
COST=$(echo "$input" | jq -r '.cost.total_cost_usd // 0')
PCT=$(echo "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
DURATION_MS=$(echo "$input" | jq -r '.cost.total_duration_ms // 0')

CYAN='\033[36m'; GREEN='\033[32m'; YELLOW='\033[33m'; RED='\033[31m'; RESET='\033[0m'

# コンテキスト使用率に応じてバーの色を変える（70%未満: 緑、70-89%: 黄、90%以上: 赤）
if [ "$PCT" -ge 90 ]; then BAR_COLOR="$RED"
elif [ "$PCT" -ge 70 ]; then BAR_COLOR="$YELLOW"
else BAR_COLOR="$GREEN"; fi

FILLED=$((PCT / 10)); EMPTY=$((10 - FILLED))
[ "$FILLED" -gt 0 ] && printf -v FILL "%${FILLED}s" && BAR="${FILL// /█}" || BAR=""
[ "$EMPTY" -gt 0 ] && printf -v PAD "%${EMPTY}s" && BAR="${BAR}${PAD// /░}"

MINS=$((DURATION_MS / 60000)); SECS=$(((DURATION_MS % 60000) / 1000))
COST_FMT=$(printf '$%.4f' "$COST")

BRANCH=""
if git -C "$DIR" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  B=$(git -C "$DIR" symbolic-ref --short HEAD 2>/dev/null)
  [ -n "$B" ] && BRANCH=" | 🌿 $B"
fi

printf "${CYAN}[%s]${RESET} 📁 %s%s\n" "$MODEL" "${DIR##*/}" "$BRANCH"
printf "${BAR_COLOR}%s${RESET} %s%% | ${YELLOW}%s${RESET} | ⏱️ %dm %ds\n" "$BAR" "$PCT" "$COST_FMT" "$MINS" "$SECS"
