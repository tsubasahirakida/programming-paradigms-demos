-- CHECK が見るのは書き換えたあとの残高だけ。金額が負の deposit は通る
CREATE TABLE accounts (
  id      INTEGER PRIMARY KEY,
  balance INTEGER NOT NULL CHECK (balance >= 0)
) STRICT;

INSERT INTO accounts (id, balance) VALUES (1, 1000);

-- deposit -500
UPDATE accounts SET balance = balance + -500 WHERE id = 1;
SELECT balance FROM accounts WHERE id = 1;
