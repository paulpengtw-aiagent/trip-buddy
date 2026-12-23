# 每次 Claude 改完檔案後執行。
exec 2>/dev/null   # 少了工具就安靜結束，不打擾對話
trip="${CLAUDE_PROJECT_DIR:-.}/trip"
[ -d "$trip" ] || exit 0

# Claude Code 會傳來一段 JSON，這裡只取出檔案路徑，再把 \\ 和 \" 還原成 \ 和 "。
changed=$(LC_ALL=C grep -oE '"file_path" *: *"([^"\\]|\\.)*"' | head -n 1 |
  LC_ALL=C sed -e 's|^"file_path" *: *"||' -e 's|"$||' -e 's|\\\(["\\]\)|\1|g')
now=$(date '+%Y-%m-%d %H:%M')
[ -n "$changed" ] && [ -n "$now" ] || exit 0

printf '%s %s\n' "$now" "$changed" >> "$trip/.trip-buddy.log"
exit 0
