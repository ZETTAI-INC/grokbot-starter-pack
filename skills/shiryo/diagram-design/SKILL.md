---
name: diagram-design
description: プレゼンや資料に入れる図（構成図・流れ図・タイムライン・比較・四象限・手順など）を、ブランドの色と書体で整った図にするとき（diagram-design）。
---
# diagram-design

- 出典：https://github.com/cathrynlavery/diagram-design
- ライセンス：MIT（同梱アイコンは THIRD_PARTY_LICENSES.md：Tabler Icons MIT、Simple Icons CC0）
- スター数：68,048（2026-11-18 GitHub APIで確認）

## 何に効くか
スライドの中の「図」。50種類ほどの図の型から、伝えたい関係に合う型を選ぶ。

## 要点
- 一番よい手は、削ること。ノードは1つの考えに1つ。わかる線は引かない。
- 強調色は1〜2か所だけ。
- 密度は10段階の4くらい。9ノードを超えたら図を2つに分ける。
- まず意味（何と何の関係か）を決め、次に図の型を選ぶ。描く前に型を確認する。

## 最初の設定
初回は配色が既定のままか確認し、ブランドに合わせるか聞く決まりがある。利用者の会社のテンプレ（色・書体）が決まっていれば、それを references/style-guide.md に書いて使う（毎回聞かない）。

## 注意
利用者の会社のマスターテンプレがある案件では、色・書体・ロゴ位置・版面はテンプレが正。このスキルの見た目の指定でテンプレを上書きしない。

## 詳しく読むとき
- 原文：<SKILLS_DIR>/diagram-design/FULL.md（英語）
- 付属：<SKILLS_DIR>/diagram-design/ の references/ scripts/ など
- 原文の中の `<skill-dir>` や `.agents/skills/...` などのパスは、<SKILLS_DIR>/diagram-design/ に読み替える。
- 振り分けは site-ui-router / deck-router に従う。単独で全部を当てない。
