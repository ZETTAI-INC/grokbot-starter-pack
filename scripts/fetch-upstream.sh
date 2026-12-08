#!/usr/bin/env bash
# 大きくて同梱していない素材を、作者の公式リポジトリから取得する。
# 使い方: bash scripts/fetch-upstream.sh <スキルの置き場>
#   taste-frontend の assets      <- https://github.com/Leonxlnx/taste-skill （MIT）
#   design-rules-docs のフォント  <- https://github.com/google/fonts の Noto Sans JP （OFL）
set -euo pipefail
DEST="${1:?スキルの置き場を渡してください}"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

if [ -d "$DEST/taste-frontend" ] && [ ! -d "$DEST/taste-frontend/assets" ]; then
  echo "== taste-frontend の assets を取得"
  git clone -q --depth 1 https://github.com/Leonxlnx/taste-skill "$TMP/ts"
  mkdir -p "$DEST/taste-frontend/assets"
  cp -R "$TMP/ts/skills/taste-skill/assets/." "$DEST/taste-frontend/assets/"
fi

if [ -d "$DEST/design-rules-docs" ] && [ ! -f "$DEST/design-rules-docs/scripts/assets/NotoSansJP.ttf" ]; then
  echo "== design-rules-docs のフォントを取得（Noto Sans JP 可変フォント。元の静的フォントとは別のファイル）"
  mkdir -p "$DEST/design-rules-docs/scripts/assets"
  curl -fsSL -o "$DEST/design-rules-docs/scripts/assets/NotoSansJP.ttf" \
    "https://github.com/google/fonts/raw/main/ofl/notosansjp/NotoSansJP%5Bwght%5D.ttf"
fi
echo "完了"
