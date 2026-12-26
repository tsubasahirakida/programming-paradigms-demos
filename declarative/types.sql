-- SQLite の列の型は、既定ではゆるい
CREATE TABLE loose (balance INTEGER);
INSERT INTO loose VALUES ('abc');
SELECT balance, typeof(balance) FROM loose;

-- STRICT を付けた表は、型の合わない値を拒む
CREATE TABLE strict_table (balance INTEGER) STRICT;
INSERT INTO strict_table VALUES ('abc');
