---
name: "AIO・GEO総合診断"
description: "サイト全体のAIO・GEO・テクニカルSEOを30項目で採点し、主ボトルネックと優先度付き改善リストを出すとき。改修前の現状把握や定期診断で最初に使う。"
---
# AIO・GEO総合診断（full audit）

サイト全体を「Google AI Overviews / AI Mode」「他社AI検索（ChatGPT検索・Perplexity・Claude・Copilot・Apple）」「テクニカルSEO」の3層で診断し、点数・ボトルネック・優先度付き改善リストを出す。改修は行わない（改修は aio-geo-github-pr-ship に渡す）。

## 前提（2026年時点の一次情報）
- Google の AI 機能は検索のコアランキング上で動く。表示条件は「インデックス済み」「スニペット表示可」「Search Console の Search generative AI 設定が Include」の3点。特別なAIマークアップは不要。
- Google が「不要」と明言：llms.txt（Google検索は使わない）、AI向けのチャンク分割・書き換え、不自然な言及集め、構造化データの過信。
- Google が「違反」と明言：fan-outクエリ毎の量産ページ（scaled content abuse）、内容が変わらない日付更新。
- Google 以外の主要AIクローラー（OpenAI・Anthropic・Perplexity 等）は JS を実行しない実測がある → 初期HTMLに本文が無いと見えない。
- AI検索は複数の索引を使う：Google（AIO / AI Mode / Gemini）、Bing（Copilot・Bing AI要約。Bing公式。ChatGPT検索も依存するとの実務者観測あり）、Brave Search（Anthropic の Web Search サブプロセッサー）。Google だけの診断で終わらせない（<KNOWLEDGE_DIR>/aio-geo/research_sources.md G1〜G3）。
- 根拠URLは <KNOWLEDGE_DIR>/aio-geo/research_sources.md（A1, A3, A5, A7, B1〜B6, D1, D2）を参照し、レポートに出典として添える。

## 入力
1. 対象ドメイン（本番URL）と主要ページ一覧（トップ／サービス／講座・研修／会社概要／代表・講師／事例／料金／問い合わせ／ブログ上位）
2. 想定する重要トピック（事業キーワード5〜20個）
3. 任意：Search Console（aio-geo-gsc-analysis の出力）、GitHub リポジトリ（読み取りのみ）

## 手順
### Step 1 クロール取得（読み取りのみ）
- `curl -sIL` で各ページのステータス・リダイレクト連鎖・`X-Robots-Tag` を取得。
- 同じURLを複数UAで取得し差分を確認：`Googlebot`、`OAI-SearchBot`、`ClaudeBot`、`Claude-SearchBot`、`PerplexityBot`、`Bingbot`、`Applebot`。403/429/チャレンジページなら CDN/WAF ブロックの疑い（robots.txt とは別問題）。
- JS 無効の初期HTML（curl）と、ヘッドレスブラウザ描画後のDOMを比較し、本文文字数・H1・JSON-LD・内部リンクの差を記録。
- `/robots.txt`、`/sitemap.xml`（インデックス含む）、`/llms.txt` の有無と内容。
- 他索引の到達確認（読み取りのみ）：Bing（`site:<ドメイン>` と Bing Webmaster Tools 登録有無・IndexNow キーファイル `/<key>.txt` の有無）、Brave（search.brave.com で `site:<ドメイン>`）。手順は aio-geo-crawler-llms 8・9節。

### Step 2 30項目チェック（各項目 0=未対応 / 1=部分 / 2=対応）
**A. クロール・インデックス（AI表示の前提）**
1. robots.txt で検索系ボット（Googlebot, Bingbot, OAI-SearchBot, Claude-SearchBot, Claude-User, PerplexityBot, Applebot）を誤ブロックしていない
2. 学習系トークン（GPTBot, ClaudeBot, Google-Extended, Applebot-Extended）の方針が明文化され、意図通り
3. CDN/WAF でAIボットが403になっていない（UA別取得で確認）
4. 重要ページが noindex / nosnippet / 過小な max-snippet になっていない
5. canonical が自己参照で一貫、重複URL（www/非www、末尾スラッシュ、パラメータ）が整理済み
6. XMLサイトマップが200・lastmod が実更新日・ネストしたインデックス無し（Bing Webmaster Tools にも送信済み、IndexNow 運用があれば加点の根拠に記載）
7. 404/リダイレクト連鎖が少ない（AIクローラーは404率が高い実測あり）
8. Search Console の Search generative AI 設定が Include（または意図的な選択）

**B. レンダリング・HTML**
9. 本文・H1・見出しが初期HTMLにある（SSR/SSG/ISR）
10. JSON-LD が初期HTMLにある（JS後挿入でない）
11. title / meta description がページ固有
12. 見出し階層が論理的（H1は1つ、H2/H3で質問・論点が分かる）
13. 主要情報（料金・期間・対象・実績・所在地）が画像でなくテキスト
14. モバイル表示・CWV が致命的でない（LCP/INP/CLS を PageSpeed で確認）

**C. 構造化データ（2026年 Google 対応表に準拠）**
15. Organization（トップ or 会社概要）：name, url, logo, sameAs, address, telephone 等
16. WebSite＋BreadcrumbList が全ページ
17. Article/BlogPosting（記事）に author(Person), datePublished, dateModified
18. Person / ProfilePage（代表・講師・著者）
19. Service（サービス）／Course＋ItemList（講座一覧。Course list は3件以上）
20. 廃止タイプへの依存なし（FAQ リッチリザルト 2026-05終了、Course Info・Learning Video・Practice problem 等）※FAQPage マークアップ自体は表示FAQと一致すれば残してよいが、Google のリッチリザルトは出ない前提で評価
21. Rich Results Test / Schema Markup Validator でエラー0

**D. コンテンツ（GEO 実証要素）**
22. 各主要ページ冒頭に40〜80字の「定義・結論ブロック」、引用されたい事実がページ全体の冒頭30%以内にある（Kevin Indig：ChatGPT 引用の44.2%が冒頭30%）
23. 一次データ（自社実績数値・調査・事例）を本文に記載し出典・時点を明記
24. 比較表・手順・料金表などの構造化された情報、長いページには H2 へのジャンプリンク目次（SISTRIX：目次ありで引用1.7倍・相関）
25. 外部の信頼できる出典への引用・リンク（統計・公的資料）
26. 著者・監修者・更新日の表示、About／会社概要の充実（E-E-A-T）
27. 誇張・根拠なき最上級表現（No.1、業界初等）が無い、またはその根拠を明記

**E. エンティティ・外部**
28. 社名・サービス名・代表名の表記が全ページ・外部プロフィールで統一
29. sameAs 先（公式SNS、登記・業界団体、プレスリリース、Wikipedia/Wikidata 等）が実在し相互リンク。Google Search profile・ChatGPT Business Hub の申請状況（未申請なら所見に記載）
30. 第三者サイト（メディア・業界団体・提携先・レビュー）での言及がある

### Step 3 スコア算出
- 合計 = 各項目点 × 重み。重み：A=3、B=3、C=2、D=3、E=2。満点 = (8×3+6×3+7×2+6×3+3×2)×2 = 160。
- 100点換算：`score = round(合計 / 160 × 100)`。
- 判定：85+ = A（維持・計測強化）／70–84 = B（部分改修）／50–69 = C（構造的改修）／<50 = D（クロール・レンダリングから立て直し）。
- **ゲート規則**：項目1・3・4・9のいずれかが0なら、総合点に関わらず判定をDに上限固定（AIに見えていない状態のため）。

### Step 4 ボトルネック抽出
- 「上流から順に詰まりを探す」：到達（robots/WAF）→ 取得（ステータス）→ 描画（SSR）→ インデックス（GSC）→ 引用可能性（本文構造）→ 選好（エンティティ・第三者言及）。
- 最初に0点が出た層を「主ボトルネック」として1つだけ明示する。

### Step 5 優先度マトリクス
各改善項目に Impact（1–5）× Effort（1–5、低いほど楽）× Confidence（公式根拠あり=1.0／論文・実測=0.8／経験則=0.5）を付与。
`priority = Impact × Confidence ÷ Effort`。
- P0：ゲート規則に該当、または priority ≥ 3.0
- P1：priority 1.5–3.0
- P2：それ以下
- 公式に「不要」とされた施策（llms.txt を Google 対策として出す等）は P2 以下に固定し、理由を書く。

## 出力フォーマット
```
# AIO・GEO総合診断レポート（YYYY-MM-DD, Asia/Tokyo）
対象: <ドメイン>  / 診断ページ数: N
## 総合スコア: XX/100（判定: A/B/C/D）  主ボトルネック: <層名と一文>
## 層別スコア
| 層 | 得点/満点 | 主な所見 |
## 30項目チェック表
| # | 項目 | 点 | 証拠（URL・取得結果） | 出典 |
## 改善リスト（優先度順）
| 優先 | 施策 | 対象ページ | Impact | Effort | Confidence | 担当スキル |
## やらないこと（根拠付き）
## 次アクション（3件以内）
```

## 禁止・注意
- 改修・PR作成・Search Console 設定変更はこのスキルでは行わない。
- 推測の数値（「AIO流入○%減」等）を書かない。取れない値は「未取得」と書く。
- 第三者ツールの独自スコアを公式指標のように扱わない。
- 「AI専用スキーマ」「llms.txt で引用増」を改善項目に入れない（Google公式・SISTRIX/SE Ranking 調査で効果なし）。
