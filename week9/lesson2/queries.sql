USE wst_school;

SELECT id, name, email, year_level
FROM students
ORDER BY name;

SELECT id, name, year_level
FROM students
WHERE year_level IN (3, 4)
ORDER BY name;

SELECT id, code, title, units
FROM subjects
WHERE code LIKE 'IT3%';

SELECT id, student_id, subject_id, grade
FROM enrolments
WHERE grade IS NULL;

SELECT id, name
FROM students
ORDER BY name
LIMIT 5 OFFSET 3;

SELECT st.name AS student,
       sub.code AS subject_code,
       e.grade
FROM enrolments AS e
JOIN students AS st  ON st.id  = e.student_id
JOIN subjects AS sub ON sub.id = e.subject_id
ORDER BY st.name, sub.code;

SELECT st.id, st.name
FROM students AS st
LEFT JOIN enrolments AS e ON e.student_id = st.id
WHERE e.id IS NULL
ORDER BY st.name;

SELECT sub.code,
       COUNT(*)              AS enrolled,
       COUNT(e.grade)        AS graded,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM subjects AS sub
JOIN enrolments AS e ON e.subject_id = sub.id
GROUP BY sub.id, sub.code
ORDER BY sub.code;

SELECT sub.code,
       COUNT(*) AS enrolled
FROM subjects AS sub
JOIN enrolments AS e ON e.subject_id = sub.id
GROUP BY sub.id, sub.code
HAVING COUNT(*) > 3
ORDER BY enrolled DESC;