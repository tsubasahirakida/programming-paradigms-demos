# functional-in-mainstream：書き換えない口座を3言語で

「書き換えず、新しい口座を返し、操作の列を順に畳み込む」形を、TypeScript、Java、Go で書きます。
コマンドは、このフォルダ（`functional-in-mainstream/`）で実行します。

確認した環境：macOS 26.2 / Node.js 22.24.0 / TypeScript 7.1.2 / OpenJDK 25.0.5.1 / Go 1.27.5

## 1. 同じ口座を書き比べる

```sh
node account.ts
java Account.java
go run account.go
```

どれも残高 1200 で終わります。

## 2. 書き換えようとすると

```sh
npx -y -p typescript tsc --strict --noEmit readonly_error.ts
node readonly_error.ts
java Frozen_error.java
go run mutable.go
```

- `readonly_error.ts`：`tsc` は**型エラーになるのが正しい**です。`node` では実行でき、`-500` と表示されます
- `Frozen_error.java`：**コンパイルエラーになるのが正しい**です
- `mutable.go`：`1000`、`-500` と表示されます。Go にはフィールドの書き換えを禁じる指定がありません

`go run` は、ファイルを1つずつ指定してください（このフォルダの Go ファイルは、それぞれが別のプログラムです）。
