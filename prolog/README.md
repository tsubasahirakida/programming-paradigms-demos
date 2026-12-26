# prolog：Prolog：事実と規則を書いて、答えを探させる

第19章のデモです。SWI-Prolog 11.0.4（macOS 26.2、Apple M1）で確認しました。入れ方は `brew install swi-prolog` です。

リポジトリの直下で、この順に実行します。

```sh
swipl prolog/approval.pl
swipl prolog/unify.pl
swipl prolog/append.pl
swipl prolog/expr.pl
swipl prolog/expr_reverse_error.pl
swipl prolog/account.pl
swipl prolog/loop_error.pl
swipl prolog/loop_first_error.pl
swipl prolog/table.pl
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `approval.pl` | 事実と規則で承認経路を書く | 1つの `superior` が、上にも下にも答える |
| `unify.pl` | 単一化と `is` の違い | `=` は計算せず、`is` は計算する |
| `append.pl` | 2行で書いた連結の関係 | 連結、前の部分を求める、分け方の列挙の3通りに使える |
| `expr.pl` | 式の評価と表示 | `7` と `(1 + (2 * 3))` |
| `expr_reverse_error.pl` | `eval` を逆向きに聞く | `num(7)` のあと、**エラーになるのが正しい** |
| `account.pl` | 残高を引数で持ち回す | 残高 1200 |
| `loop_error.pl` | 左再帰の規則を下に置く | 3件出たあと、**スタックがあふれるのが正しい** |
| `loop_first_error.pl` | 左再帰の規則を上に置く | 1件も出ずに、**スタックがあふれるのが正しい** |
| `table.pl` | `table` の宣言を足す | 止まるようになる |

`loop_error.pl` と `loop_first_error.pl` は、使えるスタックを小さくしてあるので、すぐに終わります。エラーの中のスタックの大きさや番号は、環境で変わることがあります。
