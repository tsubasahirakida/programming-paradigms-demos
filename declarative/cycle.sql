-- 上司の関係に輪があるときの再帰。どれも必ず終わるように、上限を付けている
CREATE TABLE employees (
  id         INTEGER PRIMARY KEY,
  name       TEXT NOT NULL UNIQUE,
  manager_id INTEGER REFERENCES employees (id)
) STRICT;

INSERT INTO employees (id, name, manager_id) VALUES
  (1, 'ito',       NULL),
  (2, 'suzuki',    1),
  (3, 'tanaka',    1),
  (4, 'sato',      2),
  (5, 'takahashi', 2),
  (6, 'watanabe',  4);

-- わざと輪を作る：ito の上司を watanabe にする
UPDATE employees SET manager_id = 6 WHERE name = 'ito';

.print '-- UNION にしても step があると止まらない（LIMIT 20 で打ち切る）'
WITH RECURSIVE route(step, id, name, manager_id) AS (
  SELECT 1, m.id, m.name, m.manager_id
  FROM employees AS e
  JOIN employees AS m ON m.id = e.manager_id
  WHERE e.name = 'watanabe'
  UNION
  SELECT r.step + 1, m.id, m.name, m.manager_id
  FROM route AS r
  JOIN employees AS m ON m.id = r.manager_id
  LIMIT 20
)
SELECT count(*), max(step) FROM route;

.print '-- step の列を外して UNION にする'
WITH RECURSIVE route(id, name, manager_id) AS (
  SELECT m.id, m.name, m.manager_id
  FROM employees AS e
  JOIN employees AS m ON m.id = e.manager_id
  WHERE e.name = 'watanabe'
  UNION
  SELECT m.id, m.name, m.manager_id
  FROM route AS r
  JOIN employees AS m ON m.id = r.manager_id
  LIMIT 100
)
SELECT name FROM route;

.print '-- 再帰の側に WHERE r.step < 100 を付ける'
WITH RECURSIVE route(step, id, name, manager_id) AS (
  SELECT 1, m.id, m.name, m.manager_id
  FROM employees AS e
  JOIN employees AS m ON m.id = e.manager_id
  WHERE e.name = 'watanabe'
  UNION ALL
  SELECT r.step + 1, m.id, m.name, m.manager_id
  FROM route AS r
  JOIN employees AS m ON m.id = r.manager_id
  WHERE r.step < 100
)
SELECT count(*), max(step) FROM route;
