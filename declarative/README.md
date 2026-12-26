# declarative：宣言型：欲しいものを書いて、手順は処理系に任せる（SQL）

第18章のデモです。SQLite 3.51.0（macOS 26.2 付属の `sqlite3`）と Node.js 22.24.0 で確認しました。`:memory:` を指定するので、データベースのファイルはできません。

リポジトリの直下で、この順に実行します。

```sh
sqlite3 :memory: < declarative/account.sql
sqlite3 :memory: < declarative/negative_deposit.sql
sqlite3 :memory: < declarative/types.sql
sqlite3 :memory: < declarative/account_log.sql
sqlite3 :memory: < declarative/approval.sql
sqlite3 :memory: < declarative/cycle.sql
node declarative/approval.ts
sqlite3 :memory: < declarative/plan.sql
```

| ファイル | 内容 | 見る所 |
|---|---|---|
| `account.sql` | `CHECK` 制約を付けた口座 | 2000 の引き出しが `CHECK constraint failed` になる（それが正しい）。残高は 1200 |
| `negative_deposit.sql` | 金額が負の入金 | 制約は残高しか見ないので、通ってしまう |
| `types.sql` | 整数の列に文字列を入れる | `STRICT` のない表は通り、`STRICT` の表はエラーになる（それが正しい） |
| `account_log.sql` | 操作の列を再帰 CTE で畳む | 書けるが読みにくい。残高 1200 |
| `approval.sql` | 承認経路を再帰 CTE でたどる | 上向きと下向きで、別の問い合わせになる |
| `cycle.sql` | 上司の関係に輪があるときの再帰 | `UNION` にしても `step` があると止まらない（`LIMIT` で打ち切る）。`step` を外すか上限を付けると終わる |
| `approval.ts` | 承認経路を配列とループでたどる | `approval.sql` の上向きと同じ結果 |
| `plan.sql` | 索引の前後の `EXPLAIN QUERY PLAN` | `SCAN` が `SEARCH ... USING INDEX` に変わる |

`EXPLAIN QUERY PLAN` の表示の形は、SQLite の版で変わることがあります。
