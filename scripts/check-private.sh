#!/usr/bin/env bash
# 上げる前に、個人情報・社内の情報・秘密が混ざっていないかを調べる。
# 見つかったら一覧を出して終了コード1で終わる。見つからなければ0。
set -uo pipefail
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO_DIR"
PATTERN='清水|ラスワン|rasuwan|lasuone|bestgrp|gamblesoul|ギブファースト|お気持ち顧問|@gmail\.com|@zettai\.co\.jp|0[789]0-[0-9]{4}-[0-9]{4}|[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}|ghp_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}|xox[bp]-|AKIA[0-9A-Z]{16}|/home/box/agent-data/workflows|/workspace/'
hits=$(grep -rInE "$PATTERN" --exclude-dir=.git --exclude=check-private.sh --exclude=EXCLUDED.md --exclude-dir=yomiyasu-rules . || true)
if [ -n "$hits" ]; then
  echo "要確認:"; echo "$hits" | cut -c1-200; exit 1
fi
echo "見つかりませんでした"
