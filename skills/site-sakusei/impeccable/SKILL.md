---
name: impeccable
description: >-
  LP・サイト・管理画面を作る、作り直す、批評する、仕上げるとき。shape/critique/audit/polish/typeset
  などの命令で段階ごとに使い分ける総合デザインスキル（impeccable）。
---
# impeccable

- 出典：https://github.com/pbakaus/impeccable（https://impeccable.style）
- ライセンス：Apache-2.0
- スター数：112,501（2026-11-18 GitHub APIで確認）
- Xでも「AIっぽいUIを直すスキル」の定番として、taste-skill・emil系と並べて紹介されている。

## 何に効くか
デザインの方向決めから仕上げまでを命令で分けて進める。ページの種類を4つのモードで分ける考え方が使いやすい。
- Persuade：LP・料金・キャンペーン。目を引いて行動させる。
- Operate：管理画面・設定・ツール。見やすさと一貫性を優先。
- Read：記事・ヘルプ。読んで分かることを優先。
- Experience：作品集・ギャラリー。作品を主役にする。

## よく使う命令（原文の Commands 表）
shape（作る前の設計）、critique（採点つきレビュー）、audit（アクセシビリティ・速度・レスポンシブの点検）、polish（出す前の仕上げ）、bolder / quieter（強める・抑える）、distill（削る）、typeset（文字組み）、colorize（色）、layout、animate、harden（エラー・多言語・端の状態）。

## 動かし方
- 最初に `<SKILLS_DIR>/impeccable/scripts/impeccable context` を案件フォルダで1回実行（動作確認済み）。
- UIを触る直前に reference/craft-floor.md を読む。
- 依頼文の指定（フォント・色・時代感）は、スキルの好みより優先する。

## 注意
taste-frontend・hallmark と同時に「方向決め」に使わない。どれか1つを主にする。

## 詳しく読むとき
- 原文：<SKILLS_DIR>/impeccable/FULL.md（英語）
- 付属：<SKILLS_DIR>/impeccable/ の references/ scripts/ など
- 原文の中の `<skill-dir>` や `.agents/skills/...` などのパスは、<SKILLS_DIR>/impeccable/ に読み替える。
- 振り分けは site-ui-router（deck-router は任意。このリポには無い） に従う。単独で全部を当てない。
