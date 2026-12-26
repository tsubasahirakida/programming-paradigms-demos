# imperative：命令型（代入と状態）

第3章のデモです。Apple clang 21.0.0（macOS 26.2、Apple M1）と Node.js 22.24.0 で確認しました。

リポジトリの直下で、この順に実行します。

```sh
mkdir -p imperative/bin
clang -Wall -o imperative/bin/account imperative/account.c
imperative/bin/account
clang -S -O0 -o - imperative/step.c
clang -Wall -o imperative/bin/trace imperative/trace.c
imperative/bin/trace
node imperative/const.ts
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `account.c` | 銀行口座を、変数への代入だけで書く | 残高 1200 で終わる |
| `step.c` | 代入1行をアセンブリにする | 出力の中の `ldr`（読む）、`subs`（引く）、`str`（書き戻す）。CPU が違うと命令も違う |
| `trace.c` | 同じ4つの代入を2通りの順番で実行する | 手数料が 7 と 10 になる。どちらもエラーや警告は出ない |
| `const.ts` | `const` で宣言したオブジェクトの中身を書き換える | `-500` が表示される。Node.js 22.18 以降は、そのまま実行できる |
