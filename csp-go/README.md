# csp-go：CSP と Go

Go 1.27.5 で確認しました。このフォルダの中で実行します。

| コマンド | 見る所 |
|---|---|
| `go run race.go account.go` | そのまま共有して書き換える。残高が期待より少なくなることがある |
| `go run -race race.go account.go` | 競合の検出器が `WARNING: DATA RACE` を出す |
| `go run mutex.go account.go` | `sync.Mutex` で1つずつ触る版 |
| `go run channel.go account.go` | 口座を持つ goroutine が、チャネルで操作を受ける版 |
| `go run bypass.go account.go` | 担当を通さずに直接書き換えても、コンパイルが通る |
| `go run deadlock_error.go` | 実行時エラーになるのが正しい（受け取る相手がいない送信） |
| `go run stuck.go` | 一部の goroutine だけが止まった場合は、エラーにならない |

`go run` に複数のファイルを並べているのは、口座の型を `account.go` に置いているためです。このフォルダには `main` 関数を持つファイルが複数あるので、`go build ./...` はできません。

競合の結果は実行するたびに変わります。何回か実行してください。
