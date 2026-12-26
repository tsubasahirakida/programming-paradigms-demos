# timeline：言語の年表の図

第2章にはコードのデモがありません。ここには、本に載せた年表の図の元ファイルを置いています。

`timeline-languages.html` を手元の Chrome のヘッドレスで PNG にします。このリポジトリの直下で実行し、`OUT` は本のリポジトリの画像フォルダに置き換えます。

```sh
OUT=/path/to/zenn-content/images/programming-paradigms-by-languages
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=2.857143 --window-size=560,1150 --screenshot="$OUT/timeline-languages.png" "file://$PWD/timeline/timeline-languages.html"
```
