# 外部の素材と出典

skills/ のうち、次のスキルは外部のオープンソースのスキルを、作者のライセンスと出典を残したまま入れています（各フォルダの LICENSE を参照）。日本語の SKILL.md / GUIDE.md は、使いやすくするために株式会社ZETTAIが書いた説明です。

| スキル | 出典 | ライセンス | 著作権者 |
|---|---|---|---|
| nihongo | AnIT012/nihongo | MIT | AnIT012 |
| yomiyasu-rules | nanaism/yomiyasu v3.5.0 | MIT（UNICODE-LICENSE.txt も同梱） | nanaism |
| taste-frontend | Leonxlnx/taste-skill | MIT | Leonxlnx |
| impeccable | pbakaus/impeccable | Apache-2.0 | pbakaus |
| cro-landing / storybrand-copy / web-typography | wondelai/skills | MIT | Wondel.ai sp. z o.o. |
| design-review-live | OneRedOak/claude-code-workflows | MIT | Patrick Ellis |
| web-quality-audit | addyosmani/web-quality-skills | MIT | Addy Osmani |
| diagram-design | cathrynlavery/diagram-design | MIT（同梱アイコンは THIRD_PARTY_LICENSES.md） | Cathryn Lavery |

## 本文の写しを入れず、要点と出典リンクだけにしたもの
- anti-ai-tone-ja：Xの投稿で紹介された考え方の要点と、各投稿へのリンク。
- ai-ppoi-keshi：コンドウハルキ氏（@halukik_0520）のX記事「AIっぽいデザインの直し方」の要点を、自分の言葉でまとめたもの。着想元に unslop（CC BY 4.0、https://github.com/heydamir/unslop ）。
- aio-geo-*：公開されている資料・記事の要点。出典は knowledge/aio-geo/research_sources.md。

## ZETTAIが書いたもの
bot-deterministic-rules、site-ui-router、shiryo-tsukurikata、toiawase-mail-triage、meishi-kanri-orei、harness/ と bots/ の文書。

## 出典の確認が要るもの
- design-rules-docs：「添付キット由来」と書かれているが、元のキットの作者とライセンスが分かっていない。公開する前に確認する。同梱のフォント（Noto Sans JP、OFL）は大きいので入れておらず、`scripts/fetch-upstream.sh` で取得する。
