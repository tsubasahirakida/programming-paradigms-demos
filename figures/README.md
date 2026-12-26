# figures：本の図の元ファイル

## position.html：言語の立ち位置の表

本の第1章の表（`intro-position.png`）と、各言語の章の「自分の行を強調した表」は、どれもこの1ファイルから作ります。ファイルはコピーせず、URL の `?hl=<行の id>` で強調する行を選びます。

行の id は次の13個です。

`c` `smalltalk` `java` `ruby` `javascript` `go` `scheme` `ocaml` `haskell` `sql` `prolog` `elixir` `rust`

強調した行は、背景色と太い枠に加えて、言語名の前に「★」が付きます。id を打ち間違えると、表の題が「hl の指定が違います」になります。

### PNG の作り方

このリポジトリの直下で実行します。全体の表は次のとおりです。出力先の `OUT` は、本のリポジトリ（zenn-content）の画像フォルダに置き換えます。

```sh
OUT=/path/to/zenn-content/images/programming-paradigms-by-languages
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=2.857143 --window-size=560,1070 --screenshot="$OUT/intro-position.png" "file://$PWD/figures/position.html"
```

C の行を強調した版（第3章）は、URL の末尾と出力ファイル名を変えます。

```sh
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=2.857143 --window-size=560,1070 --screenshot="$OUT/imperative-position.png" "file://$PWD/figures/position.html?hl=c"
```

PNG は 1600x3057 ピクセルになります。作ったら画像を開いて、文字の切れと重なりがないか確かめます。`CVDisplayLinkCreateWithCGDisplay failed` などの `ERROR` の行が出ても、`bytes written to file` が出ていれば画像はできています。

印や注記を変えるときは、`position.html` の `rows` を直し、本の全部の表を作り直します。
