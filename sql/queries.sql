-- Q1–Q12

-- Siyahılar və cədvəllərin birləşdirilməsi

-- Q1. Tələbələrin ad sırası ilə siyahısı
SELECT student_id, full_name, email, enrollment_date
FROM students
ORDER BY full_name ASC;

-- Q2. Ən azı 4 krediti olan kurslar
SELECT course_code, title, credits
FROM courses
WHERE credits >= 4
ORDER BY credits DESC, course_code ASC;

-- Q3. Adı A ilə başlayan tələbələr
SELECT student_id, full_name, email
FROM students
WHERE full_name LIKE 'A%'
ORDER BY full_name ASC;

-- Q4. Qeydiyyat siyahısı: tələbə, kurs, semestr və qiymət
SELECT s.full_name AS student_name,
       c.title AS course_title,
       e.semester,
       e.grade
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_code = c.course_code
ORDER BY e.semester, s.full_name;

-- Q5. Kurslar, müəllimləri və fakültələri
SELECT c.course_code,
       c.title AS course_title,
       i.full_name AS instructor_name,
       d.dept_name
FROM courses c
JOIN instructors i ON c.instructor_id = i.instructor_id
JOIN departments d ON c.dept_id = d.dept_id
ORDER BY d.dept_name, c.course_code;

-- Saylar, orta qiymətlər və kreditlər

-- Q6. Kurs üzrə qeydiyyat sayı. Boş kurslar da görünür.
SELECT c.course_code,
       c.title,
       COUNT(e.student_id) AS student_count
FROM courses c
LEFT JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.title
ORDER BY student_count DESC, c.course_code ASC;

-- Q7. Ən azı 3 qeydiyyatı olan kursların orta qiyməti
SELECT c.course_code,
       c.title,
       COUNT(e.student_id) AS student_count,
       ROUND(AVG(e.grade), 2) AS avg_grade
FROM courses c
JOIN enrollments e ON c.course_code = e.course_code
GROUP BY c.course_code, c.title
HAVING COUNT(e.student_id) >= 3
ORDER BY avg_grade DESC;

-- Q8. Payız 2026-da 3-dən çox kurs götürən tələbələr
SELECT s.student_id,
       s.full_name,
       COUNT(e.course_code) AS course_count
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
HAVING COUNT(e.course_code) > 3
ORDER BY course_count DESC, s.full_name ASC;

-- Q9. Ortası bütün qeydiyyat qiymətlərinin ortasından yuxarı olan tələbələr
SELECT s.student_id,
       s.full_name,
       ROUND(AVG(e.grade), 2) AS student_avg
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
HAVING AVG(e.grade) > (SELECT AVG(grade) FROM enrollments)
ORDER BY student_avg DESC;

-- Q10. Payız 2026-da götürülən kursların tələbə üzrə ümumi krediti
SELECT s.student_id,
       s.full_name,
       SUM(c.credits) AS total_credits
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_code = c.course_code
WHERE e.semester = 'Payız 2026'
GROUP BY s.student_id, s.full_name
ORDER BY total_credits DESC, s.full_name ASC;

-- Məlumatı dəyişən sorğular

-- Q11. S102-nin Payız 2026-da CS101 üzrə qiymətini 72-yə düzəldirəm.
UPDATE enrollments
SET grade = 72
WHERE student_id = 'S102'
  AND course_code = 'CS101'
  AND semester = 'Payız 2026';

-- Q12. S103-ün Yaz 2026-da ECON110 üzrə qeydiyyatını silirəm.
DELETE FROM enrollments
WHERE student_id = 'S103'
  AND course_code = 'ECON110'
  AND semester = 'Yaz 2026';
