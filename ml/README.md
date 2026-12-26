# ml：ML：型推論と代数的データ型

第13章のデモです。OCaml 5.5.2（macOS 26.2、Apple M1）で確認しました。入れ方は `brew install ocaml` です。

リポジトリの直下で、この順に実行します。

```sh
ocaml ml/expr.ml
ocamlc -i ml/expr.ml
ocamlc -i ml/infer.ml
ocaml ml/type_error.ml
ocaml ml/expr_sub.ml
ocaml ml/expr_sub_wildcard.ml
ocaml -warn-error +8 ml/expr_sub.ml
ocaml -w +4 ml/expr_sub_wildcard.ml
ocaml ml/account.ml
ocaml ml/frozen_error.ml
ocaml ml/mutable.ml
ocaml ml/option.ml
ocaml ml/option_error.ml
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `expr.ml` | 代数的データ型とパターンマッチで式を評価する | `7` と `(1 + (2 * 3))`。`ocamlc -i` で推論された型が出る |
| `infer.ml` | 型を1つも書かない関数 | `ocamlc -i` で型が出る |
| `type_error.ml` | 整数を受け取る関数に文字列を渡す | **エラーになるのが正しい**。`ocaml` は上から順に実行するので、先に `start` が出る |
| `expr_sub.ml` | 種類 `Sub` を足して `show` を直し忘れる | 既定では警告（Warning 8）が出て実行は続き、`Match_failure` で止まる。`-warn-error +8` を付けるとエラーになる（それが正しい） |
| `expr_sub_wildcard.ml` | `_` の枝を足す | 警告が出なくなり `?` が出る。`-w +4` を付けると警告（Warning 4）が出る |
| `account.ml` | 不変のレコードと `result` で口座を書く | 残高 1200。最初の口座は 1000 のまま |
| `frozen_error.ml` | 書き換えられないフィールドに代入する | **エラーになるのが正しい** |
| `mutable.ml` | `mutable` を付けたフィールド | 書き換えられ、負の値も入る |
| `option.ml` | 値がないかもしれないことを `option` で表す | `Some` と `None` の場合分け |
| `option_error.ml` | `option` をそのまま数として使う | **エラーになるのが正しい** |

`ocamlc -i` は型を表示するだけで、ファイルを作りません。

## 入れ子の漏れ

```sh
ocaml ml/expr_nested.ml
```

警告に `Add (Num _, Sub (_, _))` が出ます。

## ts-compare：TypeScript の網羅の検査と比べる

TypeScript 7.1.2 で確認しました。`npx` が一時的に取得するので、このリポジトリに `node_modules` はできません。

```sh
npx -y -p typescript tsc --strict --noEmit ml/ts-compare/return_type_error.ts
npx -y -p typescript tsc --strict --noEmit ml/ts-compare/no_check.ts
npx -y -p typescript tsc --strict --noEmit ml/ts-compare/never_error.ts
```

| ファイル | 内容 | 結果 |
|---|---|---|
| `return_type_error.ts` | 戻り値の型があり、全部の `case` で `return` する | **エラーになるのが正しい**（TS2366） |
| `no_check.ts` | 値を返さない `switch` と、戻り値の型がない関数 | エラーが出ない（漏れに気付けないのが見る点） |
| `never_error.ts` | `default` で `never` に代入する | **エラーになるのが正しい**（TS2322） |
