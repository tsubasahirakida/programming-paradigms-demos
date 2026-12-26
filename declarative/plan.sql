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

.print '-- 索引を作る前'
EXPLAIN QUERY PLAN SELECT name FROM employees WHERE manager_id = 2;
SELECT name FROM employees WHERE manager_id = 2;

CREATE INDEX employees_manager_id ON employees (manager_id);

.print '-- 索引を作った後'
EXPLAIN QUERY PLAN SELECT name FROM employees WHERE manager_id = 2;
SELECT name FROM employees WHERE manager_id = 2;
