PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS student (
  student_id INTEGER PRIMARY KEY,
  name       TEXT NOT NULL,
  age        INTEGER NOT NULL CHECK(age >= 0)
);

CREATE TABLE IF NOT EXISTS registered_courses (
  student_id INTEGER NOT NULL,
  course_id  TEXT    NOT NULL,
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES student(student_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS grades (
  student_id INTEGER NOT NULL,
  course_id  TEXT    NOT NULL,
  grade      REAL    NOT NULL CHECK(grade >= 0 AND grade <= 100),
  PRIMARY KEY (student_id, course_id),
  FOREIGN KEY (student_id) REFERENCES student(student_id) ON DELETE CASCADE
);