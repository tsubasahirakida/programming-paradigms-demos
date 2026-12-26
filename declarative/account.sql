-- 残高が 0 未満にならない、という不変条件を表の定義に書く
CREATE TABLE accounts (
  id      INTEGER PRIMARY KEY,
  balance INTEGER NOT NULL CHECK (balance >= 0)
) STRICT;

INSERT INTO accounts (id, balance) VALUES (1, 1000);

-- deposit 500
UPDATE accounts SET balance = balance + 500 WHERE id = 1;
SELECT balance FROM accounts WHERE id = 1;

-- withdraw 2000（制約に反するので失敗する）
UPDATE accounts SET balance = balance - 2000 WHERE id = 1;
SELECT balance FROM accounts WHERE id = 1;

-- withdraw 300
UPDATE accounts SET balance = balance - 300 WHERE id = 1;
SELECT balance FROM accounts WHERE id = 1;
