# classes：クラス（Java）

第6章のデモです。OpenJDK 25.0.5.1（Homebrew の `openjdk@25`、macOS 26.2、Apple M1）で確認しました。

`openjdk@25` は PATH に入らないので、先に足します。

```sh
brew install openjdk@25
export PATH="$(brew --prefix openjdk@25)/bin:$PATH"
```

リポジトリの直下で、この順に実行します。

```sh
java classes/Main.java
java classes/Broken.java
java classes/TwoAccounts.java
```

`Account.java` は直接実行しません。ほかの3つが使うときに、`java` コマンドが同じフォルダから読み込みます。

| ファイル | 内容 | 見る所 |
|---|---|---|
| `Account.java` | 口座のクラス | `private int balance` |
| `Main.java` | 操作の列を流す | 残高 1200 |
| `Broken.java` | 残高を直接書き換える | コンパイルエラーになるのが正しい |
| `TwoAccounts.java` | 口座を2つ作る | 片方から引き出しても、もう片方は変わらない |
