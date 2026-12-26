# expression-problem：種類を足すか、操作を足すか

式の評価に、引き算 `Sub`（種類）と、数の個数を数える `count`（操作）を足し、直す場所を比べます。
コマンドは、このフォルダ（`expression-problem/`）で実行します。

確認した環境：macOS 26.2 / OpenJDK 25.0.5.1 / OCaml 5.5.2 / Node.js 22.24.0 / TypeScript 7.1.2

## Java：クラスの形（`java-oop/`）

```sh
java java-oop/before/Main.java
java java-oop/add-sub/Main.java
java java-oop/add-count/Main.java
java java-oop/add-count-missing/Main.java
```

`add-count-missing` は、`Mul` に `count` がないので、**コンパイルエラーになるのが正しい**です。

## Java：`sealed` と `switch` の形（`java-sealed/`）

```sh
java java-sealed/before/Main.java
java java-sealed/add-count/Main.java
java java-sealed/add-sub-missing/Main.java
java java-sealed/add-sub/Main.java
java java-sealed/add-sub-default/Main.java
```

`add-sub-missing` は、`Ops.java` を直していないので、**コンパイルエラーになるのが正しい**です。
`add-sub-default` は、`switch` に `default` を足した版です。コンパイルは通り、`Sub` の結果が `0` と `?` になります。直し忘れが知らされない例です。

## OCaml（`ocaml/`）

```sh
ocaml ocaml/before.ml
ocaml ocaml/add_count.ml
ocaml ocaml/add_sub_missing.ml
ocaml ocaml/add_sub.ml
```

`add_sub_missing.ml` は、**警告が出るのが正しい**です（実行はされます）。

## TypeScript（`ts/`）

`union/` がユニオンと `switch`、`class/` がクラスです。

```sh
node ts/union/add_sub.ts
node ts/class/add_sub.ts
npx -y -p typescript tsc --strict --noEmit ts/union/add_sub_missing.ts
npx -y -p typescript tsc --strict --noEmit ts/class/add_count_missing.ts
```

下の2つは、**型検査がエラーになるのが正しい**です。

## 見る所

各フォルダの変更前（`before`）と変更後を比べて、直した既存のファイルと場所を数えます。
`Main.java` や末尾の表示の行は数えません。
