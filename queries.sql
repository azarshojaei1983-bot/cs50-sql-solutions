-- 1. Show all students
SELECT * FROM students;

-- 2. Show all instructors
SELECT * FROM instructors;

-- 3. Show all departments
SELECT * FROM departments;

-- 4. Show courses with their departments
SELECT
    courses.course_code,
    courses.title,
    departments.name AS department
FROM courses
JOIN departments ON courses.department_id = departments.id;

-- 5. Show sections of a course
SELECT *
FROM sections
WHERE course_id = 1;

-- 6. Show students enrolled in a section
SELECT
    students.first_name,
    students.last_name,
    students.email
FROM enrollments
JOIN students ON enrollments.student_id = students.id
WHERE enrollments.section_id = 1;

-- 7. Show courses registered by students
SELECT * FROM student_courses;

-- 8. Add a new student
INSERT INTO students (
    first_name, last_name, email, enrollment_date
)
VALUES (
    'Reza', 'Karimi', 'reza@example.com', '2026-09-03'
);

-- 9. Enroll the new student in a section
INSERT INTO enrollments (
    student_id, section_id, enrollment_date
)
VALUES (
    (SELECT id FROM students WHERE email = 'reza@example.com'),
    1,
    '2026-09-03'
);

-- 10. Update the student's email
UPDATE students
SET email = 'updated@example.com'
WHERE email = 'reza@example.com';

-- 11. Update section capacity
UPDATE sections
SET capacity = 40
WHERE id = 1;

-- 12. Count students in each section
SELECT
    section_id,
    COUNT(student_id) AS student_count
FROM enrollments
GROUP BY section_id;

-- 13. Find sections with available seats
SELECT
    sections.id,
    courses.title,
    sections.capacity,
    COUNT(enrollments.id) AS enrolled_students
FROM sections
JOIN courses ON sections.course_id = courses.id
LEFT JOIN enrollments ON sections.id = enrollments.section_id
GROUP BY sections.id
HAVING COUNT(enrollments.id) < sections.capacity;

-- 14. Show all student courses
SELECT * FROM student_courses;

-- 15. Show students with their enrollment details
SELECT
    students.first_name,
    students.last_name,
    courses.course_code,
    courses.title,
    enrollments.enrollment_date
FROM enrollments
JOIN students ON enrollments.student_id = students.id
JOIN sections ON enrollments.section_id = sections.id
JOIN courses ON sections.course_id = courses.id;
