-- Max grade + corresponding course for each student
SELECT g.student_id, g.course_id, g.grade
FROM grades g
JOIN (
  SELECT student_id, MAX(grade) AS max_grade
  FROM grades
  GROUP BY student_id
) m
ON g.student_id = m.student_id AND g.grade = m.max_grade
ORDER BY g.student_id;

-- Average grade for each student
SELECT student_id, ROUND(AVG(grade), 2) AS avg_grade
FROM grades
GROUP BY student_id
ORDER BY student_id;