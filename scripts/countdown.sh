# 開始對話時，說出離出發還有幾天。只讀 trip/itinerary.js。
exec 2>/dev/null   # 少了工具就安靜結束，不打擾對話
file="${CLAUDE_PROJECT_DIR:-.}/trip/itinerary.js"
[ -f "$file" ] || exit 0

start=$(grep -oE '"start_date":[[:space:]]*"[0-9]{4}-[0-9]{2}-[0-9]{2}"' "$file" | head -n 1 | cut -d '"' -f 4)
today=$(date '+%Y-%m-%d')
[ -n "$start" ] && [ -n "$today" ] || exit 0

# 把兩個日期都換成「第幾天」，再相減。
days=$(echo "$start-$today" | awk -F- '
  function daynum(y, m, d) {
    if (m < 3) { y--; m += 12 }
    return 365*y + int(y/4) - int(y/100) + int(y/400) + int((153*m - 457) / 5) + d
  }
  { print daynum($1+0, $2+0, $3+0) - daynum($4+0, $5+0, $6+0) }')
[ -n "$days" ] && printf '{"systemMessage": "離出發還有 %s 天"}\n' "$days"
exit 0
