---
name: "構造化データ（JSON-LD）"
description: "Organization・Service・Course・FAQPage・Article・Person・BreadcrumbList・sameAsなどのJSON-LDを、2026年のGoogle対応状況に沿って設計・実装・検証するとき。"
---
# 構造化データ（JSON-LD）設計・実装・検証

ページ種別ごとに JSON-LD を設計し、2026年時点の Google 対応状況に沿って実装・検証する。構造化データは AIO/AI Mode の必須条件ではない（Google公式）が、エンティティの曖昧さ解消とリッチリザルト資格、他社AIの機械可読性のために整える。AI Mode は回答時にページの JSON-LD を直接読まず、Google が整形した「索引内のエンティティ」を使う（Search Central Live Zurich 2026-12-04、<KNOWLEDGE_DIR>/aio-geo/research_sources.md G4）。

## 2026年 Google 対応状況（実装判断表）
| タイプ | Google リッチリザルト | 扱い |
|---|---|---|
| Organization（LocalBusiness等サブタイプ含む） | 有効（ナレッジパネル・ロゴ等） | 必須級で実装 |
| WebSite | サイト名に使用 | 実装 |
| BreadcrumbList | 有効 | 全下層ページ |
| Article / BlogPosting / NewsArticle | 有効 | 記事に実装 |
| ProfilePage（mainEntity: Person/Organization） | 有効 | 代表・講師・著者ページ |
| Person | ProfilePage・author 経由で使用 | 実装 |
| Course ＋ ItemList（Course list） | 有効（3講座以上の一覧ページ） | 講座一覧に実装 |
| Course 単体（Course Info） | **2025年に廃止** | 講座詳細は Course を記述してよいがリッチリザルトは期待しない |
| Event | 有効 | セミナー・説明会 |
| VideoObject | 有効（2026-09 `creator` 追記） | 動画ページ（aio-geo-content-citation「動画で引用を取る」の対応ページに必須） |
| Service | 専用リッチリザルトなし | 意味付けとして実装（Organization の makesOffer / provider と接続） |
| FAQPage | **2026-05-07 表示終了・6月に文書削除** | 表示FAQと完全一致なら残してよい。新規追加でリッチリザルト効果を約束しない |
| Practice problem / Learning Video / Claim Review / Special Announcement / Estimated Salary / Vehicle Listing | 廃止 | 新規実装しない |
| Dataset | Dataset Search 専用 | 必要時のみ |

## 設計原則
1. **@id でグラフ化**：`https://<ドメイン>/#organization`、`/#website`、`/<パス>#webpage`、`/<人物>#person` を固定し、各ページは参照（`{"@id": "..."}`）で接続。1ページ1つの `@graph` に入れる。
2. **表示内容と一致**：ページに見えない情報・誇張（架空レビュー、根拠のない aggregateRating）を書かない。
3. **初期HTMLに出力**（SSR）。JSでの後挿入は避ける。
4. **正式表記の統一**：name・legalName・alternateName は aio-geo-entity-authority のエンティティ台帳と一致させる。
5. 日付は ISO 8601（`2026-12-03T10:00:00+09:00`）。dateModified は実質更新時のみ変更。
6. **AI専用スキーマは作らない**：提案書の「AI向けスキーマ」「LLM用マークアップ」項目は削除し、既存タイプの正確さに予算を回す（Google 公式ガイド「特別な schema は不要」＋Zurich スライド）。
7. **読み違えられたくない値を最優先**：Offer の `price`・`priceCurrency`・`validThrough`、キャンペーン終了日、ISO 8601 日付、法人番号などの安定ID。構造化データが LLM 抽出より強いのはこの種の値（Zurich スライド「Four Reasons Structured Data Beats Raw LLM Extraction」）。本文表示と1文字でもずれたら公開前に直す。返品・配送ポリシーは Organization に1回だけ記述し各ページから `@id` で参照（ページ横断参照は Google が「近日対応」と発表段階。記述自体は無害）。
8. **効果の主張は対照比較で**：構造化データ追加で「AI引用が増えた」と報告するのは、変更ページと類似の未変更ページを30日比較した場合のみ（Ahrefs：JSON-LD 追加1,885ページ×対照4,000ページで ChatGPT・AI Mode の変化は誤差範囲。<KNOWLEDGE_DIR>/aio-geo/research_sources.md G5）。

## テンプレート（プレースホルダー <...> を置換）
### 全ページ共通 @graph（トップページ版）
```json
{
  "@context": "https://schema.org",
  "@graph": [
    {
      "@type": "Organization",
      "@id": "https://<domain>/#organization",
      "name": "<正式名称>",
      "legalName": "<登記上の商号>",
      "alternateName": ["<略称・英語表記>"],
      "url": "https://<domain>/",
      "logo": {"@type": "ImageObject", "url": "https://<domain>/<logo>.png", "width": 512, "height": 512},
      "description": "<40〜120字の事実ベース説明>",
      "foundingDate": "<YYYY-MM-DD>",
      "founder": {"@id": "https://<domain>/<about-path>#person-<id>"},
      "address": {"@type": "PostalAddress", "postalCode": "<...>", "addressRegion": "<都道府県>", "addressLocality": "<市区町村>", "streetAddress": "<番地>", "addressCountry": "JP"},
      "telephone": "+81-<...>",
      "email": "<公開用アドレス>",
      "sameAs": ["<公式X>", "<公式YouTube>", "<公式Facebook/Instagram/LinkedIn>", "<法人番号公表サイトの個別URL>", "<Wikidata URL(あれば)>"],
      "identifier": {"@type": "PropertyValue", "propertyID": "JP Corporate Number", "value": "<法人番号13桁>"}
    },
    {
      "@type": "WebSite",
      "@id": "https://<domain>/#website",
      "url": "https://<domain>/",
      "name": "<サイト名>",
      "inLanguage": "ja",
      "publisher": {"@id": "https://<domain>/#organization"}
    },
    {
      "@type": "WebPage",
      "@id": "https://<domain>/#webpage",
      "url": "https://<domain>/",
      "name": "<title>",
      "isPartOf": {"@id": "https://<domain>/#website"},
      "about": {"@id": "https://<domain>/#organization"},
      "inLanguage": "ja"
    }
  ]
}
```
### Service（サービス詳細）
```json
{"@context":"https://schema.org","@graph":[
 {"@type":"Service","@id":"https://<domain>/<path>#service","name":"<サービス名>","serviceType":"<一般名称>","description":"<定義文と同一>","provider":{"@id":"https://<domain>/#organization"},"areaServed":{"@type":"Country","name":"日本"},"audience":{"@type":"BusinessAudience","audienceType":"<対象>"},
  "offers":{"@type":"Offer","priceCurrency":"JPY","price":"<税込価格 or 省略>","validThrough":"<価格の有効期限 ISO8601（期限がある場合のみ）>","url":"https://<domain>/<path>"}},
 {"@type":"BreadcrumbList","itemListElement":[
  {"@type":"ListItem","position":1,"name":"ホーム","item":"https://<domain>/"},
  {"@type":"ListItem","position":2,"name":"<サービス名>","item":"https://<domain>/<path>"}]}
]}
```
### Course list（講座一覧ページ・3件以上）
```json
{"@context":"https://schema.org","@type":"ItemList","itemListElement":[
 {"@type":"ListItem","position":1,"url":"https://<domain>/courses/<a>","item":{"@type":"Course","name":"<講座名A>","description":"<60字以上の説明>","provider":{"@type":"Organization","name":"<正式名称>","sameAs":"https://<domain>/"}}},
 {"@type":"ListItem","position":2,"url":"https://<domain>/courses/<b>","item":{"@type":"Course","name":"<講座名B>","description":"<...>","provider":{"@type":"Organization","name":"<正式名称>","sameAs":"https://<domain>/"}}},
 {"@type":"ListItem","position":3,"url":"https://<domain>/courses/<c>","item":{"@type":"Course","name":"<講座名C>","description":"<...>","provider":{"@type":"Organization","name":"<正式名称>","sameAs":"https://<domain>/"}}}
]}
```
### 講座詳細（Course 単体：意味付け用。開催回は CourseInstance）
```json
{"@context":"https://schema.org","@type":"Course","@id":"https://<domain>/courses/<a>#course","name":"<講座名>","description":"<...>","provider":{"@id":"https://<domain>/#organization"},"inLanguage":"ja","educationalLevel":"<初級等>","teaches":["<習得スキル1>","<習得スキル2>"],
 "hasCourseInstance":[{"@type":"CourseInstance","courseMode":"<Online/Onsite/Blended>","startDate":"<YYYY-MM-DD>","endDate":"<YYYY-MM-DD>","instructor":{"@id":"https://<domain>/<path>#person-<id>"}}],
 "offers":{"@type":"Offer","category":"<Paid/Free>","priceCurrency":"JPY","price":"<...>"}}
```
### Article（記事）
```json
{"@context":"https://schema.org","@type":"BlogPosting","@id":"https://<domain>/<path>#article","headline":"<110字以内>","description":"<要約>","image":["https://<domain>/<16x9>.jpg","https://<domain>/<4x3>.jpg","https://<domain>/<1x1>.jpg"],
 "datePublished":"<ISO8601+09:00>","dateModified":"<ISO8601+09:00>","author":[{"@type":"Person","@id":"https://<domain>/<path>#person-<id>","name":"<著者名>","url":"https://<domain>/<著者ページ>"}],
 "publisher":{"@id":"https://<domain>/#organization"},"mainEntityOfPage":"https://<domain>/<path>","inLanguage":"ja","citation":["<本文で引用した外部出典URL>"]}
```
### ProfilePage＋Person（代表・講師・著者）
```json
{"@context":"https://schema.org","@type":"ProfilePage","dateCreated":"<ISO8601>","dateModified":"<ISO8601>","mainEntity":{"@type":"Person","@id":"https://<domain>/<path>#person-<id>","name":"<氏名>","alternateName":"<ローマ字等>","jobTitle":"<役職>","worksFor":{"@id":"https://<domain>/#organization"},"description":"<経歴要約>","image":"https://<domain>/<photo>.jpg","knowsAbout":["<専門1>","<専門2>"],"sameAs":["<本人X>","<本人note/LinkedIn>","<登壇・著書ページ>"]}}
```
### FAQPage（表示FAQと一致する場合のみ）
```json
{"@context":"https://schema.org","@type":"FAQPage","mainEntity":[{"@type":"Question","name":"<ページに表示している質問文>","acceptedAnswer":{"@type":"Answer","text":"<表示している回答と同一>"}}]}
```

## 検証手順（PR前に必須）
1. JSONパース：全 `application/ld+json` を抽出し `json.loads` で構文検証。
2. スキーマ検証：Schema Markup Validator（validator.schema.org）で型・プロパティ誤り0。
3. Google 検証：Rich Results Test で対象タイプのエラー0（警告は記録）。廃止タイプはツールに出ない点に注意。
4. 整合チェック（自動）：`name`/`telephone`/`address` がエンティティ台帳と一致、`@id` 参照先が存在、`dateModified ≥ datePublished`、FAQ・価格・講座名が表示テキストに含まれる。価格・通貨・有効期限・日付の値が表示テキストと完全一致しない場合は1件でもPRを止める。
5. 公開後：Search Console の URL 検査（ライブテスト）→ 各拡張レポート（パンくず等）でエラー推移を確認。

## 出力
```
## JSON-LD 設計書
| ページ種別 | URL例 | 実装タイプ | @id | 状態(新規/修正/削除) | Google対応 |
## 差分（ファイル単位）
## 検証結果 | URL | JSON構文 | Schema Validator | Rich Results Test | 整合チェック |
## 廃止・非推奨タイプの扱い（残す/外す と理由）
## 削除した「AI専用」項目と、効果測定の対照ページ（あれば）
```
