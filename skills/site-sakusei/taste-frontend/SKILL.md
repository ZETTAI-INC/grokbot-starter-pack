---
name: taste-frontend
description: >-
  会社サイト・店舗・SaaS・LPを新しく作る、または「テンプレっぽい」「AIっぽい」と言われたページを作り直すとき。実写真・1画面1セクション・ブラウザでの検査つき（taste-skill）。
---
# taste-frontend（taste-skill / design-taste-frontend）

- 出典：https://github.com/Leonxlnx/taste-skill
- ライセンス：MIT
- スター数：118,033（2026-11-18 GitHub API経由で確認）
- Xで「AIっぽいUIを直す」定番として多く紹介されている。

## 何に効くか
「ちゃんとした会社が出すサイト」を作るための強い規則集。figma.com や x.ai の水準を目安にしている。

## 要点（原文の House rules から）
- 画像の下に説明文を付けない。クレジットはフッターに1行。
- 1440・1024・768・390pxのどの幅でも、画像が空にならない。
- 1画面に1セクション。最初の画面はヒーローだけ。
- 左右の余白をそろえる。
- ホバーは控えめな動き（カードが2px浮く、写真が1.02〜1.03倍）。カルーセルや自動切替タブは使わない。
- 本物の写真と本物の製品画面を使う。無いときはライセンスのある写真で代える。

## 動かし方
- scripts/ に検査（gate.mjs、copy-lint.mjs など）がある。原文は Node 22以上と Chrome を前提にしている。箱は Node 20 なので、検査が動かないときは目視チェックで代え、その旨を記録する。
- assets/ に背景・部品・写真などの素材集（約38MB）。

## 注意
- 規則が強いので、既存ブランドの改善には向かない。新規か作り直しのときだけ。
- impeccable・hallmark と方向決めで同時に使わない。

## 詳しく読むとき
- 原文：<SKILLS_DIR>/taste-frontend/FULL.md（英語）
- 付属：<SKILLS_DIR>/taste-frontend/ の references/ scripts/ など
- 原文の中の `<skill-dir>` や `.agents/skills/...` などのパスは、<SKILLS_DIR>/taste-frontend/ に読み替える。
- 振り分けは site-ui-router（deck-router は任意。このリポには無い） に従う。単独で全部を当てない。
