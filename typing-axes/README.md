# typing-axes（第24章）

型を「いつ調べるか」「何で合わせるか」の2つの軸で見るデモです。

確認した版：Node.js 22.24.0、TypeScript 7.1.2、Python 3.15.3、Go 1.27.5、Elixir 1.20.5（Erlang/OTP 29）、macOS 26.2

## いつ調べるか

```sh
python3 typing-axes/dynamic.py
python3 typing-axes/hints.py
node typing-axes/static_error.ts
```

- `dynamic.py` と `hints.py` は、3つめの呼び出しで `TypeError` になるのが正しい動きです
- `static_error.ts` は `node` では動き、最後に `900` を表示します。型検査（下）ではエラーになります

```sh
elixir typing-axes/infer.exs
```

`infer.exs` は、`1000` を表示し、型の不一致の警告を出すのが正しい動きです。

## 何で合わせるか

```sh
node typing-axes/structural.ts
go run typing-axes/structural.go
go run typing-axes/named_error.go
```

`named_error.go` は、コンパイルエラーになるのが正しいファイルです。

## 暗黙の変換

```sh
node typing-axes/coercion.js
python3 typing-axes/coercion.py
go run typing-axes/coercion_error.go
```

`coercion.py` は2行目で `TypeError`、`coercion_error.go` はコンパイルエラーになるのが正しい動きです。`coercion.ts` は、下の型検査で2行がエラーになります。

## 型検査を通っても、型と違う値になる

```sh
node typing-axes/unsound.ts
node typing-axes/validate.ts
```

`unsound.ts` は、途中で `TypeError` になるのが正しい動きです。

## TypeScript の型検査

`node_modules` をこのリポジトリに作らないよう、ファイルを一時フォルダに写して実行します。

```sh
TMP=$(mktemp -d)
cp typing-axes/*.ts "$TMP"
cd "$TMP"
npx -y -p typescript tsc --strict --noEmit static_error.ts
npx -y -p typescript tsc --strict --noEmit unsound.ts
npx -y -p typescript tsc --strict --noEmit coercion.ts
```

`static_error.ts` は `TS2345`、`coercion.ts` は `TS2362` と `TS2363` のエラー、`unsound.ts`、`structural.ts`、`validate.ts` は何も出ないのが正しい動きです。
