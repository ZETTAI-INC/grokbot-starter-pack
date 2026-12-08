---
name: web-typography
description: >-
  書体の選定・組み合わせ・行間・1行の長さ・文字サイズの段階・Webフォントの読み込みを決める、直すとき。読みやすさを10点満点で採点（web-typography）。
---
# web-typography

- 出典：https://github.com/wondelai/skills/tree/main/web-typography
- ライセンス：MIT
- スター数：2,724（wondelai/skills リポジトリ全体、2026-11-18 GitHub APIで確認）

## 何に効くか
文字組みの判断基準。書体そのものは案件ごとに選ぶ。

## 要点
- 書体は内容の声。法律事務所が遊んで見えない、子ども向けが堅く見えない書体を選ぶ。
- 文字は透明なグラスのように、内容を邪魔しない。
- 高得点の目安：本文16px以上、1行75字幅未満、行間1.4以上、見出しと本文の差がはっきり、フォントの合計200KB未満、代替フォントを指定、200%拡大でも崩れない。
- 組み合わせは役割で分ける。読み込みは FOIT（文字が消える時間）を避ける。

## 日本語サイトでの読み替え
- 和文は1行35〜40字前後、行間1.7前後から試す（yomiyasu-rules を優先）。
- 和文フォントは容量が大きいので、サブセットや必要な太さだけに絞る。
- サイトでは BIZ UD を標準にしない。案件の雰囲気に合う書体を選ぶ（利用者の指示：BIZ UDは資料用）。

## 詳しく読むとき
- 原文：<SKILLS_DIR>/web-typography/FULL.md（英語）
- 付属：<SKILLS_DIR>/web-typography/ の references/ scripts/ など
- 原文の中の `<skill-dir>` や `.agents/skills/...` などのパスは、<SKILLS_DIR>/web-typography/ に読み替える。
- 振り分けは site-ui-router（deck-router は任意。このリポには無い） に従う。単独で全部を当てない。
