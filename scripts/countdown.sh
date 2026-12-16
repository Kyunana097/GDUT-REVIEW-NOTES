#!/usr/bin/env bash
# 倒计时工具：默认计时 15 分钟，结束后可执行一条命令。
#
# 用法：
#   scripts/countdown.sh [分钟数] [-- 命令...]
#
# 示例：
#   scripts/countdown.sh
#   scripts/countdown.sh 15
#   scripts/countdown.sh 5 -- echo "时间到，开始学习"
set -euo pipefail

usage() {
    sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
    usage
    exit 0
fi

minutes=15
if (($# > 0)) && [[ "$1" =~ ^[0-9]+$ ]]; then
    minutes=$1
    shift
fi
if [[ "${1:-}" == "--" ]]; then
    shift
fi

end=$(( $(date +%s) + minutes * 60 ))
echo "开始计时 ${minutes} 分钟，预计 $(date -d "@${end}" '+%F %T') 结束。"

trap 'echo; echo "已中断。"; exit 130' INT

if [[ -t 1 ]]; then
    while :; do
        left=$(( end - $(date +%s) ))
        (( left <= 0 )) && break
        printf '\r⏳ 剩余 %02d:%02d ' $((left / 60)) $((left % 60))
        sleep 1
    done
    printf '\r⏳ 剩余 00:00 \n'
else
    while :; do
        left=$(( end - $(date +%s) ))
        (( left <= 0 )) && break
        printf '⏳ 剩余 %02d:%02d\n' $((left / 60)) $((left % 60))
        sleep 30
    done
fi

echo "⏰ ${minutes} 分钟计时结束：$(date '+%F %T')"
if (($# > 0)); then
    "$@"
fi
