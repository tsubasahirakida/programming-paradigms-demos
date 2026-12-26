# java：Java

第8章のデモです。OpenJDK 25.0.5.1（Homebrew の `openjdk@25`、macOS 26.2、Apple M1）で確認しました。

`openjdk@25` は PATH に入らないので、先に足します。

```sh
brew install openjdk@25
export PATH="$(brew --prefix openjdk@25)/bin:$PATH"
```

リポジトリの直下で、この順に実行します。

```sh
java java/ExprDemo.java
java java/NoSuchMethod.java
java java/Nominal.java
java java/AccountDemo.java
java java/Compact.java
```

`Expr.java`、`Num.java`、`Add.java`、`Mul.java` は直接実行しません。ほかのファイルが使うときに、`java` コマンドが同じフォルダから読み込みます。

| ファイル | 内容 | 見る所 |
|---|---|---|
| `ExprDemo.java` | インターフェースと record で式を評価する | `7` と `(1 + (2 * 3))` |
| `NoSuchMethod.java` | 約束にないメソッドを呼ぶ | コンパイルエラーになるのが正しい |
| `Nominal.java` | `implements` を書かないクラスを渡す | コンパイルエラーになるのが正しい |
| `AccountDemo.java` | 2種類の口座に同じ操作を流す | 残高が 1200 と 1100 に分かれる |
| `Compact.java` | Java 25 の短い書き方 | `ExprDemo.java` と同じ出力 |
