CREATE INDEX "course_name" ON "courses" ("title");
CREATE INDEX "student_name" ON "students" ("name");
CREATE INDEX "department_name" ON "courses" ("department");
CREATE INDEX "semestar_name" ON "courses" ("semester");
CREATE INDEX "requirement_name" ON "requirements" ("name");
CREATE INDEX "courseid_index" ON "enrollments" ("course_id");
CREATE INDEX "courseid_index2" ON "satisfies" ("course_id");
CREATE INDEX "studentid_index" ON "enrollments" ("student_id");
