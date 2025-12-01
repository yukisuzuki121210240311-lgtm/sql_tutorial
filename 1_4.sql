-- 1.4 基本的な SQL 操作

CREATE TABLE test_table (
    id   SERIAL PRIMARY KEY,
    name TEXT,
    value INTEGER
);

INSERT INTO test_table (name, value)
VALUES ('example1', 100),
       ('example2', 200);

SELECT * FROM test_table;

SELECT *
FROM test_table
WHERE value > 100;
