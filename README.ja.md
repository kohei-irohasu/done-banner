# Done Banner

[English](README.md)

Claudeデスクトップアプリで動かしているClaude Codeのセッションが、他のアプリを見ている間に終わったとき、音つきのバナーで知らせます。クリックするとClaudeが前面に出ます。macOS用です。

非公式のツールです。Anthropicとは関係ありません。

## 作った理由

Claudeの作業が終わっても通知が出ず、気づけなくて困ったので作りました。

デスクトップアプリは、Claudeが返事を待っているときはバナーを出しますが、作業が終わっただけのときは出しません。

## 入れ方

`/Applications` に入った[Claudeデスクトップアプリ](https://claude.com/download)と、Command Line Tools（`xcode-select --install`）が必要です。

[このリポジトリ](https://github.com/kohei-irohasu/done-banner)を取得して、インストーラーを実行します。

```bash
git clone https://github.com/kohei-irohasu/done-banner.git
cd done-banner
./install.sh
```

ソースからビルドしたアプリが `~/Applications` に入ります。Claude Codeの設定は書き換えません。`~/.claude/settings.json` に足す `Stop` フックと、テスト用のバナーを出すコマンドが表示されます。macOSに通知の許可を聞かれたら**許可**を選んでください。

許可を選ばずに画面を閉じると、macOSはもう聞いてきません。その場合は、システム設定 → 通知 → **Done Banner** で通知をオンにしてください。

## 知っておいてほしいこと

- Claudeが最前面にある間は、別のセッションが終わってもバナーは出ません。
- Claudeが質問で終わったときは、アプリのバナーと両方出ることがあります。
- ターミナルとクラウドのセッションには対応していません。
- クリックしても、セッションそのものは開きません。バナーにフォルダ名が出るので、Claudeの中で選んでください。

## 動かなくなる可能性

デスクトップアプリとターミナルのセッションを見分けるために、環境変数 `CLAUDE_CODE_HOST_SESSION_ID` を使っています。ドキュメントには見当たらなかったので、アプリの更新で変わる可能性があります。

動作を確認したのは macOS 27.3.1（Apple silicon）だけです。

## 消し方

`~/.claude/settings.json` からフックを消してから、次を実行します。

```bash
rm -r ~/Applications/"Done Banner.app"
```

## ライセンス

MIT
