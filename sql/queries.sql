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
