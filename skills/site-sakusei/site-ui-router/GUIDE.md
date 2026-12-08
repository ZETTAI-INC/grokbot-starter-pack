サイト・LP・店舗サイト・管理画面のUIを作る、直す、点検するときに最初に読む。案件の種類と段階を判定し、デザイン系スキルを2〜4個だけ選んで組み合わせ、使ったスキルと利用者の反応を記録して次の選定に生かす。
# site-ui-router（サイト構築用のスキル振り分け）

## 最初に必ず聞く2つ（新しく作る・作り直すとき）
サイト・LPを作る、または作り直す依頼を受けたら、作り始める前に次の2つを1通でまとめて聞く。答えが会話や記憶にすでにあれば聞き直さない。「やって」と言われていても、この2つだけは先に聞く。

1. **今のご自身のサイトのURL**（お客様の会社・お店のサイト。無ければ「無し」で可）
   - あれば：会社名・サービス・文章・写真・ロゴ・色の正本として読む。ここにある本物の情報を使い、実績や数字は作らない。持ち主のサイトなので、見た目や動きを引き継いでもよい（clone-website の「忠実再現」レーン）。
   - 無ければ：文章・写真・ロゴは仮置きにせず【要確認】として残し、後でもらう。
2. **見た目を真似したい参考サイトのURL**（1〜3個。「この雰囲気が好き」で可。無ければ「無し」）
   - 他社のサイトは clone-website の「参考」レーンで扱う。並び・余白・文字組み・動きの考え方だけ参考にし、社名・ロゴ・文章・写真・配色・書体はお客様のものに差し替える。ログインや決済のページは真似しない。
   - 中身を手元で読むだけなら website-downloader を使い、取ったファイルをそのまま公開しない。
   - 参考サイトが無ければ、土台スキル（下の表）で方向を3案出して選んでもらう。

聞き方の例：
「作り始める前に2つだけ教えてください。① 今のご自身のサイトのURL（無ければ『無し』で大丈夫です）② 見た目を参考にしたいサイトのURL（1〜3個、無ければ『無し』）。参考サイトは並びや雰囲気だけ参考にして、文章・写真・ロゴ・色はお客様のものに入れ替えます。」

答えは案件フォルダの skills-used.md の先頭に「自社サイト：／参考サイト：」として書く。


## 基本の決まり
- 利用者が「やって」と言ったら、確認を待たずに進める（上の2つを聞いたあと）。案件の種類と段階は自分で判定する。
- 1つの段階で使うデザイン系スキルは2〜4個。全部を当てない。
- 「方向決め」の土台スキルは1案件に1つだけ（frontend-design-ant / impeccable / taste-frontend / hallmark のどれか）。土台どうしは規則がぶつかるので混ぜない。
- 日本語の文言を書くときは、数に入れずに必ず併用する：nihongo、yomiyasu-rules、anti-ai-tone-ja。利用者個人名義の文は <YOUR_VOICE_SKILL> を優先。
- 実績・数字・お客様の声は、確認できたものだけ使う。作らない。
- フォントは案件に合うものを選ぶ。サイトでは BIZ UD を標準にしない（BIZ UDは資料用。チラシは利用者が言ったときだけ）。
- 画像を作る・選ぶときは anti-ai-look を併用する（数に入れない）。

## 案件の種類 × 段階の組み合わせ表
| 種類 | 方向決め | 実装 | 仕上げ点検 |
|---|---|---|---|
| LP（新規） | storybrand-copy ＋ cro-landing ＋ 土台1つ（迷ったら impeccable） | 土台 ＋ web-typography ＋ （動きが要れば animate） | cro-landing ＋ vercel-web-guidelines ＋ design-review-live |
| コーポレートサイト（新規） | 土台（taste-frontend か frontend-design-ant）＋ storybrand-copy ＋ ui-ux-pro-max | 土台 ＋ web-typography ＋ refactoring-ui | design-review-live ＋ web-quality-audit ＋ interfaces-feel-better |
| 店舗サイト（飲食・美容・小売など） | taste-frontend ＋ storybrand-copy | taste-frontend ＋ web-typography | design-review-live ＋ web-quality-audit（＋ 地域検索なら seo-audit） |
| 管理画面・ダッシュボード | interface-design ＋ impeccable（Operateモード） | interface-design ＋ pick-ui-library | vercel-web-guidelines ＋ design-review-live |
| 既存サイトの改善レビュー | impeccable critique ＋ refactoring-ui（＋ LPなら cro-landing） | refactoring-ui ＋ interfaces-feel-better（既存のデザインに合わせる。土台スキルで作り替えない） | vercel-web-guidelines ＋ web-quality-audit |
| 作り直し（リデザイン） | 土台1つ（hallmark redesign か impeccable）＋ website-downloader（参考サイト） ＋ storybrand-copy | 土台 ＋ web-typography | design-review-live ＋ web-quality-audit |
| アニメ追加 | find-animation-opportunities ＋ animate | animate ＋ gsap-motion（スクロール連動のとき）か emil-design-eng | review-animations ＋ vercel-web-guidelines |
| UI案を複数比べたい | prototype ＋ 土台1つ | prototype ＋ refactoring-ui | design-review-live |
| 表示速度・品質だけ | web-quality-audit ＋ web-perf（任意。このリポには無い。Cloudflare のプラグイン） | web-quality-audit | web-quality-audit ＋ design-review-live |

## 選ぶときの判断基準

> スターターパックの注記：この表に出てくるスキルのうち、スターターパックに入っているのは impeccable・taste-frontend・storybrand-copy・web-typography・ai-ppoi-keshi・design-review-live・cro-landing・web-quality-audit です。入っていないスキルは飛ばすか、ZETTAI-INC/grokbot-skills から入れてください。
1. 何のページか：買う・申し込む（LP）、知る（会社・記事）、操作する（管理画面）。迷ったら impeccable の4モード（Persuade / Operate / Read / Experience）で決める。
2. 新規か既存か：既存は「直す」。土台スキルで見た目を入れ替えない。作り替えは利用者が「作り直して」と言ったときだけ。
3. 一番の弱点はどこか：言うことが弱い→storybrand-copy・cro-landing。見た目が素人っぽい→refactoring-ui・web-typography。細部が惜しい→interfaces-feel-better。遅い・使いにくい→web-quality-audit・vercel-web-guidelines。
4. 利用者の過去の反応（下の記録）で、同じ種類の案件で反応が良かった組み合わせを優先する。

## 土台スキルの選び方
- frontend-design-ant：軽く方向を決めたいとき。規則が少なく、他と合わせやすい。
- impeccable：段階ごとに命令を使い分けたいとき。LPにも管理画面にも使える。迷ったらこれ。
- taste-frontend：会社・店舗・SaaSの新規。実写真と1画面1セクションで「ちゃんとした会社」に見せたいとき。
- hallmark：新規で、AIっぽさを強く止めたいとき。sloplintで検査できる。

## 実績で選ぶ運用
1. 案件フォルダに skills-used.md を作り、段階ごとに「使ったスキル／選んだ理由（1行）／使わなかった主な候補と理由」を書く。
2. 利用者に見せたあと、反応を <WORKDIR>/site-ui-log.csv に1行足す。列は「日付,案件,使ったスキル,利用者の反応」。
   - 案件の欄に種類と段階も書く（例：〇〇社LP（LP/実装））。
   - 使ったスキルは「+」でつなぐ（例：impeccable+web-typography+animate）。
   - 利用者の反応は、利用者の言葉を短く引用し、頭に「良／普／直」を付ける（例：直「文字が小さい」）。評価を利用者に聞き直さない。
3. 次に同じ種類の案件を選ぶときは、ログを読み、「良」が多く「直」が少ない組み合わせを優先する。「直」の理由に合うスキルを足す（例：文字の指摘→web-typography）。
4. 同じ組み合わせが2回続けて「直」なら、土台スキルを替える。
5. ログが少ないうちは、上の表どおりに選ぶ。

## スキルの場所
各スキルは <SKILLS_DIR>/<名前>/ にある。詳しい内容は各フォルダの FULL.md と references/ を読む。
