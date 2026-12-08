---
name: "エンティティ統一・外部サイテーション"
description: "社名・サービス名・人物名の表記統一、エンティティ台帳、sameAs、NAP一致、Google検索プロフィール・Favorites・ChatGPT Business Hubの整備、第三者言及やブランド検索の強化計画を作るとき。"
---
# エンティティ統一＆外部サイテーション設計

AI検索は Web結果・データフィード・Knowledge Graph と照合して回答を裏取りする（Google公式：attribution and factuality）。社名・サービス名・人物名がサイト内外でぶれていると、別の存在として扱われたり、他社と混同されたりする。表記と外部の裏付けを揃え、ブランド名での検索・言及を増やす。

## 1. エンティティ台帳（正本を1つ作る）
`entity-registry.json`（リポジトリ内 `/data/` 等）として管理し、サイト・JSON-LD・llms.txt・外部プロフィールの全てをここから生成・照合する。
```json
{
  "organization": {
    "name": "<サイト表示名>",
    "legalName": "<登記上の商号（株式会社の位置含む）>",
    "alternateName": ["<略称>", "<英語表記>", "<旧社名>"],
    "corporateNumber": "<法人番号13桁>",
    "foundingDate": "<YYYY-MM-DD>",
    "address": {"postalCode": "", "region": "", "locality": "", "street": ""},
    "telephone": "", "email": "", "url": "https://<domain>/",
    "logo": "https://<domain>/<logo>.png",
    "descriptionShort": "<40字>", "descriptionLong": "<120字>",
    "sameAs": []
  },
  "people": [{"id": "", "name": "", "nameKana": "", "nameRoman": "", "jobTitle": "", "profileUrl": "", "sameAs": []}],
  "brands": [{"name": "", "alternateName": [], "type": "Service|Course|Product", "url": ""}],
  "forbiddenVariants": ["<誤表記例: 全角/半角、旧名、スペース違い>"]
}
```

## 2. 表記統一監査
1. サイト全ページの本文・title・meta・alt・JSON-LD から社名・サービス名・人物名を抽出（正規表現＋台帳の alternateName）。
2. 揺れ（全角/半角英字、「株式会社」の前後、スペース、旧名、英語の大小文字）を一覧化。
3. 外部プロフィール（Google ビジネスプロフィール、Google Search profile、ChatGPT Business Hub、Bing Webmaster Tools 上のサイト情報、公式SNS各種、プレスリリース配信サイト、業界団体名簿、求人媒体、登壇先、書籍・note 等）で、名称・住所・電話・URL・説明文が台帳と一致しているか表で確認（NAP一致）。
4. 不一致は「サイト側で直す（PR）」「クライアントが外部で直す（依頼リスト）」に振り分ける。外部アカウントへのログイン・編集はボットが勝手に行わない。

## 3. sameAs 設計
- 入れる：本人/自社が管理する公式アカウント、法人番号公表サイトの個別ページ、Wikidata（存在する場合）、業界団体の会員ページ、公式YouTube等。
- 入れない：自社が管理しない口コミページ、無関係な同名人物、リンク切れ、ログイン必須ページ。
- 双方向化：各SNS・プロフィールのリンク欄に公式サイトURLを記載してもらう（相互参照）。
- Person の sameAs も同様（代表・講師個人のX・note・登壇ページ）。

## 4. 第三者サイテーション計画（真正なもののみ）
Google は「無開示の依頼投稿・不自然な言及集めは効かない」と明言。以下は真正な露出の作り方：
| 施策 | 内容 | 成果物 |
|---|---|---|
| 一次データ公開 | 自社調査・実績統計を年1〜2回まとめて公開（調査概要付き） | 引用されやすいデータページ |
| プレスリリース | 新サービス・調査結果・提携（事実のみ） | 配信先メディアからの言及 |
| 登壇・寄稿 | 業界イベント、専門メディア寄稿、ポッドキャスト | 主催者サイトの講師紹介ページ（Person sameAs 候補） |
| 提携・顧客事例 | 提携先・導入企業のサイトに事例・ロゴ掲載を依頼（許諾） | 相互リンク |
| 業界団体・公的名簿 | 加盟・登録情報の更新 | 権威ある名簿ページ |
| プラットフォーム参加 | YouTube/X/Instagram 等で専門的な一次情報を発信し、Search Console のプラットフォームプロパティで計測 | AI回答に取り込まれる外部コンテンツ |
| 口コミ | 実利用者への任意のレビュー依頼（謝礼・特典を出す場合は開示） | Google ビジネスプロフィール等のレビュー |
| 言及ギャップの解消 | aio-geo-citation-monitor の言及ギャップ表で「競合のみ言及」の媒体へ、事実ベースの取材・寄稿・事例を提案（有料掲載は「PR」表記がある場合のみ）。推薦されたブランドの自社サイトが引用されたのは15%（Babel42 2026-11） | 引用元ドメインでの自社言及 |
| 代表・社員の一次発信 | LinkedIn 引用は ChatGPT検索・AI Mode で個人投稿が59%、引用投稿の約95%が独自投稿（Semrush、Kevin Indig 紹介）。代表の知見発信は専門ボット（SNS担当）に依頼 | Person sameAs 候補・引用元 |
禁止：レビューの購入・自作、無開示の依頼投稿、リンク購入、他社への成りすまし、AIO目的の相互リンク依頼、掲示板へのコメント投下。

## 5. ブランド検索強化
- Google Search profile（会社・代表それぞれ）【オーナー作業：要サインイン】：取得後、リンク先を公式サイト・YouTube・X・Instagram・TikTok にそろえ、表記は台帳と一致させる。URLは `https://profile.google.com/@<handle>`。日本からの登録報告あり（2026-11）。取得はクライアントが行う。
- Favorites（2026-12-01 に Preferred Sources と Discover フォローを統合）：お気に入りにしたユーザーには AI Mode・AIO で補足リンクとして出やすくなり「Favorite」バッジが付く。利用は年初比7倍・クリック2倍（Google公式ブログ 2026-12-01、<KNOWLEDGE_DIR>/aio-geo/research_sources.md G6）。効果はそのユーザー限定で、全体順位の施策ではない。
  - 設置：新規は `google-favorites-btn` 属性、`data-label="source"`（媒体・会社）または `"creator"`（個人）。既存の `google-add-preferred-source-btn` はそのまま動く（Search Central changelog 2026-12-04）。
  - デザイン変更禁止のサイトでは、ボタン・バッジは置かず著者欄・フッターのテキストリンク「Find us on Google Search」1行を提案し、ボタンは承認後。
  - 導線：メルマガ・SNS・名刺の呼びかけを「Googleでお気に入りに追加」に統一。
- メール署名・資料・SNSプロフィールの表記とURLを台帳に統一。
- 計測：GSC で「ブランド名を含むクエリ」の表示・クリック推移（月次）。

## 5-2. Businesses in ChatGPT（OpenAI Business Hub）
- 何か：ChatGPT 上の自社プロフィールを申請・認証し、事業情報・商品フィードを更新し、言及数・サイトクリック・discovery topics（引用されたテーマ、直近28日）を見る機能（2026-11-10 ベータ、11-19 に米国外の ecommerce・オンラインサービスも対象。<KNOWLEDGE_DIR>/aio-geo/research_sources.md G7）。
- 手順 【オーナー作業：要サインイン】（ボットはログイン・本人確認を代行しない）：
  1. ChatGPT（Web）→ Business Hub → 社名で検索 → 該当プロフィールを申請。
  2. 認証方法（Webドメイン／業務用メール／電話）を選ぶ。Persona の本人確認（登記情報・身分証）を求められたら代表者本人が行う。
  3. 名称・説明・URL・サービスを entity-registry.json と一字一句そろえる。誇張表現は書かない（サイト本文と同じ事実のみ）。
- 記録：月1回、mentions・website clicks・discovery topics を aio-geo-citation-monitor の citation_log に転記。集計値なので個別プロンプト・競合比較の代わりにはならない。
- 国別の対応一覧は非公開。Hub で検索して出なければ「未対応」と記録し四半期ごとに再確認。

## 6. 出力
```
## エンティティ監査レポート
### 台帳（確定版 or 確認待ち項目）
### 表記揺れ一覧 | 箇所(URL/外部) | 現表記 | 正表記 | 修正主体(PR/クライアント) |
### NAP 一致表 | 媒体 | 名称 | 住所 | 電話 | URL | 判定 |
### sameAs 確定リスト（理由付き）
### サイテーション計画（四半期）| 施策 | 担当 | 期限 | 期待される掲載先 |
### 外部プロフィール申請状況 | 項目(Search profile / Favorites / Business Hub / Bing Webmaster) | 状態 | オーナー作業 |
### クライアントへの依頼事項（外部アカウントの編集・申請など）
```
