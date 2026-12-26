# rust（第23章）

所有権と借用を、銀行口座と式の評価で見るデモです。Cargo のプロジェクトは作らず、1ファイルずつビルドします。

確認した版：Rust 1.100.1（Homebrew の `rustc`、2024 エディション）、Apple clang 21.0.0、Go 1.27.5、macOS 26.2

## 実行

このリポジトリの直下で実行します。バイナリは `rust/bin/` に出ます（コミットしません）。

```sh
rustc --edition 2024 -o rust/bin/account rust/account.rs
rust/bin/account
```

## 動くファイル

| ファイル | 見る所 |
|---|---|
| `account.rs` | 残高が 1200 になる |
| `expr.rs` | `7` と `(1 + (2 * 3))` |
| `mutex.rs` | 1000 スレッド x 1 回で 2000、4 スレッド x 100,000 回で 401000 になる |
| `logic_race.rs` | コンパイルは通るが、残高が負になる（競合状態） |
| `expr_sub_wildcard.rs` | `_` の枝があると、直し忘れが隠れる |
| `overflow.rs` | コンパイルは通り、実行中にパニックする |

## エラーになるのが正しいファイル

`rustc` がエラーで止まります。

| ファイル | エラー番号 |
|---|---|
| `immutable_error.rs` | E0594 |
| `private_error.rs` | E0616 |
| `move_error.rs` | E0382 |
| `borrow_error.rs` | E0502 |
| `dangling_error.rs` | E0515 |
| `expr_sub_error.rs` | E0004 |
| `race_error.rs` | E0499 |
| `lock_error.rs` | E0609 |

## 比較用（C と Go）

`history.c` はコンパイルが通ります。2つめの実行は、解放後の利用（`heap-use-after-free`）を報告して異常終了するのが正しい動きです。

```sh
clang -Wall -o rust/bin/history rust/history.c
rust/bin/history
clang -Wall -fsanitize=address -o rust/bin/history_asan rust/history.c
rust/bin/history_asan
```

```sh
go run rust/history.go
```
