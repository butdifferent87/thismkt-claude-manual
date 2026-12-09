#!/bin/bash
# 사용: bash 배포.sh <원본 html> <버전> "<바뀐 점 한 줄>"
set -e
cd "$(dirname "$0")"
SRC="$1"; VER="$2"; CHG="$3"
[ -f "$SRC" ] && [ -n "$VER" ] && [ -n "$CHG" ] || { echo "사용: bash 배포.sh <원본 html> <버전> \"<바뀐 점>\""; exit 1; }
cp "$SRC" index.html
python3 - "$VER" "$CHG" <<'PY'
import json,sys,datetime
json.dump({"version":sys.argv[1],"date":datetime.date.today().isoformat(),"changes":sys.argv[2],"url":"https://butdifferent87.github.io/thismkt-claude-manual/"},open("version.json","w",encoding="utf-8"),ensure_ascii=False)
PY
git add index.html version.json 바뀐점.md README.md 배포.sh
git commit -m "매뉴얼 v$VER"
git push
echo "올림: https://butdifferent87.github.io/thismkt-claude-manual/ (1~2분 뒤 반영)"
