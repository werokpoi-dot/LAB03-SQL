INSERT INTO students
SELECT i, 'Student ' || i,
       'student' || i || '@mail.com', 20
FROM generate_series(1, 10) AS i;

INSERT INTO courses
SELECT i, 'Course ' || i, 3
FROM generate_series(1, 10) AS i;

INSERT INTO enrollments
SELECT i, i, i, 3.00
FROM generate_series(1, 10) AS i;

SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

SELECT * FROM students
WHERE student_id = 1;

UPDATE students
SET age = 21
WHERE student_id = 1;

SELECT * FROM students
WHERE student_id = 1;

INSERT INTO students
VALUES (11, 'Test Student', 'test@mail.com', 20);

DELETE FROM students
WHERE student_id = 11;

SELECT * FROM students
WHERE student_id = 11;
