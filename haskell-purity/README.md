# haskell-purity：Haskell の純粋さ

第14章のデモです。GHC 9.10.3（macOS 26.2、Apple M1）で確認しました。外部のパッケージは使いません。`runghc` に PATH が通っている前提です。

```sh
export PATH="$HOME/.ghcup/bin:$PATH"
```

リポジトリの直下で、この順に実行します。

```sh
runghc haskell-purity/Account.hs
runghc haskell-purity/Impure_error.hs
runghc haskell-purity/Do.hs
runghc haskell-purity/Same.hs
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `Account.hs` | 残高を書き換えず、新しい残高を返す口座 | 残高の列が `[1000,1500,1500,1200]` |
| `Impure_error.hs` | `IO` のない関数の中で出力しようとする | これはコンパイルエラーになるのが正しい |
| `Do.hs` | `do` と `let` と `<-`。実行すると入力を待つので `500` と打つ | `let` の行では何も出力されない |
| `Same.hs` | 純粋な関数と、時計を読む `IO` の違い | `60`、`60`、`False` |
