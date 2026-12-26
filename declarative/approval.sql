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

.print '-- watanabe の承認経路'
WITH RECURSIVE route(step, id, name, manager_id) AS (
  -- 直接の上司
  SELECT 1, m.id, m.name, m.manager_id
  FROM employees AS e
  JOIN employees AS m ON m.id = e.manager_id
  WHERE e.name = 'watanabe'
  UNION ALL
  -- 経路にいる人の、さらに上司
  SELECT r.step + 1, m.id, m.name, m.manager_id
  FROM route AS r
  JOIN employees AS m ON m.id = r.manager_id
)
SELECT step, name FROM route ORDER BY step;

.print '-- 経路に suzuki が入る人'
WITH RECURSIVE members(step, id, name) AS (
  -- suzuki が直接の上司である人
  SELECT 1, e.id, e.name
  FROM employees AS e
  JOIN employees AS m ON m.id = e.manager_id
  WHERE m.name = 'suzuki'
  UNION ALL
  -- その人を上司に持つ人
  SELECT t.step + 1, e.id, e.name
  FROM members AS t
  JOIN employees AS e ON e.manager_id = t.id
)
SELECT step, name FROM members ORDER BY step, id;
