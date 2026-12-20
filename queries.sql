-- Q1: Butun telebeleri ada gore sirala (A -> Z).
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC;

-- Q2: Krediti 4 ve daha cox olan butun kurslari goster.
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code;

-- Q3: Adi 'A' herfi ile baslayan telebeleri tap (LIKE).
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%';

-- Q4: Her qeydiyyati telebenin adi, kursun adi, semestr ve qiymetle birlikde goster (JOIN).
SELECT s.full_name, c.title, e.semester, e.grade
FROM enrollments e
JOIN students s ON s.student_id = e.student_id
JOIN courses c  ON c.course_code = e.course_code
ORDER BY s.full_name, e.semester;

-- Q5: Her kursu muellimin adi ve fakultenin adi ile birlikde goster.
SELECT c.course_code, c.title, i.full_name AS instructor, d.dept_name AS department
FROM courses c
JOIN instructors i ON i.instructor_id = c.instructor_id
JOIN departments d ON d.dept_id = c.dept_id
ORDER BY c.course_code;

-- Q6: Her kursdaki telebe sayini goster, 0 telebesi olan kurslar da daxil (LEFT JOIN + GROUP BY).
SELECT c.course_code, c.title, COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC, c.course_code;

-- Q7: Her kursun orta qiymetini goster, yalniz en azi 3 qeydiyyati olan kurslar ucun (HAVING).
SELECT c.course_code, c.title, ROUND(AVG(e.grade), 2) AS avg_grade, COUNT(*) AS student_count
FROM courses c
JOIN enrollments e ON e.course_code = c.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(*) >= 3
ORDER BY avg_grade DESC;

-- Q8: Payiz 2026 semestrinde 3-den cox kurs goturen telebeleri tap.
SELECT s.student_id, s.full_name, COUNT(*) AS course_count
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(*) > 3
ORDER BY course_count DESC;

-- Q9: Orta qiymeti butun qiymetlerin umumi ortasindan yuksek olan telebeleri tap (alt sorgu).
SELECT s.student_id, s.full_name, ROUND(AVG(e.grade), 2) AS avg_grade
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY avg_grade DESC;

-- Q10: Her telebenin Payiz 2026 semestrinde goturduyu umumi krediti coxdan aza dogru goster.
SELECT s.student_id, s.full_name, SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e ON e.student_id = s.student_id
JOIN courses c     ON c.course_code = e.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC, s.full_name;

-- Q11: UPDATE - Orxan Semedovun Payiz 2026-da MATH101 qiymeti sehv daxil edilib (62 -> 68).
UPDATE enrollments
SET grade = 68
WHERE student_id = 'S106'
  AND course_code = 'MATH101'
  AND semester = 'Payız 2026';

-- Q12: DELETE - Kamran Nebiyev Payiz 2026-da CS310 kursundan cixir.
DELETE FROM enrollments
WHERE student_id = 'S110'
  AND course_code = 'CS310'
  AND semester = 'Payız 2026';
