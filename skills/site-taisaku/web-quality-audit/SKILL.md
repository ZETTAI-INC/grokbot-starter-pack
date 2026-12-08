---
name: web-quality-audit
description: >-
  公開前や改善時に、速度・アクセシビリティ・SEO・ベストプラクティスを根拠つきで点検するとき。Lighthouse / Core Web Vitals
  を軸にした監査（Addy Osmani web-quality-skills）。
---
# web-quality-audit（addyosmani/web-quality-skills）

- 出典：https://github.com/addyosmani/web-quality-skills
- ライセンス：MIT
- スター数：3,104（2026-11-18 GitHub APIで確認）

## 何に効くか
見た目ではなく「品質の数字」を測って直す。仕上げ点検の最後に使う。

## 要点
- 動くページがあれば、先に実測（Lighthouse など）で基準値をとってから、コードを広く探す。
- 分類：速度、アクセシビリティ、SEO、ベストプラクティス、AIエージェントからの閲覧しやすさ。
- 結果は重大度別（Critical / High …）に「ファイル:行」と根拠を付けて出す。
- 公開前のチェック、週次・月次の見直し項目がある。

## 同梱した関連スキル
references/ に accessibility、performance、core-web-vitals、seo、best-practices の各スキル（SKILL.ref.md）を入れた。原文の `../performance/...` のようなリンクは `references/performance/...` に読み替える。

## 既存スキルとの関係
検索の数字の深掘りは aio-geo-gsc-analysis（Search Console）を優先。数字は実測したものだけ報告する。

## 詳しく読むとき
- 原文：<SKILLS_DIR>/web-quality-audit/FULL.md（英語）
- 付属：<SKILLS_DIR>/web-quality-audit/ の references/ scripts/ など
- 原文の中の `<skill-dir>` や `.agents/skills/...` などのパスは、<SKILLS_DIR>/web-quality-audit/ に読み替える。
- 振り分けは site-ui-router（deck-router は任意。このリポには無い） に従う。単独で全部を当てない。
