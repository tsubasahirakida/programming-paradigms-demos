# structured：goto 版と構造化版を読み比べる

第4章のデモです。Apple clang 21.0.0（macOS 26.2、Apple M1）で確認しました。

リポジトリの直下で、この順に実行します。

```sh
mkdir -p structured/bin
clang -Wall -o structured/bin/account_goto structured/account_goto.c
structured/bin/account_goto
clang -Wall -o structured/bin/account_structured structured/account_structured.c
structured/bin/account_structured
clang -Wall -o structured/bin/cleanup_goto structured/cleanup_goto.c
structured/bin/cleanup_goto structured/ops.txt
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `account_goto.c` | 操作の列を goto とラベルだけで処理する | ラベルの間を目で行き来しないと読めない |
| `account_structured.c` | 同じ処理を for と if で書く | 出力は goto 版と同じ |
| `cleanup_goto.c` | 失敗したら後始末の行へ飛ぶ | `free した` と `fclose した` が必ず出る |
| `ops.txt` | `cleanup_goto` の入力。2行目をわざと読めない形にしている | 2行目で打ち切り、終了コードは 1（これが正しい） |
