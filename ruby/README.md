# ruby：書く人の楽しさを優先する

第9章のデモです。Ruby 4.0.10（macOS 26.2、Apple M1）で確認しました。

Homebrew の `ruby` は PATH が通らないので、最初に次の1行で通します（Apple シリコンの場合）。

```sh
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
```

リポジトリの直下で、この順に実行します。

```sh
ruby ruby/everything.rb
ruby ruby/account.rb
ruby ruby/account_error.rb
ruby ruby/bypass.rb
ruby ruby/expr.rb
ruby ruby/duck.rb
ruby ruby/duck_error.rb
ruby ruby/open_class.rb
```

`*_error.rb` の2つは、エラーで終わるのが正しい例です。

| ファイル | 内容 | 見る所 |
|---|---|---|
| `everything.rb` | 数やクラスにメッセージを送る | `3 + 4 * 2` は 11 |
| `account.rb` | 銀行口座 | 残高 1200 |
| `account_error.rb` | 外から残高に代入する | 実行してその行に来てから `NoMethodError` |
| `bypass.rb` | 隠した状態に手を入れる | `instance_variable_set` と、クラスの開き直し |
| `expr.rb` | 式の評価 | `7` と `(1 + (2 * 3))`。共通の親クラスはない |
| `duck.rb` | `show` を持つ別のクラスを混ぜる | 型の宣言なしで動く |
| `duck_error.rb` | `show` を持たない値を混ぜる | 途中まで出力してから `NoMethodError` |
| `open_class.rb` | 整数にメソッドを足す、`method_missing` | `1200円` |
