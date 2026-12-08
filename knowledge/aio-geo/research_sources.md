# AIO・GEO究極対策ボット 一次情報リサーチ（2026-12-03 JST 時点）

- 調査方法: WebSearch / WebFetch で確認できたURLのみ掲載（推測・未確認の数値は載せていない）。WebFetch で本文全体を確認したもの：A1, A3, A5〜A8, A11, A16, A19, A20, B2, B4, B5, B10, C1, C2, D1, D2。それ以外は検索結果に出た公式ページ本文の抜粋（引用部分）で確認。
- 区分: 【公式】=当事者企業の公式文書／【論文】=査読論文／【実測】=第三者の実測データ／【補助】=二次情報（公式の裏取り用）
- 確認済みソース数（重複URL除く）: 公式 32件（Google 20／AIクローラー・CDN・Bing 10／llms.txt 2）／論文 1件／実測 1件／補助 4件（合計 38件）

---

## A. Google Search Central（AI Overviews / AI Mode）

| # | 区分 | タイトル | URL | 確認した要点 |
|---|---|---|---|---|
| A1 | 公式 | Optimizing your website for generative AI features on Google Search（AI最適化ガイド） | https://developers.google.com/search/docs/fundamentals/ai-optimization-guide | 最終更新 2026-12-02。AI機能は検索のコアランキング・品質システム上に構築（RAG=grounding、query fan-out）。「AEO/GEOもGoogleから見ればSEO」。表示要件は「インデックス済み＋スニペット表示可能」＋Search Consoleで「Search generative AI」に含める設定。**llms.txt・特殊マークアップ・チャンク分割・AI向け書き換え・不自然な言及集め・構造化データの過信は不要**（Mythbusting節）。fan-outクエリ毎に量産ページを作るのは scaled content abuse 違反。非コモディティ（一次体験・独自視点）コンテンツ、正確性と更新、画像・動画、Merchant Center / Business Profile、エージェント対応（UCP等）に言及。 |
| A2 | 公式 | AI Features and Your Website（旧ページ） | https://developers.google.com/search/docs/appearance/ai-features | 2026-12-02 に A1 へ統合・リダイレクト（changelog記載）。今後はA1を正本とする。 |
| A3 | 公式 | Control how your content is used for generative AI at Google | https://developers.google.com/search/docs/fundamentals/gen-ai-controls | 最終更新 2026-11-24。制御は5種：①Search Console「Search generative AI control」（AIO/AI Mode/Discover生成AIの表示・groundingのみ。学習・通常検索順位には影響なし）②`Google-Extended`（Gemini等の学習・非検索grounding制限、検索順位に影響なし）③`GoogleOther` ④robots meta / `data-nosnippet` / `X-Robots-Tag`（`nosnippet`・`max-snippet`はAIO/AI Modeの直接入力も制限）⑤`noindex`。共通の学習拒否シグナル `user-agent: __usage_ai-training` を2027年初頭に対応予定。 |
| A4 | 公式 | Search generative AI control（Search Console ヘルプ） | https://support.google.com/webmasters/answer/16908024?hl=en | 2026-08-31 全世界展開。設定 > Search generative AI。Include（既定）/ Exclude / Inherit。除外すると表示・grounding・流入が全てゼロに。 |
| A5 | 公式 | Attribution and factuality in Search generative AI features | https://developers.google.com/search/docs/fundamentals/gen-ai-attribution-factuality | 引用リンク選定の4段階（検索インデックス結果→関連検索 fan-out→grounding＆corroboration→表示）。表示前に Web結果・データフィード・Knowledge Graph と照合。YMYL・速報で合意が無い場合は非表示。推奨：重要情報をテキストで置く、著者ページ/About、**内容が実質的に変わらない限り日付を変えない**。誤帰属はフィードバック、自ページの誤りは修正→再クロール依頼。 |
| A6 | 公式 | Latest documentation updates（changelog） | https://developers.google.com/search/updates | 2026年の主要変更：FAQリッチリザルト終了（2026-05-07表示停止、6月に文書削除）、Practice problem削除（2026-01）、llms.txtはGoogle検索では不使用と明記（2026-06-15）、生成AIコンテンツ利用ガイド更新（10/01）、生成AI制御・帰属ページ新設（11/24）、Google検索流入の識別ページ（11/12）、生成AIレポートのクリック/CTR・AIクエリグループ・インプレッションシェア（12/01）、`googsrc=ai-uk`（12/01）、AI Modeにエコシステムカルーセル（12/03）。 |
| A7 | 公式 | Robots meta tag / data-nosnippet / X-Robots-Tag 仕様 | https://developers.google.com/search/docs/crawling-indexing/robots-meta-tag | `nosnippet` は Web検索・画像・Discover・AIO・AI Mode 全てでスニペット停止＋AIO/AI Modeの直接入力に使わない。`max-snippet:[n]` は文字数上限＋AI入力量も制限。競合時は厳しい方が優先。`data-nosnippet` は span/div/section に付与、JSで後付けしない。robots.txtでブロックしたURLのmeta/ヘッダーは読まれない。 |
| A8 | 公式 | Google's common crawlers（Google-Extended 他） | https://developers.google.com/search/docs/crawling-indexing/google-common-crawlers | 最終更新 2026-11-24。`Google-Extended` は独立UAなし（robots.txtトークンのみの制御）。`Google-InspectionTool`（URL検査・リッチリザルトテスト）、`GoogleOther`、`Google-CloudVertexBot`。UAは偽装可能なのでIP/逆引き検証。 |
| A9 | 公式 | Deeper insights into your Search generative AI and property group performance in Search Console（ブログ 2026-12-01） | https://developers.google.com/search/blog/2026/12/search-generative-ai-insights | 生成AIパフォーマンスレポートにクリック・CTR追加。Insightsレポートに「生成AI機能」カード（上位/上昇/下降クエリグループ）とインプレッションシェア（0-20%…80-100%の5段階、100imp超のグループ）。プラットフォームプロパティ（YouTube/Instagram/TikTok/X）とプロパティグループ。クエリグループは段階展開中。 |
| A10 | 公式 | Generative AI performance report (Search)（ヘルプ） | https://support.google.com/webmasters/answer/16984139?hl=en | AIO＋AI Modeのクリック/表示/CTR。ディメンション：ページ・国・日付・デバイス。正規URLに集約。Search Labs・Geminiアプリは含まない。AIOとAI Modeの分離表示は不可（補助B4でも確認）。 |
| A11 | 公式 | How to be heard within the AI search conversation（ブログ 2026-12-01, Danny Sullivan） | https://developers.google.com/search/blog/2026/12/the-ai-search-conversation | AI Modeの平均クエリ長は従来の3倍。AI Mode検索の5件に1件が音声・画像・文書入力（マルチモーダル）。プラットフォーム参加・真正な会話参加（無開示の依頼投稿はNG）。Preferred Sources→「Favorites」に統合、利用7倍・クリック2倍。Search profile。 |
| A12 | 公式 | Identify Google Search traffic in analytics and logs | https://developers.google.com/search/docs/monitor-debug/identify-google-search-traffic | Referer は google ドメインのみ（クエリなし）。英国ユーザーのAI機能経由クリックには `googsrc=ai-uk` が付与（AIOとAI Modeの区別なし、英国のみ）。 |
| A13 | 公式 | Simplifying the search results page（ブログ 2025-06-12＋2025-09-08更新） | https://developers.google.com/search/blog/2025/06/simplifying-search-results | 段階的廃止：Course Info / Claim Review / Estimated Salary / Learning Video / Special Announcement / Vehicle Listing（Book Actionsは後に撤回）。順位には影響しない。Google外での利用は影響なし。 |
| A14 | 公式 | Update on our efforts to simplify the search results page（ブログ 2025-11-05） | https://developers.google.com/search/blog/2025/11/update-on-our-efforts | 2026年1月から追加の非サポートタイプをSearch Console/APIから削除（Practice problem、Datasetは Dataset Search 専用に）。 |
| A15 | 公式 | Structured data markup that Google Search supports（サーチギャラリー） | https://developers.google.com/search/docs/appearance/structured-data/search-gallery | 2026時点の一覧で確認できたもの（抜粋）：Article, Breadcrumb, Carousel, Course list, Dataset(Dataset Search専用), Discussion forum, Education Q&A, Employer aggregate rating, Event, Job posting, Local business, Movie, Recipe, Review snippet, Video。Organization・Profile page・Product系は個別ドキュメントで有効を確認（A16〜A18, A6）。**FAQは2026-06に文書削除済み**。 |
| A16 | 公式 | Organization structured data | https://developers.google.com/search/docs/appearance/structured-data/organization | 必須プロパティなし。トップページ等に置き、`name`/`url`/`logo`/`sameAs`/`description`/`email`/`telephone`/`address`/`vatID`/`iso6523Code` 等を可能な限り。Rich Results Test→URL検査→サイトマップ（Sitemap API）の手順。 |
| A17 | 公式 | Course list structured data | https://developers.google.com/search/docs/appearance/structured-data/course | 単体のCourse Infoは廃止済み。Course listは有効：3件以上のCourse（name, description, provider推奨）＋ItemList/ListItem（position, url）。 |
| A18 | 公式 | Profile page structured data | https://developers.google.com/search/docs/appearance/structured-data/profile-page | `ProfilePage` の `mainEntity` に Person または Organization。著者・講師ページのE-E-A-T補強に使う。 |
| A19 | 公式 | Search Analytics: query（Search Console API） | https://developers.google.com/webmaster-tools/v1/searchanalytics/query | 最終更新 2026-11-16。`type`: web / image / video / news / googleNews / discover / **webMultimodal**（Lens・Circle to Search）。`dimensions`: date/hour/query/page/country/device/searchAppearance。`rowLimit` 最大25,000＋`startRow`でページング。`dataState`: final/all/hourly_all。生成AI専用の切り分けは**API非対応**（UIのみ。補助B4で確認）。 |
| A20 | 公式 | Search Console API Usage Limits | https://developers.google.com/webmaster-tools/limits | Search Analytics：サイト毎1,200 QPM、page×queryは高負荷。URL検査：**サイト毎 2,000 QPD / 600 QPM**。 |

## B. AI検索クローラー（公式ユーザーエージェント）

| # | 区分 | タイトル | URL | 確認した要点 |
|---|---|---|---|---|
| B1 | 公式 | Overview of OpenAI Crawlers | https://developers.openai.com/api/docs/bots | `OAI-SearchBot`（ChatGPT検索に表示。拒否するとChatGPT検索回答に出ない。ナビリンクは残り得る）／`GPTBot`（基盤モデル学習）／`ChatGPT-User`（ユーザー操作・Custom GPT時の取得。**robots.txtが適用されない場合あり**）／`OAI-AdsBot`（広告LP検証）。各設定は独立。反映に約24時間。IPリスト：openai.com/searchbot.json, gptbot.json。 |
| B2 | 公式 | OpenAI Publishers and Developers FAQ（Web Archive 2026-10-04版） | https://web.archive.org/web/20261004224023/https://help.openai.com/en/articles/12627856-publishers-and-developers-faq | ChatGPT検索からの流入には `utm_source=chatgpt.com` が自動付与。拒否ページでもリンク・タイトルのみ表示され得る→完全に消すなら `noindex`（クロール許可が前提）。Atlasエージェントは ARIA を利用。※本家URLはfetch時302のためアーカイブで確認。 |
| B3 | 公式 | Anthropic: Does Anthropic crawl data from the web…（Claude Help Center） | https://support.claude.com/en/articles/8896518-does-anthropic-crawl-data-from-the-web-and-how-can-site-owners-block-the-crawler | `ClaudeBot`（学習）／`Claude-User`（ユーザー質問時の取得）／`Claude-SearchBot`（検索品質向上のためのインデックス）。3つともrobots.txt準拠、Crawl-delay対応。サブドメイン毎に設定。IPブロックは非推奨。2026-10-30から機械可読な学習可否シグナルにも対応開始。 |
| B4 | 公式 | Perplexity Crawlers | https://docs.perplexity.ai/guides/bots | `PerplexityBot`（検索表示用。基盤モデル学習には使わない）／`Perplexity-User`（ユーザー起点の取得。**robots.txtを概ね無視**）。IPリスト公開、WAF（Cloudflare/AWS）許可手順、反映最大24時間。 |
| B5 | 公式 | About Applebot（Apple Support, 2026-09-04） | https://support.apple.com/en-us/119829 | `Applebot`（Spotlight/Siri/Safari検索＋生成AIの文脈にも使用）。`Applebot-Extended` は**クロールしない**制御用トークン（学習拒否）。AI回答への利用拒否は `nosnippet`。`isAccessibleForFree:false` はAI文脈に使わない。Googlebot向け指示を継承。JSレンダリングあり、Crawl-delay非対応。 |
| B6 | 公式 | Cloudflare AI Crawler and Agent access policies | https://developers.cloudflare.com/bots/additional-configurations/block-ai-bots/ | Cloudflare配下サイトは robots.txt とは別にWAF/AI Crawl Controlでブロックされ得る。新規ドメインはSearch/Agent/Training とも既定Allow。管理robots.txtはBot Preference Sync有効時のみ。**robots.txtが許可でもCDNで弾かれていないか要確認**。 |
| B7 | 公式 | Cloudflare managed robots.txt | https://developers.cloudflare.com/bots/additional-configurations/managed-robots-txt/ | 管理robots.txt / Content Signals Policy の挿入条件。 |
| B8 | 公式 | Bing Webmaster Tools AI Performance（ヘルプ） | https://www2.bing.com/webmasters/help/ai-performance-9f8e7d6c | Copilot・Bing AI要約・一部パートナーAIでの引用回数、引用ページ、grounding query。日次更新・サンプリング。API無し（UIのみ、補助で確認）。 |
| B9 | 公式 | Introducing AI Performance in Bing Webmaster Tools（2026-02） | https://blogs.bing.com/webmaster/2026/2/Introducing-AI-Performance-in-Bing-Webmaster-Tools-Public-Preview/ | AI Performanceレポートの公開プレビュー開始。 |
| B10 | 公式 | New AI Visibility Insights in Bing Webmaster Tools（2026-06-16） | https://blogs.bing.com/search/2026/6/New-AI-Visibility-Insights-in-Bing-Webmaster-Tools-Intents-Topics-Citation-Share-Compare/ | Intents・Topics・**Citation Share**（grounding query毎の全引用中の自社比率。競合ドメインは非開示）・Compare（期間比較）。 |

## C. llms.txt / llms-full.txt

| # | 区分 | タイトル | URL | 確認した要点 |
|---|---|---|---|---|
| C1 | 公式 | The /llms.txt file, v2.1（llmstxt.org, Jeremy Howard） | https://llmstxt.org/ | 構成：H1（必須・唯一）→引用ブロック要約→任意 `Base URL:` 行→詳細（H3以下可）→H2区切りのファイルリスト `[name](url): notes`。ルート以外のサブパスにも設置可（最も具体的なものが優先）。各ページの `.md` 版、`<link rel="alternate" type="text/markdown">` と `rel="describedby"`（またはHTTP `Link:` ヘッダー）を推奨。用途は主に**推論時のエージェント参照**（学習ではない）。Lighthouseのエージェント閲覧監査がllms.txtを確認、Yoast/AIOSEO/Wix等が自動生成。 |
| C2 | 公式 | llms.txt Changes（v2: 2026-08 / v2.1: 2026-11） | https://llmstxt.org/changes.html | v2で `llms_txt2ctx` 等のコンテキスト展開ツールは仕様外に。`Optional`節の特別な意味は v2.1 で削除。**`llms-full.txt` は現行仕様本文に定義なし**（コミュニティ／ドキュメント基盤の慣習。Mintlify等が生成）。 |
| C3 | 公式 | Google AI最適化ガイド Mythbusting（A1）＋changelog 2026-06-15（A6） | https://developers.google.com/search/docs/fundamentals/ai-optimization-guide | **Google検索（AIO/AI Mode含む）はllms.txtを使わない。置いても順位・表示に益も害もない。** |
| C4 | 公式 | OpenAI / Perplexity の開発者ドキュメント自体がllms.txtを公開 | https://developers.openai.com/api/docs/bots ／ https://docs.perplexity.ai/guides/bots | ページ冒頭に「完全な索引は llms.txt」と記載＝**開発ドキュメントでの採用**は確認。ただし両社とも「検索の表示・引用に llms.txt を使う」とは公式に明言していない。 |

**現実的な位置づけ**：llms.txt は「エージェント・コーディングAIが自社情報を正確に読むための案内板」としては低コストで置く価値あり。ただし Google AIO/AI Mode の可視性には無関係（公式明言）、ChatGPT/Perplexity/Claude の検索引用への効果も公式根拠なし。**優先度は robots.txt許可・SSR・構造化データ・本文改善より下**に置く。

## D. GEO 研究・実務知見

| # | 区分 | タイトル | URL | 確認した要点 |
|---|---|---|---|---|
| D1 | 論文 | GEO: Generative Engine Optimization（Aggarwal ほか, KDD 2024, DOI 10.1145/3637528.3671900） | https://arxiv.org/abs/2311.09735 | GEO-bench 10,000クエリ。9手法を比較。**Quotation Addition（信頼できる出典からの引用）・Statistics Addition（定量データ）・Cite Sources（出典明記）** が上位で可視性30〜40%向上（最大約41%：Position-Adjusted Word Count）。Fluency Optimization／Easy-to-Understand も15〜30%向上。**Keyword Stuffingはほぼ効果なし**。**検索順位が低いサイトほど効果大**（5位の Cite Sources で+115.1%）。ドメイン別に効く手法が異なる（例：法律・政府は統計、歴史は引用）。Fluency＋Statistics の組合せが最良。Perplexity.ai実機でも Quotation Addition が+22%。 |
| D2 | 実測 | The rise of the AI crawler（Vercel × MERJ, 2024-12-17） | https://vercel.com/blog/the-rise-of-the-ai-crawler | OpenAI（OAI-SearchBot/ChatGPT-User/GPTBot）・ClaudeBot・PerplexityBot・Meta・Bytespider・CCBot は**JSを実行しない**＝CSR本文は見えない。Gemini（Googlebot基盤）とApplebotはレンダリング可。AIクローラーの404率34%超→リダイレクト・サイトマップ整備が重要。SSR/SSG/ISR推奨。※2024年末の実測で、各社公式は2026時点でもレンダリング可否を明言していない（補助で確認）。 |

## E. Search Console 実務（AIO影響分析）

| # | 区分 | 根拠 | 実務手法 |
|---|---|---|---|
| E1 | 公式 | A1「Measure visibility…」節 | 高CTRページの分析、Compare（期間比較）で継続流入/一過性を判別、Insightsの上昇クエリグループで次の企画、**コア事業トピックのインプレッションシェアが低ければ改善対象**、プラットフォームプロパティ連携。 |
| E2 | 公式 | A9 / A10 | 生成AIパフォーマンスレポート（クリック・表示・CTR、ページ別）。AIOとAI Modeは合算。 |
| E3 | 公式 | A19 / A20 | 通常Performance（web）APIで「表示↑×CTR↓」「平均順位4〜20位」を抽出。期間比較（28日×2、前年同期）。page×queryは高負荷なので分割取得。URL検査APIは2,000件/日/サイト。 |
| E4 | 公式 | A6（2026-11-27 サイトマップ文書） | ネストしたサイトマップインデックス非対応、HTMLサイトマップはSearch Consoleに送信不可。 |
| E5 | 公式 | A5 | 実質的変更がない限り日付を更新しない（鮮度偽装NG）。 |

## F. 補助（二次情報・公式の裏取りのみに使用）

| # | URL | 用途 |
|---|---|---|
| F1 | https://www.searchenginejournal.com/google-deprecates-practice-problem-structured-data-in-search/560076/ | Practice problem廃止・Dataset明確化の裏取り |
| F2 | https://searchengineland.com/google-search-console-adds-ai-click-data-query-groups-impression-share-more-503204 | AIOとAI Modeを分離できない点の裏取り |
| F3 | https://searchengineland.com/anthropic-claude-bots-470171 | Anthropic 3ボットの裏取り |
| F4 | https://www.ai-visibility-api.com/blog/integration/search-console-api-ai-overviews-and-ai-mode | 生成AIデータがAPIで分離取得できない点（二次情報。公式API文書にも該当フィールドなしを確認） |

---

## 重要ポイント（ボット設計に反映する原則）

1. **AIO/AI ModeはSEOの延長**：インデックス＋スニペット可＋Search Console「Search generative AI」=Include が前提。特別なAIマークアップは不要（Google公式）。
2. **ブロック設計は「検索用」と「学習用」を分ける**：検索可視性を保ちつつ学習のみ拒否する場合は `GPTBot` / `ClaudeBot` / `Google-Extended` / `Applebot-Extended` を拒否し、`OAI-SearchBot` / `Claude-SearchBot` / `Claude-User` / `PerplexityBot` / `Googlebot` / `Bingbot` / `Applebot` は許可。`nosnippet` / `max-snippet` はAIO入力も削るので乱用しない。
3. **CDN/WAFの実ブロック**を必ず確認（robots.txtが許可でもCloudflare等で403になっていないか）。
4. **SSR必須**：Google以外の主要AIクローラーはJS非実行（実測）。本文・見出し・JSON-LD・ナビは初期HTMLに。
5. **構造化データは2026年の対応表で選ぶ**：FAQ（2026-05終了）・Course Info・Practice problem・Learning Video等はGoogleリッチリザルト対象外。Organization / Article / BreadcrumbList / ProfilePage / Course list / Event / LocalBusiness / Video 等は有効。表示内容と一致させる。
6. **GEOの実証要素**：出典明記・信頼できる引用・定量データ・読みやすさ。キーワード詰め込みは無効。下位順位サイトほど効く。
7. **Googleが明確にNGとするもの**：fan-outクエリ毎の量産ページ（scaled content abuse）、無開示の言及集め、内容変更なしの日付更新。
8. **計測は複数一次ソースの併用**：GSC 生成AIレポート＋Insights（インプレッションシェア）、Bing AI Performance（Citation Share）、GA4の `utm_source=chatgpt.com` 等リファラー、手動プロンプトパネル。
9. **llms.txtは「置いて損はないが過大評価しない」**：Google不使用を明言、他社検索での効果は公式根拠なし。

## G. 2026-12-07 追加（X調査 TOP10 反映分、JST）
出典の詳細と採否理由：reports/x-aio-geo-top10-2026-12-07.md

| ID | 種別 | 資料 | URL | 要点 |
|---|---|---|---|---|
| G1 | 公式 | Bing：AI Performance（2026-02 公開プレビュー）／IndexNow | https://blogs.bing.com/webmaster/2026/2/Introducing-AI-Performance-in-Bing-Webmaster-Tools-Public-Preview/ ／ https://www2.bing.com/webmasters/help/ai-performance-9f8e7d6c ／ https://www.indexnow.org/ | IndexNow は追加・更新・削除をBingに通知。掲載・引用は保証しない。AI Performance は Copilot・Bing AI要約・一部パートナーが対象（ChatGPTは対象外）。「ChatGPT検索がBingに依存」は実務者観測で OpenAI 未明言。 |
| G2 | 公式 | Anthropic Trust Center（Subprocessors） | https://trust.anthropic.com/ | Brave Search・TurboPuffer・Parallel が Web Search サブプロセッサー。組み合わせ方は非公開。裏取り：https://simonwillison.net/2025/Mar/21/anthropic-use-brave/ ／ https://techcrunch.com/2025/03/21/anthropic-appears-to-be-using-brave-to-power-web-searches-for-its-claude-chatbot/ |
| G3 | 公式 | Brave Search クローラー説明 | https://search.brave.com/help/brave-search-crawler | 独自UAなし。Googlebot が取得できないページは取得しない。除外は noindex。 |
| G4 | 報道（公式発表の写真） | Google Explains Where Structured Data Fits In AI Mode（SEJ 2026-12-04、Search Central Live Zurich） | https://www.searchenginejournal.com/google-shows-how-structured-data-reaches-ai-mode-answers/600308/ | AI Mode は JSON-LD を直接読まず、整形済みの索引エンティティを使う。価格・通貨・期限・ISO日付・安定IDは構造化データが優位。返品ポリシーの @id 横断参照は「近日対応」。公式文書化はまだ。 |
| G5 | 実測 | Ahrefs：We Tracked 1,885 Pages Adding Schema | https://ahrefs.com/blog/schema-ai-citations/ | JSON-LD 追加1,885ページ×対照4,000、前後30日で ChatGPT・AI Mode の引用変化は誤差範囲。 |
| G6 | 公式 | Google：How to be heard within the AI search conversation（2026-12-01）／Search profile バッジ／changelog 2026-12-04 | https://developers.google.com/search/blog/2026/12/the-ai-search-conversation ／ https://developers.google.com/search/docs/appearance/search-profiles ／ https://developers.google.com/search/updates | Favorites（旧 Preferred Sources＋Discoverフォロー）。お気に入りユーザーには AI Mode/AIO で補足リンク表示・バッジ。`google-favorites-btn` と `data-label`（default/source/creator）。 |
| G7 | 公式 | OpenAI：Introducing Businesses in ChatGPT（2026-11-10、11-19更新）／ヘルプ | https://openai.com/index/introducing-businesses-chatgpt/ ／ https://help.openai.com/en/articles/20001635-setting-up-your-business-on-chatgpt | Business Hub で申請・認証、言及数・クリック・discovery topics（集計値）。米国外のオンライン事業者も対象。国別一覧なし。Persona 本人確認あり。 |
| G8 | 実測（ベンダー） | Grow and Convert（15,000回答）／Semrush カテゴリーエントリーポイント実験 | https://x.com/ashleyrcummings/status/2107189815594917956 ／ https://x.com/semrush/status/2093377343121186878 | 言及回答の87%が自社サイトを出典に含む。買い手の状況起点の記事で SoV 15%→26%。 |
| G9 | 実測 | Ahrefs：How Stable Are AI Citations?（2026-10-29） | https://ahrefs.com/blog/how-stable-are-ai-citations/ | 37,500引用×20日。翌日消失 AIO 50%・AI Mode 58%・ChatGPT 59%・Gemini 81%・Copilot 83%。消失の約75%が復帰。「7日中何日」で測る推奨。 |
| G10 | 実測（相関） | SISTRIX：Citation Worthiness（96,418URL、DACH） | https://www.sistrix.com/blog/citation-worthiness-study/ | 目次1.7倍・Article schema 1.6倍・FAQ schema 1.5倍、llms.txt 効果なし。相関のみ。 |
| G11 | 実測 | Kevin Indig：ChatGPT 引用の44%がページ冒頭30%（SEL） | https://searchengineland.com/chatgpt-citations-content-study-469483 | 120万回答・18,012引用。冒頭30% 44.2%／中盤31.1%／終盤24.7%。 |
| G12 | 実測（ベンダー） | Semrush：AI citations to social media & UGC（2026-11） | https://www.semrush.com/blog/ai-citations-social-media-ugc/ | 米国18ドメイン。AIO の UGC 引用の45%が YouTube、ChatGPT は Reddit 52%。Google系は+52%、ChatGPTは−44%。 |
| G13 | 実測（ベンダー） | AirOps データ（Kevin Indig, Growth Memo 2026-11-30） | https://www.growth-memo.com/p/the-impact-of-blocking-ai-training | 学習＋検索ボット両方拒否で ChatGPT 引用 0.3/1万回答（比較8.6）、学習のみ拒否 3.9（比較5.6）。 |
| G14 | 実測（ベンダー） | Babel42（11,147推薦）／Surfer（289,105URL）／Semrush LinkedIn（325,000プロンプト） | https://x.com/iguptapankaj/status/2123411663411913193 ／ https://x.com/alexgroberman/status/2103476987780341867 ／ https://x.com/Kevin_Indig/status/2125916500611698722 | 推薦ブランドの自社サイト引用は15%。推薦順位は引用元での言及割合と相関。LinkedIn 引用は ChatGPT/AI Mode で個人投稿59%。 |
| G15 | 実測 | Ahrefs：AIO と AI Mode の引用URL一致 13.7%（54万クエリ） | https://x.com/ConnorHoughton6/status/2129531874020114482 | 同じ Google でも別チャネルとして計測する根拠。 |
