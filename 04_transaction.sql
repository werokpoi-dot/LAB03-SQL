SELECT * FROM students
WHERE student_id = 1;

BEGIN;

UPDATE students
SET age = 30
WHERE student_id = 1;

SELECT * FROM students
WHERE student_id = 1;

ROLLBACK;

SELECT * FROM students
WHERE student_id = 1;

BEGIN;

UPDATE students
SET age = 22
WHERE student_id = 1;

COMMIT;

SELECT * FROM students
WHERE student_id = 1;
