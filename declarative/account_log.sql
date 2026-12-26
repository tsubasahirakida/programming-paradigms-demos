-- 操作の列を表に入れて、順に畳む
CREATE TABLE operations (
  seq    INTEGER PRIMARY KEY,
  kind   TEXT    NOT NULL CHECK (kind IN ('deposit', 'withdraw')),
  amount INTEGER NOT NULL CHECK (amount > 0)
) STRICT;

INSERT INTO operations (seq, kind, amount) VALUES
  (1, 'deposit', 500),
  (2, 'withdraw', 2000),
  (3, 'withdraw', 300);

WITH RECURSIVE history(seq, result, balance) AS (
  SELECT 0, 'start', 1000
  UNION ALL
  SELECT
    o.seq,
    CASE WHEN o.kind = 'withdraw' AND o.amount > h.balance THEN 'NG'
         ELSE 'OK' END,
    CASE WHEN o.kind = 'deposit' THEN h.balance + o.amount
         WHEN o.amount <= h.balance THEN h.balance - o.amount
         ELSE h.balance END
  FROM history AS h
  JOIN operations AS o ON o.seq = h.seq + 1
)
SELECT seq, result, balance FROM history ORDER BY seq;
