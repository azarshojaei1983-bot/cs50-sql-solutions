# Design Document

**By Azar Shojaei**

**Video overview:** https://youtu.be/Wajmsq-_GCQ

## Scope

The purpose of this database is to manage university course registration. It stores information about students, instructors, academic departments, courses, course sections, classrooms, and student enrollments.
The database helps a university organize its courses and track which students are registered in each section.

The database does not manage tuition payments, student housing, grades, attendance, or the university library system.

## Functional Requirements

Users should be able to:

- View all students, instructors, and departments.
- View courses offered by each department.
- View the sections available for each course.
- Register a student in a course section.
- View students enrolled in a section.
- View courses registered by a student.
- Update student information and section capacity.
- Remove an enrollment when a student drops a course.

The database does not support online payments, automatic class scheduling, grading, or attendance tracking.

## Representation

### Entities

The database uses seven tables:

**1. Students**

Stores information about each student.

- `id`: Integer, primary key.
- `first_name`: Text, not null.
- `last_name`: Text, not null.
- `email`: Text, unique and not null.
- `enrollment_date`: Numeric, not null.

**2. Instructors**

Stores information about university instructors.

- `id`: Integer, primary key.
- `first_name`: Text, not null.
- `last_name`: Text, not null.
- `email`: Text, unique and not null.
- `department_id`: Integer, not null, foreign key.

**3. Departments**

Stores academic departments.

- `id`: Integer, primary key.
- `name`: Text, unique and not null.

**4. Courses**

Stores information about university courses.

- `id`: Integer, primary key.
- `course_code`: Text, unique and not null.
- `title`: Text, not null.
- `credits`: Integer, not null, must be greater than zero.
- `department_id`: Integer, not null, foreign key.

**5. Sections**

Represents individual offerings of courses during a semester.

- `id`: Integer, primary key.
- `course_id`: Integer, not null, foreign key.
- `instructor_id`: Integer, not null, foreign key.
- `classroom_id`: Integer, not null, foreign key.
- `semester`: Text, not null.
- `year`: Integer, not null.
- `capacity`: Integer, not null, must be greater than zero.

**6. Classrooms**

Stores information about classrooms.

- `id`: Integer, primary key.
- `building`: Text, not null.
- `room_number`: Text, not null.
- The combination of building and room number must be unique.

**7. Enrollments**

Connects students to the sections in which they are registered.

- `id`: Integer, primary key.
- `student_id`: Integer, not null, foreign key.
- `section_id`: Integer, not null, foreign key.
- `enrollment_date`: Numeric, not null.
- The combination of student ID and section ID must be unique.

Integer is used for IDs, credits, capacity, and year because these fields contain whole numbers. Text is used for names, email addresses, course codes, and semester information. Enrollment dates are stored as date strings.

Primary keys uniquely identify records. Foreign keys represent relationships between tables. UNIQUE constraints prevent duplicate email addresses, course codes, classroom locations, and enrollments. NOT NULL constraints ensure that required information is provided. CHECK constraints ensure that credits and capacity are positive.

### Relationships

The database has the following relationships:

- A department can have many instructors.
- A department can offer many courses.
- A course can have many sections.
- An instructor can teach many sections.
- A classroom can be assigned to many sections over different semesters.
- A student can enroll in many sections.
- A section can have many students.

The relationship between students and sections is many-to-many. The `enrollments` table represents this relationship.

The entity relationship diagram is:

```text
DEPARTMENTS
    |
    |----< INSTRUCTORS
    |
    |----< COURSES
              |
              |----< SECTIONS >---- INSTRUCTORS
                         |
                         |---- CLASSROOMS
                         |
                         |----< ENROLLMENTS >---- STUDENTS
```

## Optimizations

Indexes are created on student email, course code, and enrollment foreign keys to help frequently used searches and joins.

A view named `student_courses` simplifies common queries by showing students and the courses they are enrolled in. It avoids writing the same joins repeatedly.

These optimizations improve query organization and can help database performance as the database grows.

## Limitations

This database is designed for basic university course registration. It does not handle all university operations.

It does not include grades, attendance, tuition payments, financial records, or online learning materials.

It also does not automatically prevent scheduling conflicts between sections or instructors, or enforce section capacity during enrollment. Additional rules and functionality would be needed to support a complete university management system.

The database is intended as a simple model of course registration and can be expanded in the future.
