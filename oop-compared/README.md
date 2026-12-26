# oop-compared：オブジェクト指向を並べる：クラスも継承も、必須ではなかった

第11章のデモです。Go 1.27.5、Node.js 22.24.0、TypeScript 7.1.2（macOS 26.2、Apple M1）で確認しました。

このフォルダの中で、この順に実行します。

```sh
go run .
go run private_error.go
go run missing_error.go
node three_styles.ts
npx -y -p typescript tsc --strict --noEmit --target es2022 three_styles.ts
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `account/account.go` | 別パッケージの口座 | 小文字の `balance` |
| `main.go` | 2種類の口座に同じ操作を流す | 残高が 1200 と 1100 に分かれる。最後は同じ口座を2か所で持つ例 |
| `expr.go` | `implements` を書かずにインターフェースを満たす | `7`、`(1 + (2 * 3))`、`5 = 5` |
| `private_error.go` | パッケージの外から `balance` に触る | コンパイルエラーになるのが正しい |
| `missing_error.go` | メソッドが足りない型を渡す | コンパイルエラーになるのが正しい |
| `three_styles.ts` | TypeScript で、クラス、オブジェクト、プロトタイプを並べる | 型検査も通る（何も出なければ成功） |

`*_error.go` の先頭の `//go:build ignore` は、`go run .` や `go build ./...` の対象から外すための指定です。
