---
name: design-review-live
description: >-
  作ったページを実際のブラウザで動かして、操作・3つの画面幅・見た目・アクセシビリティ・文言を順に点検するとき。Playwrightを使うデザインレビューの手順。
---
# design-review-live（OneRedOak design-review）

- 出典：https://github.com/OneRedOak/claude-code-workflows/tree/main/design-review
- ライセンス：MIT
- スター数：3,921（2026-11-18 GitHub APIで確認）

## 何に効くか
コードを読む前に、まず実際の画面で確かめる点検の手順。仕上げ点検で使う。元はスキルではなくレビュー担当エージェントの指示文なので、FULL.md はその本文。

## 手順（原文のPhase）
0. 準備：変更内容を把握し、1440×900で開く。
1. 操作と流れ：主な操作、ホバー・押下・無効の状態。
2. レスポンシブ：1440 / 768 / 375px で撮影。横スクロールや重なりが無いか。
3. 見た目の仕上げ：整列、余白、文字の階層、色、画像の質。
4. アクセシビリティ（WCAG 2.1 AA）：キーボード操作、フォーカス、コントラスト。
5. 強さの確認：長い文字、空の状態、エラー。
6. コードの健全さ。
7. 文言とコンソールのエラー。

結果は Blocker（すぐ直す）／High-Priority（出す前に直す）／Medium-Priority（後で直す）／Nitpick（細部）に分けて報告する。

## 箱での動かし方
Playwright MCP の代わりに、箱の Chrome（/usr/bin/google-chrome）でスクリーンショットを撮る。references/ に設計原則の例と導入メモ。

## 詳しく読むとき
- 原文：<SKILLS_DIR>/design-review-live/FULL.md（英語）
- 付属：<SKILLS_DIR>/design-review-live/ の references/ scripts/ など
- 原文の中の `<skill-dir>` や `.agents/skills/...` などのパスは、<SKILLS_DIR>/design-review-live/ に読み替える。
- 振り分けは site-ui-router（deck-router は任意。このリポには無い） に従う。単独で全部を当てない。
