INSERT INTO student(student_id, name, age) VALUES
(1, 'Ali', 20),
(2, 'Maya', 21),
(3, 'Omar', 19);

INSERT INTO registered_courses(student_id, course_id) VALUES
(1, 'EECE311'),
(1, 'CMPS200'),
(2, 'EECE311'),
(2, 'MATH201'),
(3, 'CMPS200');

INSERT INTO grades(student_id, course_id, grade) VALUES
(1, 'EECE311', 88),
(1, 'CMPS200', 92),
(2, 'EECE311', 75),
(2, 'MATH201', 84),
(3, 'CMPS200', 67);