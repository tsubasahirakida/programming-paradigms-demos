# prototype：クラスのないオブジェクト指向

第10章のデモです。Node.js 22.24.0（macOS 26.2、Apple M1）で確認しました。

リポジトリの直下で、この順に実行します。

```sh
node prototype/object_create.js
node prototype/class_is_function.js
node prototype/this_lost.js
node prototype/closure_account.js
node prototype/private_error.js
```

`private_error.js` は、`SyntaxError` で終わるのが正しい例です。

`package.json` を置いていないので、これらの `.js` は CommonJS として読まれます。`class` の中と違い、外側のコードは strict モードではありません。`this_lost.js` の最後の例は、その違いを見せるものです。

| ファイル | 内容 | 見る所 |
|---|---|---|
| `object_create.js` | クラスを使わずに口座を作る | `withdraw` は自分では持たず、リンクの先にある |
| `class_is_function.js` | `class` の下にある仕組み | `typeof` は `function`。差し替えが作成済みの口座に効く |
| `this_lost.js` | `this` の決まり方 | 取り出して呼ぶと失敗する。strict でないと黙って通る |
| `closure_account.js` | 残高を隠す | クロージャと `#balance` |
| `private_error.js` | クラスの外から `#balance` に触る | 実行が始まる前に `SyntaxError` |
