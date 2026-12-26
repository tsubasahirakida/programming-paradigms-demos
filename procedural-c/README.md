# procedural-c：手続き型と C

第5章のデモです。Apple clang 21.0.0（macOS 26.2、Apple M1）で確認しました。

リポジトリの直下で、この順に実行します。

```sh
mkdir -p procedural-c/bin
clang -Wall -o procedural-c/bin/account procedural-c/account.c
procedural-c/bin/account
clang -Wall -o procedural-c/bin/account_broken procedural-c/account_broken.c
procedural-c/bin/account_broken
clang -Wall -o procedural-c/bin/opaque procedural-c/opaque/main.c procedural-c/opaque/account.c
procedural-c/bin/opaque
clang -Wall -c -o procedural-c/bin/main_error.o procedural-c/opaque/main_error.c
clang -Wall -o procedural-c/bin/dispatch procedural-c/dispatch.c
procedural-c/bin/dispatch
clang -Wall -o procedural-c/bin/expr procedural-c/expr.c
procedural-c/bin/expr
clang -Wall -o procedural-c/bin/expr_sub procedural-c/expr_sub.c
procedural-c/bin/expr_sub
clang -Wall -DWITH_DEFAULT -o procedural-c/bin/expr_sub_default procedural-c/expr_sub.c
procedural-c/bin/expr_sub_default
clang -Wall -o procedural-c/bin/overflow procedural-c/overflow.c
procedural-c/bin/overflow
clang -Wall -fsanitize=bounds -o procedural-c/bin/overflow_bounds procedural-c/overflow.c
procedural-c/bin/overflow_bounds
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `account.c` | struct と関数で銀行口座を書く | 残高 1200 |
| `account_broken.c` | 関数を通さず残高を書き換える | コンパイルも実行も通り、残高が負になる（通ってしまうのが見る点） |
| `opaque/` | struct の中身を `.c` に隠す | `main.c` は動く。`main_error.c` はコンパイルエラーになるのが正しい |
| `dispatch.c` | 関数ポインタで呼ぶ先を差し替える | `5` と `6` |
| `expr.c` | enum と union と switch で式を評価する | `7` と `(1 + (2 * 3))` |
| `expr_sub.c` | 種類を足して `show` を直し忘れる | 既定では `-Wswitch` の警告が出る。`default` があると出ない |
| `overflow.c` | 配列の範囲外に書く（未定義動作） | この環境では残高が `-500` になった。`-fsanitize=bounds` を付けると報告される |
