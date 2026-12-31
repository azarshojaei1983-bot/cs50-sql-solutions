-- Speed up finding a student's enrollments.
CREATE INDEX "search_enrollments_by_student"
ON "enrollments" ("student_id", "course_id");

-- Speed up finding students enrolled in a course.
CREATE INDEX "search_enrollments_by_course"
ON "enrollments" ("course_id", "student_id");

-- Speed up searching courses by department, number, and semester.
CREATE INDEX "search_courses_by_department_number_semester"
ON "courses" ("department", "number", "semester");

-- Speed up searching courses by department and semester.
CREATE INDEX "search_courses_by_department_semester"
ON "courses" ("department", "semester");

-- Speed up finding courses by semester.
CREATE INDEX "search_courses_by_semester"
ON "courses" ("semester");

-- Speed up searching courses by title and semester.
CREATE INDEX "search_courses_by_title_semester"
ON "courses" ("title", "semester");

-- Speed up finding requirements satisfied by a course.
CREATE INDEX "search_satisfies_by_course"
ON "satisfies" ("course_id", "requirement_id");

-- Speed up finding courses that satisfy a requirement.
CREATE INDEX "search_satisfies_by_requirement"
ON "satisfies" ("requirement_id", "course_id");
