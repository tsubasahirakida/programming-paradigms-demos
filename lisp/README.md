# lisp：Lisp：関数が値で、コードがデータ

第12章のデモです。Chez Scheme 10.4.1（macOS 26.2、Apple M1）で確認しました。入れ方は `brew install chezscheme` です。

リポジトリの直下で、この順に実行します。

```sh
chez --script lisp/basics.ss
chez --script lisp/higher.ss
chez --script lisp/account.ss
chez --script lisp/expr.ss
chez --script lisp/macro.ss
chez --script lisp/type_error.ss
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `basics.ss` | 前置記法、`define`、`if`、`lambda` | 関数を引数に渡し、戻り値にもできる |
| `higher.ss` | `map`、`filter`、畳み込みを再帰で作る | 組み込みと同じ結果。1000万回の末尾再帰が通る |
| `account.ss` | クロージャの口座と、書き換えない口座 | どちらも残高 1200。2つ目の口座は別の残高を持つ |
| `expr.ss` | 式をリストで持つ | `7`、`(1 + (2 * 3))`。リストを作り変えて `eval` できる。知らない演算子は `#<void>` になる |
| `macro.ss` | 関数とマクロの違い | 関数版は引数が計算され、マクロ版は計算されない |
| `type_error.ss` | 数から文字列を引く | **エラーになるのが正しい**。`defined` を表示したあと、呼んだ時点でエラーになる |
