-- Nümunə məlumatlar

-- Əvvəl istinad olunan cədvəllərə məlumat əlavə edirik.

-- Fakültələr
INSERT INTO departments (dept_name, building) VALUES
    ('Kompüter elmləri', 'A korpusu'),
    ('Riyaziyyat', 'C korpusu'),
    ('İqtisadiyyat', 'B korpusu'),
    ('Fizika', 'D korpusu'),
    ('Mühəndislik', 'E korpusu');

-- Müəllimlər
INSERT INTO instructors (full_name, email, dept_id) VALUES
    ('R. Həsənov', 'r.hasanov@uni.edu', 1),
    ('L. Əliyeva', 'l.aliyeva@uni.edu', 2),
    ('N. İsmayılov', 'n.ismayilov@uni.edu', 1),
    ('F. Quliyev', 'f.quliyev@uni.edu', 3),
    ('E. Məmmədov', 'e.mammadov@uni.edu', 2),
    ('S. Rəhimova', 's.rahimova@uni.edu', 4),
    ('T. Nəsirov', 't.nasirov@uni.edu', 5),
    ('G. Bağırova', 'g.bagirova@uni.edu', 3);

-- Tələbələr. S116 heç bir kursa yazılmayıb.
INSERT INTO students (student_id, full_name, email, enrollment_date) VALUES
    ('S101', 'Aysel Məmmədova', 'aysel@uni.edu', '2024-09-15'),
    ('S102', 'Tural Kərimov', 'tural@uni.edu', '2024-09-15'),
    ('S103', 'Leyla Hüseynova', 'leyla@uni.edu', '2024-09-15'),
    ('S104', 'Anar Qasımov', 'anar@uni.edu', '2024-09-15'),
    ('S105', 'Nigar Əlizadə', 'nigar@uni.edu', '2024-09-16'),
    ('S106', 'Elvin Rzayev', 'elvin@uni.edu', '2024-09-16'),
    ('S107', 'Aydan Səfərova', 'aydan@uni.edu', '2025-09-15'),
    ('S108', 'Kamran Babayev', 'kamran@uni.edu', '2025-09-15'),
    ('S109', 'Günel Cəfərova', 'gunel@uni.edu', '2025-09-15'),
    ('S110', 'Rəşad Mustafayev', 'rashad@uni.edu', '2025-09-15'),
    ('S111', 'Səbinə Orucova', 'sabina@uni.edu', '2025-09-16'),
    ('S112', 'Fərid Əhmədov', 'farid@uni.edu', '2025-09-16'),
    ('S113', 'Arzu Nəbiyeva', 'arzu@uni.edu', '2026-09-15'),
    ('S114', 'Orxan Şükürov', 'orxan@uni.edu', '2026-09-15'),
    ('S115', 'Zəhra Məlikova', 'zahra@uni.edu', '2026-09-15'),
    ('S116', 'Murad Ələkbərov', 'murad@uni.edu', '2026-09-15');

-- Telefon nömrələri
INSERT INTO student_phones (student_id, phone_number) VALUES
    ('S101', '050-111-2233'),
    ('S101', '055-444-5566'),
    ('S102', '070-222-3344'),
    ('S103', '051-333-4455'),
    ('S103', '077-666-7788'),
    ('S104', '050-234-5678'),
    ('S104', '055-234-5678'),
    ('S105', '051-345-6789'),
    ('S106', '070-456-7890'),
    ('S107', '077-567-8901'),
    ('S108', '050-678-9012'),
    ('S109', '055-789-0123'),
    ('S109', '070-789-0123'),
    ('S110', '051-890-1234'),
    ('S111', '077-901-2345'),
    ('S112', '050-321-6547'),
    ('S113', '055-432-7658'),
    ('S114', '070-543-8769'),
    ('S115', '051-654-9870'),
    ('S116', '077-765-0981');

-- Kurslar. PHYS305 üçün qeydiyyat yoxdur.
INSERT INTO courses (course_code, title, credits, dept_id, instructor_id) VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 1, 1),
    ('CS205', 'Verilənlər bazası', 3, 1, 3),
    ('CS301', 'Alqoritmlər və məlumat strukturları', 5, 1, 1),
    ('CS310', 'Əməliyyat sistemləri', 4, 1, 3),
    ('MATH201', 'Xətti cəbr', 3, 2, 2),
    ('MATH204', 'Ehtimal nəzəriyyəsi', 4, 2, 5),
    ('MATH102', 'Riyazi analiz', 5, 2, 2),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 3, 4),
    ('ECON210', 'Makroiqtisadiyyat', 3, 3, 8),
    ('PHYS101', 'Ümumi fizika', 4, 4, 6),
    ('PHYS305', 'Kvant mexanikası', 4, 4, 6),
    ('ENG201', 'Mühəndislik mexanikası', 3, 5, 7);
