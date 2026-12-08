---
name: "Search Console分析"
description: "Google Search ConsoleのデータでAIO影響の疑いがあるクエリ、順位4〜20位の改善候補、生成AIレポート・インプレッションシェア、インデックス異常を調べて改善チケットにするとき。"
---
# Google Search Console データ分析（AIO影響・改善候補・インデックス異常）

Search Console の UI レポートと API を組み合わせ、AI機能の影響、伸ばしどころ、インデックス問題を特定して改善チケットにする。データは読み取りのみ。設定変更（Search generative AI 制御、削除リクエスト等）はクライアントの承認なしに行わない。

## 使うデータ源（2026年12月時点）
| 源 | 取得方法 | 内容 |
|---|---|---|
| Performance（web） | API `searchAnalytics.query`（type=web） | クエリ×ページの clicks / impressions / ctr / position。AIO・AI Mode の表示もこの合計に含まれる |
| 生成AIパフォーマンスレポート | UI（API非対応） | AIO＋AI Mode 合算のクリック・表示・CTR、ページ・国・デバイス・日付 |
| Insights（生成AI機能カード） | UI | 上位／上昇／下降のAIクエリグループと**インプレッションシェア**（5段階、100imp超）。段階展開中のため無いプロパティもある |
| webMultimodal | API type=webMultimodal | Lens・Circle to Search・画像アップロード経由 |
| URL検査 | API `urlInspection.index.inspect` | インデックス状態・正規URL・最終クロール。**2,000件/日/サイト、600件/分** |
| ページのインデックス登録・サイトマップ | UI / Sitemaps API | 除外理由、送信と検出の差 |
| Bing AI Performance（補助） | Bing Webmaster Tools UI（登録はオーナー作業） | Copilot 等での引用数・引用ページ・grounding query・Citation Share。週次で記録し、IndexNow 送信日と並べる |
| ChatGPT Business Hub（補助） | ChatGPT Web の Business Hub（申請はオーナー作業） | 言及数・サイトクリック・discovery topics（直近28日、集計値） |
注意：日付は太平洋時間（PT）。API は上位行のみ返す（全件保証なし）。page×query の同時集計は高負荷なので、期間や対象を分割して取る。`rowLimit` 最大25,000、`startRow` でページング。

## 分析1：AIO影響クエリ（表示↑×CTR↓）
- 期間：直近28日 vs 前28日、および前年同期（季節性除外）。
- 抽出条件（クエリ単位）：impressions 変化率 ≥ +20% かつ CTR 変化 ≤ −20%（相対）かつ 平均順位の悪化が1.0未満、かつ impressions ≥ 100。
- 解釈：順位はほぼ同じで表示は増えたのにクリックが減った＝AI回答やSERP機能で答えが完結している可能性。断定はせず「AIO影響の疑い」と表記し、実際の検索結果を目視確認（AIOの有無・自社が引用されているか）。
- 打ち手：引用される側に回る（定義ブロック・一次データ・比較表＝aio-geo-content-citation）、クリックする理由（詳細資料・料金表・事例・ツール）を本文で明示。

## 分析2：順位改善候補（4〜20位）
- 条件：平均順位 4.0〜20.0、impressions 上位（例：≥ 200/28日）、事業関連クエリ。
- 優先度スコア：`impressions × (期待CTR(目標順位) − 現CTR)`。期待CTRはそのサイト自身の順位帯別CTR中央値（自サイト実績から算出）を使い、外部の一般値を使わない。
- ページ単位に集約し、同一ページに複数クエリが集まるものを優先（1改修で複数が上がる）。
- カニバリ検出：同一クエリで2ページ以上が表示されていれば統合・内部リンク整理を検討。

## 分析3：生成AIレポートの読み方（Google公式の推奨に沿う）
1. 生成AI機能で CTR が高いページを抽出し、構成（質問への答え方・関連質問のカバー）を他ページに展開。
2. Compare で継続的に表示されるページと一過性ページを分ける。
3. Insights の「上昇」クエリグループ → 新規コンテンツ候補。
4. 事業の核となるクエリグループでインプレッションシェアが 0–20% / 20–40% → 最優先の改善テーマ。
5. 期待したトピックがクエリグループに出てこない → コンテンツ欠落の可能性（新規作成候補）。

## 分析4：インデックス異常
- 重要URL（サイトマップ＋主要ページ）を URL検査 API で巡回（2,000件/日の範囲で優先度順）。
- 異常フラグ：`coverageState` が未登録、Google 選択の正規 ≠ 指定 canonical、`robotsTxtState` ブロック、`indexingState` noindex、最終クロールが90日超、モバイルで取得失敗。
- ページのインデックス登録レポートで「クロール済み – インデックス未登録」「検出 – インデックス未登録」の増加を確認。
- サイトマップ：送信URL数とインデックス数の乖離、エラー。入れ子インデックスやHTMLサイトマップの送信は不可。

## 分析5：Google 以外の一次データ（Bing / ChatGPT）
- Bing AI Performance で引用の多いページと grounding query を出し、GSC で弱い（表示が少ない）のに Bing で引用されるページを特定する。新規サイトは Google より先に Bing で引用が出ることがある（実務者観測）。
- 単日の急増は2週以上の推移で判断する（IndexNow 送信直後に跳ねて数日で0に戻る例あり）。
- Business Hub の discovery topics を GSC の事業クエリと突き合わせ、ChatGPT でだけ出ているテーマ・出ていないテーマを新規コンテンツ候補にする。
- データが無い（未登録・しきい値未満）場合は「未取得」と書き、推測で埋めない。

## チケット化ルール
1件＝1ページ×1課題。テンプレート：
```
[GSC-<番号>] <ページURL> : <課題一言>
- 種別: AIO影響 / 順位改善 / インデックス / カニバリ / 新規コンテンツ / 他索引（Bing・Brave）
- 根拠データ: 期間, impressions, clicks, CTR, position（before/after）, 該当クエリ上位5
- 仮説: <なぜ起きているか>
- 施策: <具体的変更>  担当スキル: <aio-geo-content-citation 等>
- 優先度: P0/P1/P2（impact×confidence÷effort）
- 検証方法: 公開後28日で <指標> が <閾値>
```

## 出力
```
# GSC 分析レポート（対象期間 PT基準 / 作成日 Asia/Tokyo）
## サマリー（3行）
## AIO影響の疑いクエリ Top20 | クエリ | 表示Δ | CTRΔ | 順位Δ | 目視確認 |
## 順位改善候補 Top20（ページ集約）
## 生成AI機能: CTR上位ページ / 上昇クエリグループ / 低シェアの重要グループ
## インデックス異常一覧
## Bing AI Performance / Business Hub（取得できた範囲）
## チケット一覧（優先度順）
## データの限界（API非対応範囲、サンプリング、PT日付）
```
