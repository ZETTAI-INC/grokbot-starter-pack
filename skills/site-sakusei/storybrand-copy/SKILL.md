---
name: storybrand-copy
description: LP・会社サイト・提案資料の「何を言うか」の骨組みを作るとき。お客様を主人公、会社を案内役に置くStoryBrandの7要素と一言説明。
---
# storybrand-copy（storybrand-messaging）

- 出典：https://github.com/wondelai/skills/tree/main/storybrand-messaging（StoryBrandの考え方をまとめたもの）
- ライセンス：MIT
- スター数：2,724（wondelai/skills リポジトリ全体、2026-11-18 GitHub APIで確認）

## 何に効くか
文言の配置を決める前の「話の筋」。サイトでもプレゼンでも使う。

## 7要素
1. 主人公（お客様）
2. 困りごと（表面・内面・理不尽の3段）
3. 案内役（会社：共感と実績）
4. 計画（3ステップ程度）
5. 行動の呼びかけ（主なCTAは1つ）
6. 失敗の回避（やらないと何が起きるか）
7. 成功（やった後の姿）

一言説明（ワンライナー）は、1回聞いて言い直せる長さにする。

## 日本語文言の決まり
- 文は nihongo と yomiyasu-rules で整える。利用者個人名義の文は <YOUR_VOICE_SKILL> を優先。
- 「〜させる。」などの言い切り調は anti-ai-tone-ja で直す。
- 実績・数字は確認できたものだけ。

## 詳しく読むとき
- 原文：<SKILLS_DIR>/storybrand-copy/FULL.md（英語）
- 付属：<SKILLS_DIR>/storybrand-copy/ の references/ scripts/ など
- 原文の中の `<skill-dir>` や `.agents/skills/...` などのパスは、<SKILLS_DIR>/storybrand-copy/ に読み替える。
- 振り分けは site-ui-router（deck-router は任意。このリポには無い） に従う。単独で全部を当てない。
