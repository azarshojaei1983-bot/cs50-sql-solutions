
-- Represent students
CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    enrollment_date NUMERIC NOT NULL
);

-- Represent departments
CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL UNIQUE
);

-- Represent instructors
CREATE TABLE instructors (
    id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

-- Represent courses
CREATE TABLE courses (
    id INTEGER PRIMARY KEY,
    course_code TEXT NOT NULL UNIQUE,
    title TEXT NOT NULL,
    credits INTEGER NOT NULL CHECK (credits > 0),
    department_id INTEGER NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

-- Represent classrooms
CREATE TABLE classrooms (
    id INTEGER PRIMARY KEY,
    building TEXT NOT NULL,
    room_number TEXT NOT NULL,
    UNIQUE (building, room_number)
);

-- Represent course sections
CREATE TABLE sections (
    id INTEGER PRIMARY KEY,
    course_id INTEGER NOT NULL,
    instructor_id INTEGER NOT NULL,
    classroom_id INTEGER NOT NULL,
    semester TEXT NOT NULL,
    year INTEGER NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    FOREIGN KEY (course_id) REFERENCES courses(id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(id),
    FOREIGN KEY (classroom_id) REFERENCES classrooms(id)
);

-- Represent student enrollments
CREATE TABLE enrollments (
    id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    section_id INTEGER NOT NULL,
    enrollment_date NUMERIC NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (section_id) REFERENCES sections(id),
    UNIQUE (student_id, section_id)
);

-- Create indexes for frequently searched columns
CREATE INDEX enrollment_student_index ON enrollments(student_id);
CREATE INDEX enrollment_section_index ON enrollments(section_id);

-- Create a view of student enrollments
CREATE VIEW student_courses AS
SELECT
    students.first_name,
    students.last_name,
    courses.course_code,
    courses.title,
    sections.semester,
    sections.year
FROM enrollments
JOIN students ON enrollments.student_id = students.id
JOIN sections ON enrollments.section_id = sections.id
JOIN courses ON sections.course_id = courses.id;
