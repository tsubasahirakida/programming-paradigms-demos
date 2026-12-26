# elixir：何も共有せず、落ちたら立て直す

Elixir 1.20.5 / Erlang/OTP 29 で確認しました（`brew install elixir`）。このフォルダの中で実行します。

| コマンド | 見る所 |
|---|---|
| `elixir account.exs` | 口座を1つのプロセスにした版。残高は 1200 |
| `elixir concurrent.exs` | 多数のプロセスから同時に入金する。ロックはない |
| `elixir get_set.exs` | 残高を聞いて書き戻す2通のメッセージにすると、入金が消える |
| `elixir immutable.exs` | 名前を付け直しても、ほかのプロセスが持つ値は変わらない |
| `elixir supervisor.exs` | 口座を落として、スーパーバイザが立て直す。`[error]` のログが出るのが正しい |
| `elixir type_warning.exs` | 型を書いていなくても、コンパイル時に型の警告が出るのが正しい |
| `escript account.escript` | 同じ口座の一部を Erlang で書いた版 |
| `go run panic.go` | 比較用の Go。実行時エラーになるのが正しい |
