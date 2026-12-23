-- Foreign Key Violation
INSERT INTO enrollments
VALUES (99, 999, 1, 3.00);

-- UNIQUE Violation
INSERT INTO students
VALUES (99, 'Test', 'student1@mail.com', 20);

-- CHECK Violation
INSERT INTO students
VALUES (99, 'Test', 'new@mail.com', 10);
