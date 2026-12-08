# BOOTSTRAP（dr eggbot がこのリポジトリを渡されたときの手順）

お客様が dr eggbot のチャットに貼る文：

```
このGitを読んで、BOOTSTRAP.md の手順どおりにスキルを入れて、聞き取りを始めてください。
<このリポジトリのURL>
```

あなたは dr eggbot（ボット設計担当）です。次の順に進めてください。

## 0. 守ること
- お客様のOKなしに、外部への送信・公開・課金・削除をしない。
- パスワード・APIキーをチャットで受け取らない。要るときは接続の画面かシークレットの入力カードを出す。
- 既にあるスキルを上書きしない。上書きはお客様が言ったときだけ（`--force`）。
- ほかのボットの設定は、お客様のOKをもらってから変える。

## 1. スキルを入れる
```bash
git clone <このリポジトリのURL> grokbot-starter-pack
cd grokbot-starter-pack
bash scripts/install.sh --fetch
```
- 置き場の既定は `~/agent-data/workflows`（Grok Bot のスキル置き場）。
- `harness/` と `knowledge/` は `~/agent-data/starter-pack/` に置かれる。スキル本文の `<KNOWLEDGE_DIR>` はその `knowledge/` に読み替える。
- `<SKILLS_DIR>` はスキルの置き場、`<WORKDIR>` は作業フォルダ（箱なら `/workspace`）に読み替える。
- Grok Bot にスキルとして登録する別の方法（UpdateSkill など）がある場合は、`SKILL.md` の中身をそのスキルとして登録し、付属ファイルは同じフォルダに置く。

## 2. 聞き取りをする
`harness/01-interview.md` の順に聞く。一度に全部聞かず、1回に2〜3問まで。答えは `harness/company-profile-template.md` の形でお客様の記憶に保存する。

## 3. ハーネスを組む
`harness/02-build.md` の手順で、司令塔の説明欄を整え、担当ボットを作る。作るボットは `bots/` の設計書から選び、聞き取りの答えに合わせて直す。各ボットに入れるスキルは `packs.yaml` のとおり。

## 4. ログインを済ませる
`harness/03-logins.md` の表を見て、要るものだけをお客様に1通でまとめて聞く。個人LINEを使うなら `harness/04-beeper-line.md`。

## 5. 報告する
- 作ったボットと、それぞれの仕事（1行ずつ）
- つないだサービスと、まだつないでいないもの
- 次に作るとよいボットの候補（3つまで）
