CREATE TABLE test_data (
    id INT PRIMARY KEY,
    full_name VARCHAR(100),
    email VARCHAR(100)
);

INSERT INTO test_data
SELECT i,
       'Student ' || i,
       'student' || i || '@mail.com'
FROM generate_series(1, 1000) AS i;

SELECT COUNT(*) FROM test_data;

ANALYZE test_data;

-- Before Index
EXPLAIN ANALYZE
SELECT * FROM test_data
WHERE email = 'student500@mail.com';

CREATE INDEX idx_test_email
ON test_data(email);

ANALYZE test_data;

-- After Index
EXPLAIN ANALYZE
SELECT * FROM test_data
WHERE email = 'student500@mail.com';

-- Sequential Scan
EXPLAIN ANALYZE
SELECT * FROM test_data
WHERE email LIKE '%500%';
