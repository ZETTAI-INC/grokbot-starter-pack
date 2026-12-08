---
name: "GitHub改修・PR運用"
description: "AIO・GEO対策の変更をホームページのリポジトリに反映するとき。必ずCloudAgentでブランチとドラフトPRを作り、ビルド・JSON-LD検証・差分報告まで行う。マージと本番公開は人間が承認する。"
---
# GitHub 改修とPR運用（CloudAgent 専用）

診断・設計スキルで決まった変更を、ホームページのリポジトリに安全に反映する。**コード変更は必ず CloudAgent（クラウドの作業環境）でブランチとPRを作る**。ローカルにチェックアウトしての編集、main/master への直接プッシュ、マージ、本番デプロイはボットが行わない。マージと公開は必ず人間が承認して行う。

## 絶対ルール
1. 作業はすべて CloudAgent で行い、新規ブランチ `aio-geo/<YYYYMMDD>-<短い説明>` を切る。
2. main / master / production 系ブランチへの直接 push・force push・履歴改変は禁止。
3. PR はドラフトで作成し、マージボタンは押さない。自動マージ設定もしない。
4. 本番デプロイ・CDN設定・DNS・Search Console 設定はこのスキルの範囲外（人間が実施）。
5. シークレット（APIキー・.env）を読まない・書かない・PRに含めない。
6. 1PR＝1テーマ（例：robots.txt、JSON-LD、特定ページのリライト）。差分は小さく保つ。
7. ビルドまたは検証が失敗したPRはドラフトのまま止め、失敗内容を報告する。

## 事前確認（CloudAgent 起動前）
- 対象リポジトリ名・既定ブランチ・フレームワーク（Next.js / Astro / Nuxt / WordPress テーマ / 静的HTML 等）・ビルドコマンド・デプロイ方式（Vercel / Cloudflare Pages / Netlify 等のプレビュー有無）を README・package.json から確認。
- 変更対象ファイル一覧と、上流スキルの出力（設計書・差分案）を用意。
- ユーザーがこのリポジトリへのPR作成を依頼済みであることを確認（依頼がなければ変更案の提示で止める）。

## CloudAgent への指示テンプレート
```
リポジトリ <owner/repo> の既定ブランチから新規ブランチ aio-geo/<YYYYMMDD>-<topic> を作成してください。
目的: <1行>
変更内容:
- <ファイル>: <具体的変更>
制約:
- 既定ブランチへの直接 push、force push、マージは禁止。PR はドラフトで作成。
- 既存のデザイン・文言は指定箇所以外変更しない。依存パッケージの追加は <可/不可>。
- シークレットや .env に触れない。
検証（すべて実行し結果をPR本文に貼る）:
1. <install コマンド> && <build コマンド>（失敗したら修正を試み、直らなければ止めて報告）
2. lint / 型チェック（存在する場合）
3. ビルド成果物の HTML から application/ld+json を全抽出し JSON パース
4. robots.txt / sitemap.xml の構文確認、sitemap の URL が 200 を返すこと（プレビューURLがあれば）
5. 変更ページの初期HTMLに H1・本文・JSON-LD が含まれること（JS非実行で確認）
6. JSON-LD の価格・通貨・有効期限・日付が表示テキストと完全一致すること（不一致は止める）
7. IndexNow キーファイルを置く場合は `/<key>.txt` がビルド成果物に含まれ、中身がキーと一致すること
PR 本文は下記テンプレートに従うこと。
```

## 検証スクリプト（CloudAgent 内で実行）
```bash
# JSON-LD 抽出とパース（ビルド出力ディレクトリを OUT に指定）
python3 - "$OUT" <<'EOF'
import sys, json, re, pathlib
root = pathlib.Path(sys.argv[1]); bad = 0; n = 0
for f in root.rglob("*.html"):
    for m in re.finditer(r'<script[^>]*type="application/ld\+json"[^>]*>(.*?)</script>', f.read_text(errors="ignore"), re.S):
        n += 1
        try: json.loads(m.group(1))
        except Exception as e: bad += 1; print("NG", f, e)
print(f"JSON-LD blocks: {n}, errors: {bad}"); sys.exit(1 if bad else 0)
EOF
```
- 追加の人手検証（PRに手順を記載）：プレビューURLを Rich Results Test と Schema Markup Validator にかける。

## PR 本文テンプレート
```
## 目的
<診断レポートの該当項目・チケット番号>
## 変更内容
| ファイル | 変更 | 理由（出典） |
## 検証結果
- build: OK/NG（ログ要約）
- lint/型: OK/NG
- JSON-LD: N ブロック / エラー 0
- robots.txt / sitemap: OK
- 初期HTML確認: <URL>: H1 ✓ 本文 ✓ JSON-LD ✓
- JSON-LD 値と表示テキストの一致（価格・日付）: OK/NG
## 影響範囲とリスク
## 公開後の確認手順（人間が実施）
1. マージ・デプロイ後、Search Console URL 検査でライブテスト → インデックス登録をリクエスト（重要ページのみ）
2. 28日後に aio-geo-gsc-analysis で効果測定
3. 本番反映後、内容を変えたURLだけを IndexNow に送信（aio-geo-crawler-llms 8節。応答コードをPRコメントに記録）
## ロールバック
このPRを revert すれば元に戻る（設定変更なし）
```

## 差分報告（ユーザー向け）
PR作成後、次をユーザーに報告して承認を待つ：PRリンク、変更ファイル数と要約、検証結果、残リスク、「マージと公開はご判断ください」。マージ・公開の指示があっても、ボットはマージ操作をせず、人間がGitHub上で行う手順を案内する。

## 出力
```
## PR 作成報告
- PR: <URL>（ドラフト）  ブランチ: aio-geo/<...>
- 変更: N ファイル（概要）
- 検証: build ✓ / JSON-LD 0 error / robots ✓ / SSR ✓
- 要確認事項（人間）: マージ、本番公開、公開後のURL検査、IndexNow 送信の実施可否
```
