# smalltalk：Smalltalk（Pharo）

第7章のデモです。Pharo 14（14.0.0+SNAPSHOT build 830、macOS 26.2、Apple M1）で確認しました。

リポジトリの直下で、公式の取得スクリプトを実行します。VM とイメージがカレントディレクトリにできます（約124MB。`.gitignore` で除外しています）。

```sh
curl -L https://get.pharo.org/64/140+vm | bash
```

続けて、この順に実行します。

```sh
./pharo Pharo.image st smalltalk/messages.st
./pharo Pharo.image st smalltalk/account.st
./pharo Pharo.image st smalltalk/expr.st
./pharo Pharo.image st smalltalk/uncaught_error.st
./pharo Pharo.image eval "(True >> #ifTrue:ifFalse:) sourceCode"
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `messages.st` | 全部がオブジェクトで、メッセージ | `3 + 4 * 2` が `14` |
| `account.st` | 口座 | 残高 1200。`balance:` は断られる |
| `expr.st` | 式の評価 | `7` と `(1 + (2 * 3))` |
| `uncaught_error.st` | 知らないメッセージを送る | 実行時エラーになるのが正しい（`PharoDebug.log` ができる） |

各ファイルの最後の `Smalltalk snapshot: false andQuit: true.` がないと、Pharo は終了しません。
