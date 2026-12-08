#!/usr/bin/env bash
# Grok Bot スターターパックのインストーラ
# 使い方:
#   bash scripts/install.sh                         # 全パックを既定の置き場に入れる
#   bash scripts/install.sh --pack core,hisho       # パック単位で一部だけ
#   bash scripts/install.sh --only nihongo,yomiyasu-rules   # スキル名で一部だけ
#   bash scripts/install.sh --dest <フォルダ>       # 入れる先を指定
#   bash scripts/install.sh --force                 # 同名のスキルを上書き（元は .bak-日時 に退避）
#   bash scripts/install.sh --fetch                 # 大きな外部素材も取得
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST=""; ONLY=""; PACK=""; FORCE=0; FETCH=0

while [ $# -gt 0 ]; do
  case "$1" in
    --dest) DEST="$2"; shift 2;;
    --only) ONLY="$2"; shift 2;;
    --pack) PACK="$2"; shift 2;;
    --force) FORCE=1; shift;;
    --fetch) FETCH=1; shift;;
    -h|--help) sed -n 2,9p "$0"; exit 0;;
    *) echo "不明な引数: $1" >&2; exit 2;;
  esac
done

if [ -z "$DEST" ]; then
  if [ -d "$HOME/agent-data/workflows" ]; then
    DEST="$HOME/agent-data/workflows"
  else
    DEST="$HOME/grokbot-skills-installed"
  fi
fi
mkdir -p "$DEST"
STAMP="$(date +%Y%m%d-%H%M%S)"
installed=0; skipped=0

for src in "$REPO_DIR"/skills/*/*/; do
  name="$(basename "$src")"
  pack="$(basename "$(dirname "$src")")"
  if [ -n "$PACK" ] && ! echo ",$PACK," | grep -q ",$pack,"; then continue; fi
  if [ -n "$ONLY" ] && ! echo ",$ONLY," | grep -q ",$name,"; then continue; fi
  target="$DEST/$name"
  if [ -e "$target" ]; then
    if [ "$FORCE" -eq 1 ]; then
      mv "$target" "$target.bak-$STAMP"
    else
      echo "skip    $name（すでにあります。上書きするなら --force）"; skipped=$((skipped+1)); continue
    fi
  fi
  cp -R "$src" "$target"
  echo "install $pack/$name"; installed=$((installed+1))
done

# harness と knowledge
KB="$(dirname "$DEST")/starter-pack"
mkdir -p "$KB"
cp -R "$REPO_DIR/harness" "$REPO_DIR/knowledge" "$REPO_DIR/bots" "$REPO_DIR/packs.yaml" "$KB/"
echo "harness・knowledge・bots -> $KB"

if [ "$FETCH" -eq 1 ]; then
  bash "$REPO_DIR/scripts/fetch-upstream.sh" "$DEST"
fi

echo
echo "入れた: $installed 個 / 飛ばした: $skipped 個 / 置き場: $DEST"
echo "<SKILLS_DIR> は $DEST、<KNOWLEDGE_DIR> は $KB/knowledge、<WORKDIR> は作業フォルダに読み替えてください。"
