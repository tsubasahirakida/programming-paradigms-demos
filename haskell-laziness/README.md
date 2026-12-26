# haskell-laziness：Haskell の遅延評価と型クラス

第15章のデモです。GHC 9.10.3 と Node.js 22.24.0（macOS 26.2、Apple M1）で確認しました。`ghc` と `runghc` に PATH が通っている前提です（通し方は第14章）。

リポジトリの直下で、この順に実行します。

```sh
runghc haskell-laziness/Lazy.hs
runghc haskell-laziness/Glue.hs
node haskell-laziness/generator.js
mkdir -p haskell-laziness/bin
ghc -O0 -outputdir haskell-laziness/bin/o0 -o haskell-laziness/bin/leak haskell-laziness/Leak.hs
haskell-laziness/bin/leak +RTS -s
ghc -O0 -outputdir haskell-laziness/bin/o0n -o haskell-laziness/bin/noleak haskell-laziness/NoLeak.hs
haskell-laziness/bin/noleak +RTS -s
ghc -O -outputdir haskell-laziness/bin/o1 -o haskell-laziness/bin/leak_o haskell-laziness/Leak.hs
haskell-laziness/bin/leak_o +RTS -s
runghc haskell-laziness/Typeclass.hs
runghc haskell-laziness/NoInstance_error.hs
```

リンクのときに `ld: warning: -U option is redundant ...` という警告が出ることがありますが、実行には影響しませんでした。

| ファイル | 内容 | 見る所 |
|---|---|---|
| `Lazy.hs` | 無限のリストと、使わない引数 | 先頭の5つだけが出る。`undefined` を渡してもエラーにならない |
| `Glue.hs` | 候補を作る関数と、打ち切る関数をつなぐ | 平方根の近似値が出る |
| `generator.js` | 同じことを JavaScript のジェネレータで書く | `Glue.hs` と同じ値が出る |
| `Leak.hs` / `NoLeak.hs` | `foldl` と `foldl'` のメモリを比べる | `maximum residency` の桁。`-O` を付けると差が消える |
| `Typeclass.hs` | 型クラスで、型の定義と別の場所から約束を足す | `7`、`(1 + (2 * 3))`、`Int 1200` |
| `NoInstance_error.hs` | 約束を足していない型を渡す | これはコンパイルエラーになるのが正しい |
