---
name: "AIクローラー制御・llms.txt"
description: "robots.txtのAIボット許可・拒否、CDN/WAFブロック確認、sitemap.xml、SSR/レンダリング確認、llms.txt・llms-full.txt、Bing Webmaster Tools・IndexNow・Brave Search索引の確認や見直しをするとき。"
---
# AIクローラー制御・sitemap・SSR確認・llms.txt 実装

robots.txt / sitemap.xml / レンダリング / llms.txt / Bing・Brave の索引を、検索系AIには見える・学習系は方針どおり、という状態に揃える。差分はリポジトリへの変更案として作り、反映は aio-geo-github-pr-ship で行う。

## 1. ボット一覧（2026年時点の公式情報）
| 事業者 | robots.txtトークン | 役割 | robots.txt準拠 |
|---|---|---|---|
| Google | Googlebot | 検索（AIO / AI Mode 含む） | する |
| Google | Google-Extended | Gemini等の学習・非検索grounding制御（専用UAなし） | トークンとして機能 |
| Google | GoogleOther / Google-InspectionTool | R&D／URL検査・リッチリザルトテスト | する |
| OpenAI | OAI-SearchBot | ChatGPT 検索の表示 | する（反映 約24h） |
| OpenAI | GPTBot | 基盤モデル学習 | する |
| OpenAI | ChatGPT-User | ユーザー操作時の取得 | 適用されない場合あり |
| Anthropic | Claude-SearchBot | Claude 検索用インデックス | する |
| Anthropic | Claude-User | ユーザー質問時の取得 | する |
| Anthropic | ClaudeBot | 学習 | する（Crawl-delay可） |
| Perplexity | PerplexityBot | Perplexity 検索表示（学習には不使用） | する（反映 最大24h） |
| Perplexity | Perplexity-User | ユーザー起点の取得 | 概ね無視 |
| Apple | Applebot | Spotlight/Siri/Safari 検索・AI回答文脈 | する（Googlebot指示を継承） |
| Apple | Applebot-Extended | 学習拒否用（クロールしない） | トークンとして機能 |
| Microsoft | Bingbot | Bing / Copilot の検索・grounding | する |
| Brave | （独自UAなし） | Brave Search 索引（Claude の Web Search サブプロセッサー） | Googlebot が取得できないページは取得しない（Brave公式） |

注意：RFC 9309 では、ボットは自分のトークンに一致するグループだけに従い、一致がなければ `*` を使う。**名前付きグループを作ったら、`*` に書いた共通 Disallow（/admin/ 等）をそのグループにも再記載する。**

## 2. 方針パターン（クライアントに選んでもらう）
- **P-A 全面公開（既定推奨）**：検索系・学習系とも許可。最大の可視性。
- **P-B 検索は出る・学習は拒否**：`GPTBot`, `ClaudeBot`, `Google-Extended`, `Applebot-Extended` を Disallow。検索系は許可。
  - 学習と検索は別スイッチで判断する。AirOps データでは、学習用＋検索用の両方を拒否したサイトの ChatGPT 引用は1万回答あたり0.3件（比較群8.6件）、学習用だけの拒否では3.9件（比較群5.6件）（Kevin Indig, Growth Memo 2026-11-30）。`OAI-SearchBot` を止めると ChatGPT 検索からほぼ消える。
- **P-C AI機能から完全に退避**：上記＋`OAI-SearchBot`, `Claude-SearchBot`, `PerplexityBot` を拒否、Google は Search Console の Search generative AI を Exclude（robots.txt では AIO だけを止められない）。

### テンプレート（P-B）
```
# 学習用トークン（検索表示には影響しない）
User-agent: GPTBot
User-agent: ClaudeBot
User-agent: Google-Extended
User-agent: Applebot-Extended
Disallow: /

# 検索系（明示許可。共通の非公開パスは再記載）
User-agent: OAI-SearchBot
User-agent: Claude-SearchBot
User-agent: Claude-User
User-agent: PerplexityBot
Allow: /
Disallow: /admin/
Disallow: /api/

User-agent: *
Disallow: /admin/
Disallow: /api/

Sitemap: https://<本番ドメイン>/sitemap.xml
```
- AIO/AI Mode の入力を絞る `nosnippet` / `max-snippet` は、会員限定・個人情報など限定箇所だけに使う（通常ページに付けると可視性が落ちる）。部分除外は `data-nosnippet`（span/div/section、JSで後付けしない）。
- robots.txt でブロックしたURLの noindex は読まれない。消したいURLは「クロール許可＋noindex」。

## 3. CDN/WAF 確認
- 各ボットUAで `curl -s -o /dev/null -w "%{http_code}" -A "<UA>" https://<ドメイン>/` を実行。403/503/チャレンジHTMLなら CDN 側（例：Cloudflare の AI Crawl Control、Bot Fight Mode、Vercel/AWS WAF）を確認するようクライアントに依頼。
- CDN・ホスティングの「AIボット一括ブロック」は学習用と検索用を同時に止めることがある。ホスティング側のレート制限（例：ClaudeBot が 429 になる）も同じ手順で確認する。
- UAは偽装可能。サーバーログ検証は各社公開IPリスト（openai.com/searchbot.json、gptbot.json、perplexity.ai/perplexitybot.json、Applebot逆引き *.applebot.apple.com、Google common-crawlers.json）と突合。

## 4. sitemap.xml
チェック：
- 200応答・UTF-8・50,000URL / 50MB 以下、超える場合はサイトマップインデックス（**入れ子のインデックスは不可**）。
- 正規URLのみ（noindex・リダイレクト・404 を含めない）。
- `lastmod` は実際に内容が変わった日だけ（全URLが同じ日付・毎ビルド日付は NG）。
- robots.txt に `Sitemap:` 行。Search Console に送信（HTML サイトマップは送信不可）。
- フレームワーク別：Next.js `app/sitemap.ts`、Astro `@astrojs/sitemap`、WordPress はコア／SEOプラグイン。

## 5. SSR / レンダリング確認
- 判定手順：`curl -s <URL> | python3 -c "抽出: <h1>, 本文文字数, application/ld+json の有無"` と、ヘッドレス描画後の同指標を比較。
- 合格基準：初期HTMLに H1・本文の80%以上・JSON-LD・主要内部リンクが存在。
- 不合格時の改修方針：CSRのみのSPA → SSG/SSR/ISR へ（Next.js App Router のサーバーコンポーネント、Nuxt の SSR、Astro 等）。最低限、重要ページはプリレンダリング。
- Google は JS を描画できるが、OpenAI・Anthropic・Perplexity 等は実測で JS 非実行（2024-12 Vercel/MERJ）。

## 6. llms.txt / llms-full.txt
位置づけ：**Google 検索（AIO/AI Mode含む）は使わないと公式明言**。他社AI検索での引用効果も公式根拠なし。エージェントやコーディングAIが正確に読むための案内板として低コストで置く（P2）。

llms.txt v2.1 準拠テンプレート：
```
# <組織名>

> <組織が何者か・誰に何を提供しているかを1〜2文。固有名詞は正式表記>

Base URL: https://<本番ドメイン>/

- 正式名称: <...> / 所在地: <...> / 設立: <...>
- 問い合わせ: <URL>

## サービス
主要サービスの概要と詳細ページ。
- [サービス名A](services/a.md): 対象・提供形式・料金の目安
- [サービス名B](services/b.md): ...

## 研修・講座
- [講座一覧](courses/index.md): 開催形式・期間・対象者

## 会社情報
- [会社概要](about.md): 沿革・代表・所在地
- [実績・事例](cases/index.md): 公開可能な事例と数値（時点付き）
```
- 仕様：H1 が唯一の必須。H2 はファイルリスト専用、補足は H3 以下。リンク先は `.md` 版（`page.md` または `index.md`）を推奨。
- 各HTMLページに `<link rel="alternate" type="text/markdown" href="/page.md">` と `<link rel="describedby" href="/llms.txt">`（または HTTP `Link:` ヘッダー）。
- `llms-full.txt`：現行仕様（v2.1）には定義がない慣習。作る場合は全 `.md` を連結した派生物としてビルド時生成し、手書き保守しない。サイズが大きい場合は作らない判断も可。
- 内容は公開ページと完全一致させる（llms.txt だけに書いた情報・誇張は禁止）。

## 8. Bing Webmaster Tools / IndexNow（Copilot・Bing系AIへの到達）
位置づけ：Bing の索引は Copilot・Bing AI要約の根拠になる（Bing公式、<KNOWLEDGE_DIR>/aio-geo/research_sources.md B8・G1）。ChatGPT検索も Bing に依存するとの実務者観測が多いが OpenAI は明言していない。Google と別の索引なので、Google で弱いページが Bing で引用されることもある。
- 登録 【オーナー作業：要サインイン】：Bing Webmaster Tools に「GSCからインポート」で登録し、sitemap を送信する。Microsoft アカウントでのログインと登録はクライアントが行う（ボットは代行しない）。
- IndexNow：
  1. キーを生成し、`/<key>.txt`（中身もキー）をルートに置く。キーは公開値なのでシークレット扱いしない。
  2. 送信スクリプトを追加（例：`scripts/indexnow_ping.py`）。本番反映を確認後、実際に内容を変えたURLだけを `POST https://api.indexnow.org/indexnow`（JSON：host, key, keyLocation, urlList）で送る。
  3. 全URLの定期送信・内容が変わっていないURLの再送信はしない（鮮度偽装と同じ扱い）。送信は掲載・引用を保証しない（Bing公式）。
- 計測：週1回、AI Performance の引用数・引用ページ・grounding query・Citation Share を記録（aio-geo-gsc-analysis に渡す）。単日の急増→数日で消失は珍しくないため、判断は2週以上の推移で行う。
- 合格基準：主要ページが Bing の URL検査でインデックス済み、IndexNow 応答 200/202、AI Performance にデータあり（無ければ「データ不足」と記載）。

## 9. Brave Search 索引確認（Claude の検索経路）
- 根拠：Anthropic の Trust Center で Brave Search が Web Search サブプロセッサー（全製品）として掲載（<KNOWLEDGE_DIR>/aio-geo/research_sources.md G2）。TurboPuffer・Parallel も掲載され組み合わせ方は非公開。「Brave に出れば Claude に出る」とは書かない。
- 手順：
  1. search.brave.com で `site:<ドメイン>` と重要クエリ10個を検索し、表示URLと順位を記録。
  2. 出ない場合は Googlebot UA での取得可否を確認（Brave のクローラーは独自UAを名乗らず、Googlebot が取れないページは取らない＝robots.txt で Brave だけを個別制御する方法はない）。
  3. 取得に問題がなければ Brave の URL 提出フォームから主要URLを送る 【オーナー作業：要サインイン】（フォーム送信はクライアント承認後）。
  4. 除外したいページは `noindex`（robots.txt では索引から消えない）。

## 7. 出力
```
## クローラー制御 変更案
- 選択方針: P-A/P-B/P-C（理由）
- robots.txt 差分（before/after）
- UA別到達テスト結果表 | UA | ステータス | 判定 |
- sitemap 所見と差分
- SSR 判定表 | URL | 初期HTML本文率 | JSON-LD | 判定 | 改修方針 |
- llms.txt / .md 生成方針（生成スクリプトの場所）
- Bing：Webmaster Tools 登録状況（オーナー作業の要否）、IndexNow キー配置・送信スクリプト・応答コード
- Brave 索引表 | クエリ | Brave表示URL | 順位 | Claude引用有無（citation-monitor） |
- 反映先: aio-geo-github-pr-ship に渡すファイル一覧
```
