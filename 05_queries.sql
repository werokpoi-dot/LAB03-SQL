-- INNER JOIN
SELECT s.full_name, c.course_name, e.grade
FROM students s
INNER JOIN enrollments e
ON s.student_id = e.student_id
INNER JOIN courses c
ON e.course_id = c.course_id;

-- LEFT JOIN
SELECT s.full_name, c.course_name, e.grade
FROM students s
LEFT JOIN enrollments e
ON s.student_id = e.student_id
LEFT JOIN courses c
ON e.course_id = c.course_id;

-- GROUP BY and HAVING
SELECT c.course_name,
       COUNT(e.student_id) AS total_students
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id) >= 1;

-- CTE
WITH high_grade AS (
    SELECT student_id, grade
    FROM enrollments
    WHERE grade >= 3.00
)
SELECT s.full_name, h.grade
FROM students s
JOIN high_grade h
ON s.student_id = h.student_id;

-- VIEW
CREATE VIEW student_report AS
SELECT s.full_name, c.course_name, e.grade
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
JOIN courses c
ON e.course_id = c.course_id;

SELECT * FROM student_report;
