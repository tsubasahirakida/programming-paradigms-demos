# shared-state：共有状態とロック

OpenJDK 25.0.5.1 で確認しました。Java が要ります（`brew install openjdk@25` のあと PATH に足す）。

このフォルダの中で、順に実行します。

| コマンド | 見る所 |
|---|---|
| `java Race.java` | ロックなし。残高が期待より少なくなることがある |
| `java Synchronized.java` | 全部のメソッドに `synchronized` を付けた版。期待どおりになる |
| `java Forgot.java` | `withdraw` に付け忘れた版。コンパイルは通り、残高がずれる |
| `java Deadlock.java` | 逆向きの送金を同時に行う。2 秒待って終わらなければ、そう表示して終了する |
| `java Ordered.java` | ロックを取る順番をそろえた版 |
| `java Atomic.java` | `AtomicInteger` を使う版 |

競合の結果は実行するたびに変わります。1回だけでは表に出ないことがあるので、何回か実行してください。
