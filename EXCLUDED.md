# 入れなかったスキル

ZETTAIの共有スキル置き場（97個）のうち、このパックに入れなかったものと理由です。Grok Bot に最初から入っているスキル（scheduling など）は対象外です。

## 代表個人のもの・ZETTAI社内のもの
| スキル | 理由 |
|---|---|
| rasuwan-writing | 代表本人の文体 |
| ceo | ZETTAIの司令塔の振り分け表。社内のボット名・メールアドレスが入っている。汎用版は `harness/shireitou-template.md` |
| chrome-line | 代表の個人LINEをChrome拡張で操作する手順。個人LINEは Beeper に統一 |
| pbr1 | 株のPBR1倍割れの更新。代表個人の用途 |
| wdw-sns | 特定のお客様のSNS運用 |
| lasonedata-list-extractor / lasonedata-list-extractor-kit / lasonedata-getting-started | 自社のリスト抽出ツール用 |
| workflow-1787200944387 | 社内の資料置き場の索引 |
| astra | 別サービス（ChatGPT Computer Use）へ振る社内の運用 |
| jev-usage-router | 使用量を抑えるための社内の振り分け |
| deck-router | ZETTAIのマスターテンプレ前提。参照先の ppt-master（78MB）なども入れていない |
| mac-security-getting-started | 代表のMacの点検用テンプレートの初回会話 |
| bot-fleet-harden / bot-fleet-harden-2 | 既存の艦隊の監査用。新しく組むお客様には要らない |
| outer-loop | ボットの自己改善ループ。ZETTAIの方針で新しいボットには付けない |

## 仕事がスターターの5パックに入らないもの（業種別や追加の候補）
| スキル | 理由 |
|---|---|
| prtimes-*（プレスリリース） | 置き場が別。広報ボットを作るときに追加 |
| note-team / note-yomareru-kata / note-getting-started | note運用。要るお客様にだけ追加 |
| indeed-kyujin-unyou / indeed-saiyou-unyou / indeed-getting-started | 求人運用。要るお客様にだけ追加 |
| shokai-douga / setsumei-douga / douga-high-quality / shokai-douga-getting-started / short-clip-crosspost / getting-started-2 | 動画づくり。要るお客様にだけ追加 |
| kuchikomi-reply | 店舗の口コミ返信。店舗業の業種別パックの候補 |
| ads-audit / build-dashboard / build-deck / generate-creative | 広告まわり。外部の Ryze AI の接続が前提 |
| seo-audit | 外部の Ryze AI の接続が前提で、ライセンスも未確認。検索の数字は aio-geo-gsc-analysis で見る |
| grokguide | 外部サイトのボット一覧を探す道具 |

## サイト作成で外したもの（全部入りは ZETTAI-INC/grokbot-skills）
hallmark、frontend-design-ant、ui-ux-pro-max、ui-ux-pro-max-2、clone-website、website-downloader、site-sozai-7、anti-ai-look、refactoring-ui、interface-design、interfaces-feel-better、leonardo-colors、design-md、component-stack、pick-ui-library、prototype、animate、gsap-motion、emil-design-eng、emil-ui-skills、find-animation-opportunities、improve-animations、review-animations、rembg-cutout、made-to-stick、vercel-web-guidelines、theme-factory、juice-design

理由：最初のサイト作成ボットには、方向決め2つ（impeccable・taste-frontend）と文言・文字・点検の5つで足りるため。スキルが多いと選び方がぶれる。

## 資料作成で外したもの
ppt-master（78MBと大きい）、frontend-slides、visual-explainer、theme-factory、deck-router（上記）。要るお客様にだけ追加する。

## 初回会話用（取り込み型のテンプレート向け）
getting-started、docs-getting-started、shiryo-hajimete、gijiroku-getting-started、toiawase-getting-started、meishi-getting-started。初回の聞き取りは `harness/01-interview.md` にまとめた。

## 置き場に無かったもの
gijiroku-tejun / gijiroku-tsukurikata（議事録）は、この箱の共有スキル置き場にファイルが無かった。秘書パックに足すなら、元の議事録ボットから取り出す。

- design-rules-docs：元のキットのライセンスが分からないため、公開版から外した（2026-12-09）。
